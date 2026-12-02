# Shared by the prepare.jl of ice histories.

"""
    bed(z_topo, z_srf, f_ice, H) -> z_bed

The bed of an ice history that gives the topography `z_topo` (the surface of land and
grounded ice, the sea floor under floating ice and in the open ocean), the surface
`z_srf` (that of floating ice included) and the ice thickness `H`, all relative to the
same sea level, on one grid: under grounded ice (`f_ice` > 0 and the surface `z_srf` at
`z_topo`), the surface minus the ice thickness; elsewhere `z_topo`, which is the land
surface, the sea floor in the open ocean and the sea floor under floating ice (where
`z_srf` > `z_topo`). GLAC-1D (PMIP4) and ICE-6G_C give their fields this way.
"""
bed(z_topo, z_srf, f_ice, H) = ifelse.((f_ice .> 0) .& (z_srf .== z_topo), z_srf .- H, z_topo)
