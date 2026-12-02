# Prepare the Northern Hemisphere ice sheets of the CLIMBER-2 simulation of the last 3 Myr
# (Willeit et al., 2019), the ice imposed in the transient CESM-3Ma simulation (Yun et al.,
# 2023), for remapping. Two prepared files in $FESMDATA_PREPARED/Willeit2019_climber2/:
#
# - Willeit2019_CLIMBER2.nc (product IceHistory-Willeit2019): H_ice and f_ice on a global
#   0.75° x 0.375° grid, in which the 1.5° x 0.75° grid of SICOPOLIS nests (each of its
#   cells is 2 x 2 cells of this grid), at its 3001 steps from 3 Ma to the present every
#   1 kyr. North of 20.625°N to 85.875°N, the SICOPOLIS ice; elsewhere the present-day ice
#   of PaleoMIST 1.0, with the Antarctic glacial anomaly of PaleoMIST (20 ka minus 0 ka,
#   south of 55°S) scaled by the Northern Hemisphere ice volume:
#       H_ice = H_0 + w (H_20 - H_0),   w = max(dV_NH / dV_NH(20 ka), 0)
#   with dV_NH the change of the SICOPOLIS grounded ice volume from 0 ka. The ice volumes of
#   CLIMBER-2 outside the Northern Hemisphere were not simulated (its sea level is 1.30 times
#   the NH ice-volume change); this Antarctica is a load for solid-Earth models and the ice
#   outside the domains of an ice-sheet model.
# - Willeit2019_CLIMBER2_topo.nc (product IceHistory-Willeit2019_topo): z_bed and z_srf on
#   the SICOPOLIS grid (21°N to 85.5°N), relative to present-day sea level, with the sea
#   level z_sl of the simulation (a field, uniform in space). z_srf is the physical surface: z_bed + H_ice where the
#   ice is grounded, z_sl + (1 - rho_i/rho_sw) H_ice where it floats, z_sl over the ice-free
#   ocean (the source has bed + H_ice over floating ice and the sea floor over the ocean).
#
# Grounded, as in PaleoEmu (and SICOPOLIS): H_ice + min(z_bed - z_sl, 0) rho_sw/rho_i > 0,
# rho_i = 910 and rho_sw = 1028 kg m-3.
#
# Usage:
#     julia --project=Willeit2019_climber2 Willeit2019_climber2/prepare.jl
#     julia fesmdata.jl remap IceHistory Willeit2019 Willeit2019_topo

using FesmUtils
using NCDatasets

include(joinpath(@__DIR__, "..", "shared", "provenance.jl"))
include(joinpath(@__DIR__, "..", "shared", "manifest.jl"))

const SOURCE = "Willeit2019_climber2"
const SICO = "sico_NH_H_zs_zb_Willeit_etal_2019.nc"
const SERIES = "Willeit_etal_2019.nc"
const PALEOMIST = ("Gowan2021_PaleoMIST1.0", "Gowan2021_PaleoMIST.nc")
const T_ANT = 20_000.0              # [years ago] the PaleoMIST step of the Antarctic anomaly
const LAT_ANT = -55.0               # Antarctica: south of this latitude
const RHO_I, RHO_SW, RHO_W = 910.0, 1028.0, 1000.0
const R_EARTH = 6.371e6
const A_OCEAN = 3.618e14            # [m2] present ocean area (as PaleoEmu)

const REFERENCES = "Willeit, M., Ganopolski, A., Calov, R. and Brovkin, V.: Mid-Pleistocene transition in " *
                   "glacial cycles explained by declining CO2 and regolith removal, Sci. Adv., 5, eaav7337, " *
                   "2019, doi:10.1126/sciadv.aav7337; Yun, K.-S. et al.: A transient coupled general " *
                   "circulation model (CGCM) simulation of the past 3 million years, Clim. Past, 19, " *
                   "1951-1974, 2023, doi:10.5194/cp-19-1951-2023"
