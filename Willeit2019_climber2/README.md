# CLIMBER-2 Northern Hemisphere ice sheets, 3 Ma to present (Willeit et al., 2019)

The Northern Hemisphere ice sheets simulated by SICOPOLIS in CLIMBER-2 over the last 3 Myr
(best MEGA simulation of Willeit et al., 2019). They are the ice sheets imposed in the
transient CESM-3Ma simulation (Yun et al., 2023), on which the emulator
[PaleoEmu](https://github.com/fesmc/PaleoEmu) is trained, and the target of ice-sheet
simulations forced by it.

References: Willeit, M., Ganopolski, A., Calov, R. and Brovkin, V., Sci. Adv., 5,
eaav7337, 2019, [doi:10.1126/sciadv.aav7337](https://doi.org/10.1126/sciadv.aav7337); Yun,
K.-S. et al., Clim. Past, 19, 1951-1974, 2023,
[doi:10.5194/cp-19-1951-2023](https://doi.org/10.5194/cp-19-1951-2023). For Antarctica,
also those of `../Gowan2021_PaleoMIST1.0/`.

## Licence

Provided by M. Willeit (PIK) for redistribution with attribution: cite Willeit et al.
(2019). PaleoMIST 1.0 (Antarctica and the ice outside 20.625-85.875°N): CC BY 4.0.

## Original data

Not public elsewhere; provided by M. Willeit. Two files in the folder of
`willeit2019_climber2` in `datamanifest.toml` (`$FESMDATA_SOURCES/willeit2019_climber2/`;
on Levante a copy is in `/work/ba1442/data/Willeit2019/`):

- `sico_NH_H_zs_zb_Willeit_etal_2019.nc`: `ice_thickness`, `surface_elevation` and
  `bedrock_elevation` on 1.5° x 0.75° (21-85.5°N), 3001 steps every 1 kyr from 3 Ma to the
  present (`time` in years, negative before present), extracted from `megarun_ice.nc`
  (SICOPOLIS sico_2d output of the runs NYRSR.\*.imgscnrc2.3.imgscnrsd.1). Elevations are
  relative to present-day sea level; over the ocean `surface_elevation` is the sea floor,
  over floating ice the bed plus the thickness.
- `Willeit_etal_2019.nc`: time series of the simulation on the same times: `co2`, `temp`,
  `sst`, `seal` (sea level relative to present, 1.30 times the NH ice-volume change) and
  `d18O`.

## Prepare and remap

```bash
julia --project=Willeit2019_climber2 Willeit2019_climber2/prepare.jl
julia -t 8 fesmdata.jl remap IceHistory Willeit2019 Willeit2019_topo
```

`prepare.jl` writes two files to `$FESMDATA_PREPARED/Willeit2019_climber2/` (see
`Remap/README.md`), with `time` in years ago (before 1950 CE, 3000000 to 0, oldest first):

- `Willeit2019_CLIMBER2.nc` (product `Willeit2019`): `H_ice` (m) and `f_ice` (1) on a global
  0.75° x 0.375° grid in which the SICOPOLIS cells nest (2 x 2 cells each), and `w_ant`.
  - 20.625-85.875°N: the SICOPOLIS ice (grounded and floating), `f_ice` its fraction with
    ice.
  - Elsewhere: PaleoMIST 1.0 at 0 ka (grounded ice; remapped conservatively from 0.25°)
    and, south of 55°S, its glacial anomaly scaled by the Northern Hemisphere ice volume,
    `H_0 + w (H_20 - H_0)`, with `w = max(dV_NH / dV_NH(20 ka), 0)` (`w_ant`) and `dV_NH`
    the change of the SICOPOLIS grounded ice volume from 0 ka. CLIMBER-2 simulated only the
    Northern Hemisphere ice; this Antarctica (its volume 16 m SLE above the present at
    20 ka, without the part below flotation removed) is a load for
    solid-Earth models and the ice outside the domains of an ice-sheet model. With it the
    ice volume falls short of the sea level of the simulation, which adds 30 % of the NH
    change.
- `Willeit2019_CLIMBER2_topo.nc` (product `Willeit2019_topo`): on the SICOPOLIS grid,
  `z_bed` and `z_srf` (m, relative to present-day sea level) and `z_sl` (the sea level of
  the simulation, `seal`, as a field uniform in space). `z_srf` is the physical surface: `z_bed + H_ice` where the ice
  is grounded (`H_ice + min(z_bed - z_sl, 0) rho_sw/rho_i > 0`, rho_i 910, rho_sw
  1028 kg m-3), `z_sl + (1 - rho_i/rho_sw) H_ice` where it floats, `max(z_bed, z_sl)`
  without ice.
