# IceHistory: paleo ice sheets and topography

Reconstructions of past ice sheets and topography (glacial cycles, Pliocene), remapped
onto the grids of the domains and onto global lon-lat grids. IceHistory is a thematic
dataset made by remapping (see [Gridded
data](https://fesmc.github.io/FesmData/remap.html)): its products are defined in
`IceHistory/remap.toml`.

## Products

| Product | Source | Fields | Domains |
|---|---|---|---|
| `IceHistory-ICE5G` | Peltier (2004): ICE-5G v1.2, 1°, 21-0 ka, [doi:10.1146/annurev.earth.32.082503.144359](https://doi.org/10.1146/annurev.earth.32.082503.144359) | `z_topo` (topography incl. bathymetry), `H_ice`, `f_ice`, on `time` (years ago) | Antarctica, GreenlandPaleo, Greenland, North, Laurentide, Eurasia, Global |
| `IceHistory-ICE6G_C` | Peltier et al. (2015), Argus et al. (2014): ICE-6G_C (VM5a), 1°, 26-0 ka, [doi:10.1002/2014JB011176](https://doi.org/10.1002/2014JB011176) | `z_topo`, `z_srf`, `dz_topo`, `H_ice`, `f_ice`, `f_land`, `z_bed` (derived: the surface minus `H_ice` under grounded ice, `z_topo` elsewhere), on `time` (years ago) | Antarctica, GreenlandPaleo, Greenland, North, Laurentide, Eurasia, Global |
| `IceHistory-ICE6G_D` | Peltier et al. (2018): ICE-6G_D (VM5a), Antarctica south of 60°S, Gaussian grid about 0.35°, 122.5 ka to 0.25 ka after present, [doi:10.1002/2016JB013844](https://doi.org/10.1002/2016JB013844) | `H_ice`, `H_ice_grounded`, `z_topo`, on `time` (years ago) | Antarctica |
| `IceHistory-PRISM4` | Dowsett et al. (2016): PRISM4 (PlioMIP2) boundary conditions, 1°, [doi:10.5194/cp-12-1519-2016](https://doi.org/10.5194/cp-12-1519-2016) | `z_topo_enh`, `z_topo_std`, `z_topo_mod` (enhanced, standard Pliocene, modern), `mask_enh`, `mask_std` (0 ocean, 1 land, 2 ice) | Antarctica, GreenlandPaleo, Greenland, North, Laurentide, Eurasia, Global |
| `IceHistory-Batchelor2019` | Batchelor et al. (2019): Northern Hemisphere ice-sheet extents, 18 time slices from 3.1 Ma to the LGM, rasterized at 2 km, [doi:10.1038/s41467-019-11601-2](https://doi.org/10.1038/s41467-019-11601-2) | `f_ice_best`, `f_ice_min`, `f_ice_max` (best-estimate, minimum and maximum extents), on `time` (years ago) | GreenlandPaleo, Greenland, North, Laurentide, Eurasia (grids of 2 km and coarser) |
| `IceHistory-PaleoMIST` | Gowan et al. (2021): PaleoMIST 1.0, minimal MIS 3 scenario for North America (ice-free Hudson Bay at times), 0.25°, 80-0 ka every 2.5 kyr, [doi:10.1594/PANGAEA.905800](https://doi.org/10.1594/PANGAEA.905800) | `z_topo`, `z_bed`, `H_ice`, `dz_sl` (sea-level change), `f_ice` (from the 5 km regional reconstructions), on `time` (years ago) | Antarctica, GreenlandPaleo, Greenland, North, Laurentide, Eurasia, PatagoniaPaleo, Global |
| `IceHistory-PaleoMIST_max` | Gowan et al. (2021): PaleoMIST 1.0, maximal MIS 3 scenario for North America (ice over Hudson Bay throughout MIS 3), 0.25°, 80-0 ka every 2.5 kyr, [doi:10.1594/PANGAEA.905800](https://doi.org/10.1594/PANGAEA.905800) | `z_topo`, `z_bed`, `H_ice`, `dz_sl` (sea-level change), `f_ice` (from the 5 km regional reconstructions), on `time` (years ago) | Antarctica, GreenlandPaleo, Greenland, North, Laurentide, Eurasia, PatagoniaPaleo, Global |
| `IceHistory-PaleoMIST_taub` | Gowan et al. (2021): basal shear stress of PaleoMIST 1.0 (both scenarios), the domains of ICESHEET 2.0 (North America with Greenland, Eurasia, Antarctica, Patagonia) on their 5 km grids, 80-0 ka every 2.5 kyr, [doi:10.1038/s41467-021-21469-w](https://doi.org/10.1038/s41467-021-21469-w) | `taub_domain` (domain id, classes), `taub_map` (base value, Pa), `mask_extended`; per domain (`domain`): `domain_id`, `region`, `taub`, `taub_min`, `taub_max`, `taub_t` on `time` (years ago, Pa) | Antarctica, GreenlandPaleo, North, PatagoniaPaleo (8 km and coarser) |
| `IceHistory-GLAC1D` | Tarasov et al. (2012), Briggs et al. (2014), Tarasov & Peltier (2002): GLAC-1D for PMIP4, global, 1° x 0.5° (`H_ice` 0.5° x 0.25°), 26-0 ka every 100 years, [doi:10.1016/j.epsl.2011.09.010](https://doi.org/10.1016/j.epsl.2011.09.010) | `z_topo` (sea floor under ice shelves), `z_srf`, `H_ice`, `f_ice`, `z_bed` (derived: the surface minus `H_ice` under grounded ice, `z_topo` elsewhere), on `time` (years ago) | Antarctica, GreenlandPaleo, Greenland, North, Laurentide, Eurasia, Global |
| `IceHistory-GLAC1D_nn9927` | GLAC-1D, North America nn9927 (better fit to the constraints) with Greenland, and Antarctica nn4041, 1° x 0.5°, 120-0 ka (every 1 kyr to 30 ka, then 100 years); no Eurasia | `H_ice`, `H_lake` (lake water thickness, North America), on `time` (years ago) | Antarctica, GreenlandPaleo, Greenland, North, Laurentide, Global |
| `IceHistory-GLAC1D_nn9894` | GLAC-1D, North America nn9894 (more ice at the LGM) with Greenland, and Antarctica nn4041, 1° x 0.5°, 120-0 ka; no Eurasia | `H_ice`, on `time` (years ago) | Antarctica, GreenlandPaleo, Greenland, North, Laurentide, Global |
| `IceHistory-GLAC1D_80k` | GLAC-1D extended to 80 ka, global, 0.5° x 0.25°: North America nn9894 (as in PMIP4) with Greenland, and Antarctica nn4041; elsewhere the PMIP4 GLAC-1D (Eurasia etc.) from 26 ka and PaleoMIST 1.0 (Gowan et al., 2021) before; 80-0 ka (every 1 kyr to 30 ka, then 100 years) | `H_ice`, `f_ice`, on `time` (years ago) | Antarctica, GreenlandPaleo, Greenland, North, Laurentide, Eurasia, Global |
| `IceHistory-GLAC1D_nn9927_80k` | The same with North America nn9927 | `H_ice`, `f_ice`, on `time` (years ago) | Antarctica, GreenlandPaleo, Greenland, North, Laurentide, Eurasia, Global |
| `IceHistory-Willeit2019` | Willeit et al. (2019): the Northern Hemisphere ice sheets of CLIMBER-2 (SICOPOLIS, 1.5° x 0.75°), the ice imposed in CESM-3Ma (Yun et al., 2023), 3 Ma to present every 1 kyr, [doi:10.1126/sciadv.aav7337](https://doi.org/10.1126/sciadv.aav7337); outside 20.625-85.875°N PaleoMIST 1.0 at present, with its Antarctic glacial anomaly scaled by the NH ice volume (see `Willeit2019_climber2/README.md`) | `H_ice`, `f_ice`, on `time` (years ago) | GreenlandPaleo (16 km and coarser), North (32 km and coarser), Global (0.5° and coarser) |
| `IceHistory-Willeit2019_topo` | The same simulation: bed and physical surface of the Northern Hemisphere, relative to present-day sea level, and the sea level | `z_bed`, `z_srf`, `z_sl`, on `time` (years ago) | GreenlandPaleo (16 km and coarser), North (32 km and coarser) |
| `IceHistory-PaleoGrIS` | Leger et al. (2024): PaleoGrIS 1.0 isochrone buffers, 1 km, [doi:10.17632/nh57cz4gys.1](https://doi.org/10.17632/nh57cz4gys.1) | `age_deglac` (time of deglaciation, years ago, 13-7 ka), `age_deglac_err` | GreenlandPaleo, Greenland (grids of 1 km and coarser) |
| `IceHistory-Dalton2020` | Dalton et al. (2020): ice-margin chronology of the North American Ice Sheet Complex (with Greenland and the Canadian Arctic ice caps), 36 isochrones 22.1-0.91 cal ka (18-1 14C ka), rasterized at 2 km, [doi:10.1016/j.quascirev.2020.106223](https://doi.org/10.1016/j.quascirev.2020.106223) | `f_ice`, `age_14c` (radiocarbon age), on `time` (years ago) | North, Laurentide, Eurasia (grids of 2 km and coarser) |
| `IceHistory-DATED1` | Hughes et al. (2016): DATED-1, time-slice reconstructions of the Eurasian ice sheets, 25-10 ka every 1 kyr, rasterized at 2 km, [doi:10.1594/PANGAEA.848117](https://doi.org/10.1594/PANGAEA.848117) | `f_ice` (most-credible extent), `f_ice_min`, `f_ice_max`, on `time` (years ago) | North, Laurentide, Eurasia (grids of 2 km and coarser) |
| `IceHistory-Dalton2022` | Dalton, Stokes and Batchelor (2022): the Laurentide and Innuitian ice sheets before the LGM (the Cordilleran ice of Batchelor et al., 2019), 19 time slices every 5 kyr from 115 to 25 ka, rasterized at 2 km, [doi:10.1016/j.earscirev.2021.103875](https://doi.org/10.1016/j.earscirev.2021.103875) | `f_ice` (best estimate), `f_ice_min`, `f_ice_max`, on `time` (years ago) | North, Laurentide, Eurasia (grids of 2 km and coarser) |
| `IceHistory-NADI1` | Dalton et al. (2023): NADI-1, North American Deglacial Isochrones of the Laurentide, Cordilleran and Innuitian ice sheets, 49 time steps every 500 years from 25 to 1 ka (calendar), rasterized at 2 km, [doi:10.5281/zenodo.8161764](https://doi.org/10.5281/zenodo.8161764) | `f_ice` (optimal), `f_ice_min`, `f_ice_max`, on `time` (years ago) | North, Laurentide, Eurasia (grids of 2 km and coarser) |
| `IceHistory-Margold2015` | Margold et al. (2015): Laurentide ice streams, rasterized at 1 km, [doi:10.1080/17445647.2014.912036](https://doi.org/10.1080/17445647.2014.912036), with their activity from Stokes et al. (2016), [doi:10.1038/nature16947](https://doi.org/10.1038/nature16947) | `f_stream`, `f_stream_lgm` (streams active at 21.8 ka), `age_stream_start`, `age_stream_end` (years ago) | North, Laurentide |
| `IceHistory-Batchelor2019_PaleoMIST_LGC` | Batchelor et al. (2019) in the Northern Hemisphere and PaleoMIST 1.0 (Gowan et al., 2021) in the Southern Hemisphere, 0.1°, 80-21 ka (replaces `Batchelor2019_ice_masks_lgc.nc` of v1, used by CLIMBER-X) | `f_ice_best`, `f_ice_min`, `f_ice_max`, on `time` (years ago: 80000, 65000, 45000, 40000, 35000, 30000, 26500, 21000) | Global |

Each file `<GRID>_IceHistory-<Source>.nc` also has `f_valid`, the fraction of each cell
covered by the source. Fields are remapped conservatively and, on grids finer than the
source, smoothed with a Gaussian of half the source spacing; the masks are remapped as
classes (the class covering most of each cell). The shear stress domains of PaleoMIST
(`taub_domain`, classes) and their base value (`taub_map`) are extended, on the 5 km
grids of the source, to the nearest domain within 150 km of the ice of PaleoMIST
(`mask_extended`), so that every cell with ice in `IceHistory-PaleoMIST` has a domain;
the value of each domain at each time is `taub_t` (see
`Gowan2021_PaleoMIST_taub/README.md`). The domain list is the same on every grid: all
domains of the four regions (993), whether or not they have cells there (since v2.4.1;
before, the grids other than PatagoniaPaleo listed the 949 domains of the first three
regions). `IceHistory-PaleoMIST_taub` is under the GPL-3.0-only
(see Licences). Ice extents from outlines (Batchelor,
Margold, Dalton, DATED-1) are rasterized as area fractions at 2 km and 1 km, so that remapping gives the fraction of
each cell. The global attribute `remap_method` records what was done on each grid.

## Precision

The float fields are rounded on output to a tolerance by kind (see [Precision and file
sizes](https://fesmc.github.io/FesmData/precision.html)): elevations and
thicknesses (`z_*`, `dz_*`, `H_ice*`) to 0.01 m; fractions (`f_*`) to 0.001; ages
(`age_*`) to 3 significant digits; the shear stress `taub_map` to 3 significant digits.
The masks of PRISM4, the domains of PaleoMIST and their values (`taub*`, off the grid)
are exact.

## Licences

| Source | Licence |
|---|---|
| Peltier (2004), ICE-5G | None stated; cite Peltier (2004) |
| Peltier et al. (2015), ICE-6G_C | None stated; cite Peltier et al. (2015) and Argus et al. (2014) |
| Peltier et al. (2018), ICE-6G_D | Supporting information of the article (Wiley terms), assumed to be redistributable; obtained through the isostasy_data archive (Zenodo, doi:10.5281/zenodo.11175418); cite also Argus et al. (2014), Peltier et al. (2015) |
| Dowsett et al. (2016), PRISM4 | Public domain (USGS); no licence in the files |
| Batchelor et al. (2019) | No licence stated for the shapefiles (OSF); article CC BY 4.0; cite the article |
| Gowan et al. (2021), PaleoMIST 1.0 | CC BY 4.0 (PANGAEA) |
| Gowan et al. (2021), PaleoMIST 1.0 basal shear stress (`IceHistory-PaleoMIST_taub`) | GPL-3.0-only: derived from the input files of the global/ setup of ICESHEET 2.0 (E. J. Gowan, GNU GPL v3), released under the same licence (attribute `license` of the files and of their registry entries) |
| Tarasov et al. (2012), GLAC-1D | None stated; cite Tarasov et al. (2012), Briggs et al. (2014), Tarasov & Peltier (2002) and, for the PMIP4 files, Tarasov et al. (2014) and Abe-Ouchi et al. (2013) |
| Leger et al. (2024), PaleoGrIS 1.0 | CC BY 4.0 (Mendeley Data) |
| Dalton et al. (2020) | No licence stated for the shapefiles (supplementary data of the article, Elsevier); the rasterized product is released with attribution, cite Dalton et al. (2020) |
| Willeit et al. (2019), CLIMBER-2 | Provided by M. Willeit (PIK) for redistribution with attribution; cite Willeit et al. (2019). Outside 20.625-85.875°N, PaleoMIST 1.0 (CC BY 4.0) |
| Hughes et al. (2016), DATED-1 | CC BY 3.0 (PANGAEA) |
| Margold et al. (2015), with Stokes et al. (2016) | Outlines CC BY 4.0 (figshare); ages from the source data of Stokes et al. (2016), Nature, no open licence stated |

## Making the dataset

```bash
julia -t 8 fesmdata.jl remap IceHistory
```

See [GHF](https://fesmc.github.io/FesmData/datasets/ghf.html#making-the-dataset) for
making single products and adding a source.