const LICENSE = "CLIMBER-2/SICOPOLIS output provided by M. Willeit (PIK) for redistribution with " *
                "attribution: cite Willeit et al. (2019)"

source_file(name) = joinpath(get_dataset_path(manifest(), "willeit2019_climber2"), name)

"Prepared file of a source, prepared first if it is missing."
function prepared(source, file)
    path = joinpath(prepared_dir(source), file)
    isfile(path) || run_prepare(source)
    return path
end

lonlat_grid(ds) = LonLatGrid(ds["lon"].var[:], ds["lat"].var[:])

"Cell areas (m2) of a lon-lat grid."
cell_area(g::LonLatGrid) =
    [R_EARTH^2 * deg2rad(g.dlon) * (sind(g.latedges[j+1]) - sind(g.latedges[j])) for _ in g.lon, j in eachindex(g.lat)]

"""
    read_sico() -> (; g, ages, H, zb, zs_src, z_sl)

The SICOPOLIS fields (lon, lat, time; the duplicate longitude 180 dropped), oldest first,
with the sea level of the simulation at the same times.
"""
function read_sico()
    s = NCDataset(source_file(SICO)) do ds
        lon = Float64.(ds["lon"].var[:])
        ix = lon[end] - lon[1] ≈ 360 ? (1:length(lon)-1) : eachindex(lon)
        t = Float64.(ds["time"].var[:])                       # yr, negative before present
        issorted(t) || error("$SICO: time not ascending")
        # stored (time, lat, lon) in the file: (lon, lat, time) in Julia
        rd(v) = Float32.(ds[v].var[ix, :, :])
        (; g=LonLatGrid(lon[ix], Float64.(ds["lat"].var[:])), t, H=rd("ice_thickness"),
           zb=rd("bedrock_elevation"), zs_src=rd("surface_elevation"))
    end
    z_sl = NCDataset(source_file(SERIES)) do ds
        t = Float64.(ds["time"].var[:])
        t == s.t || error("$SERIES: time axis differs from $SICO")
        Float32.(ds["seal"].var[:])
    end
    return (; s.g, ages=-s.t .+ 0.0, s.H, s.zb, s.zs_src, z_sl)       # + 0.0: no -0.0
end

grounded(H, zb, zsl) = H + min(zb - zsl, 0f0) * Float32(RHO_SW / RHO_I) > 0

"The physical surface (see the header)."
function surface(H, zb, zsl)
    grounded(H, zb, zsl) && return zb + H
    H > 0 && return zsl + Float32(1 - RHO_I / RHO_SW) * H
    return max(zb, zsl)
end

"Grounded ice volume (m sea-level equivalent) of each step, on cells of area `A`."
volume_sle(H, zb, z_sl, A) =
    [RHO_I / RHO_W / A_OCEAN * sum(Float64(H[i, j, k]) * A[i, j] for i in axes(H, 1), j in axes(H, 2)
                                   if grounded(H[i, j, k], zb[i, j, k], z_sl[k])) for k in axes(H, 3)]

"The global grid: 0.75° x 0.375°, with the SICOPOLIS cells nested (edges -180.75 + 1.5 i, 20.625 + 0.75 j)."
function global_grid(gs::LonLatGrid)
    g = LonLatGrid(collect(-179.625:0.75:179.625), collect(-89.8125:0.375:89.8125))
    edge_lon = gs.lon[1] - gs.dlon / 2
    edge_lat = gs.lat[1] - gs.dlat / 2
    isinteger((edge_lon + 180) / 0.75) && isinteger((edge_lat + 90) / 0.375) ||
        error("the SICOPOLIS grid does not nest in the global grid")
    return g
end

"PaleoMIST H_ice and f_ice at `age` on the grid `g` (remapped conservatively)."
function paleomist(g, age)
    NCDataset(prepared(PALEOMIST...)) do ds
        m = AlignedMap(g, lonlat_grid(ds))
        n = findfirst(==(age), Float64.(ds["time"].var[:]))
        n === nothing && error("PaleoMIST: no step at $age years ago")
        (remap(m, ds["H_ice"].var[:, :, n])[1], remap(m, ds["f_ice"].var[:, :, n])[1])
    end
end

function write_global(path, g, ages, s, w)
    m = AlignedMap(g, s.g)
    _, cov = remap(m, ones(Float32, size(s.g)))               # 1 inside the SICOPOLIS band, 0 outside
    cov = min.(cov, 1f0)
    H0, f0 = paleomist(g, 0.0)
    H20, f20 = paleomist(g, T_ANT)
    ant = [lat < LAT_ANT for _ in g.lon, lat in g.lat]
    dH = ifelse.(ant, H20 .- H0, 0f0)
    df = ifelse.(ant, f20 .- f0, 0f0)
    rm(path; force=true)
    NCDataset(path, "c") do ds
        defVar(ds, "lon", g.lon, ("lon",); attrib=["units" => "degrees_east", "standard_name" => "longitude"])
        defVar(ds, "lat", g.lat, ("lat",); attrib=["units" => "degrees_north", "standard_name" => "latitude"])
        defVar(ds, "time", ages, ("time",); attrib=["units" => "years ago", "long_name" => "time (years before 1950 CE)"])
        vH = defVar(ds, "H_ice", Float32, ("lon", "lat", "time"); deflatelevel=1, shuffle=true,
                    chunksizes=[length(g.lon), length(g.lat), 1],
                    attrib=["units" => "m", "long_name" => "ice thickness",
                            "comment" => "20.625-85.875N: SICOPOLIS in CLIMBER-2 (grounded and floating ice); " *
                                         "elsewhere PaleoMIST 1.0 at 0 ka (grounded ice) plus, south of 55S, " *
                                         "w (PaleoMIST at 20 ka - at 0 ka), w = max(dV_NH / dV_NH(20 ka), 0) " *
                                         "(variable w_ant)"])
        vf = defVar(ds, "f_ice", Float32, ("lon", "lat", "time"); deflatelevel=1, shuffle=true,
                    chunksizes=[length(g.lon), length(g.lat), 1],
                    attrib=["units" => "1", "long_name" => "ice area fraction",
                            "comment" => "20.625-85.875N: the fraction with ice (H_ice > 0) of the SICOPOLIS " *
                                         "cells; elsewhere f_ice of PaleoMIST 1.0 at 0 ka plus, south of 55S, " *
                                         "w (f_ice at 20 ka - at 0 ka), clamped to [0, 1]"])
        defVar(ds, "w_ant", Float32.(w), ("time",);
               attrib=["units" => "1", "long_name" => "weight of the Antarctic glacial anomaly",
                       "comment" => "max(dV_NH / dV_NH(20 ka), 0), dV_NH the SICOPOLIS grounded ice volume " *
                                    "change from 0 ka"])
        (any(isnan, H0) || any(isnan, H20) || any(isnan, f0) || any(isnan, f20)) && error("PaleoMIST: NaN on the grid")
        for k in eachindex(ages)
            Hn, _ = remap(m, s.H[:, :, k])
            fn, _ = remap(m, Float32.(s.H[:, :, k] .> 0))
            wk = Float32(w[k])
            # outside the band remap gives NaN with cov = 0
            vH[:, :, k] = ifelse.(cov .> 0, cov .* Hn, 0f0) .+ (1 .- cov) .* max.(H0 .+ wk .* dH, 0f0)
            vf[:, :, k] = ifelse.(cov .> 0, cov .* fn, 0f0) .+ (1 .- cov) .* clamp.(f0 .+ wk .* df, 0f0, 1f0)
        end
        any(isnan, vH.var[:, :, :]) && error("NaN in H_ice")
        set_global!(ds, "Northern Hemisphere ice sheets of CLIMBER-2 (SICOPOLIS) over the last 3 Myr " *
                        "(Willeit et al., 2019), the ice of CESM-3Ma; elsewhere PaleoMIST 1.0 at present " *
                        "with its Antarctic glacial anomaly scaled by the NH ice volume",
                    "$SICO (1.5° x 0.75°, nested: each cell is 2 x 2 cells of this grid) and $(PALEOMIST[2]) " *
                    "of $(PALEOMIST[1]) (0.25°, remapped conservatively) at 0 and $(round(Int, T_ANT)) years ago")
    end
    println("Wrote $path")
end

function write_topo(path, s)
    nx, ny, nt = size(s.H)
    rm(path; force=true)
    NCDataset(path, "c") do ds
        defVar(ds, "lon", s.g.lon, ("lon",); attrib=["units" => "degrees_east", "standard_name" => "longitude"])
        defVar(ds, "lat", s.g.lat, ("lat",); attrib=["units" => "degrees_north", "standard_name" => "latitude"])
        defVar(ds, "time", s.ages, ("time",); attrib=["units" => "years ago", "long_name" => "time (years before 1950 CE)"])
        defVar(ds, "z_bed", s.zb, ("lon", "lat", "time"); deflatelevel=1, shuffle=true,
               attrib=["units" => "m", "long_name" => "bed elevation relative to present-day sea level"])
        zs = similar(s.H)
        for k in 1:nt, j in 1:ny, i in 1:nx
            zs[i, j, k] = surface(s.H[i, j, k], s.zb[i, j, k], s.z_sl[k])
        end
        defVar(ds, "z_srf", zs, ("lon", "lat", "time"); deflatelevel=1, shuffle=true,
               attrib=["units" => "m", "long_name" => "surface elevation relative to present-day sea level",
                       "comment" => "z_bed + H_ice where grounded, z_sl + (1 - rho_i/rho_sw) H_ice where " *
                                    "floating, max(z_bed, z_sl) without ice (rho_i 910, rho_sw 1028)"])
        zsl = similar(s.H)
        for k in 1:nt
            zsl[:, :, k] .= s.z_sl[k]
        end
        defVar(ds, "z_sl", zsl, ("lon", "lat", "time"); deflatelevel=1, shuffle=true,
               attrib=["units" => "m", "long_name" => "sea level relative to present (CLIMBER-2, seal)",
                       "comment" => "uniform in space: a field, so that the bed with it reads as the bed and sea " *
                                    "level of the ice-sheet models (e.g. kryos' data ice)"])
        set_global!(ds, "Bed and surface of the Northern Hemisphere ice sheets of CLIMBER-2 (SICOPOLIS) over " *
                        "the last 3 Myr (Willeit et al., 2019), the ice of CESM-3Ma",
                    "$SICO (bedrock_elevation, ice_thickness) and the sea level of $SERIES, on the SICOPOLIS grid")
    end
    println("Wrote $path")
end

function set_global!(ds, title, comment)
    ds.attrib["title"] = title
    ds.attrib["references"] = REFERENCES
    ds.attrib["doi"] = "10.1126/sciadv.aav7337"
    ds.attrib["license"] = LICENSE
    ds.attrib["comment"] = comment
    foreach(((k, v),) -> ds.attrib[k] = v, provenance_attrib("icehistory"))
end

s = read_sico()
println("SICOPOLIS: $(join(size(s.H), " x ")), $(s.ages[1]) to $(s.ages[end]) years ago")
dV = volume_sle(s.H, s.zb, s.z_sl, cell_area(s.g))
dV .-= dV[end]                                              # change from 0 ka (last step)
k20 = findfirst(==(T_ANT), s.ages)
w = max.(dV ./ dV[k20], 0.0)
println("dV_NH (m SLE): 20 ka $(round(dV[k20]; digits=1)), min $(round(minimum(dV); digits=1)), " *
        "max $(round(maximum(dV); digits=1)); w_ant max $(round(maximum(w); digits=2))")

dir = prepared_dir(SOURCE)
mkpath(dir)
write_topo(joinpath(dir, "Willeit2019_CLIMBER2_topo.nc"), s)
write_global(joinpath(dir, "Willeit2019_CLIMBER2.nc"), global_grid(s.g), s.ages, s, w)
