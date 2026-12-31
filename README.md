# NGC 2992: X-ray spectral and timing analysis

Isaac Gutierrez, with Dr. Michael Nowak (Washington University in St. Louis).

NGC 2992 is a Seyfert galaxy. This project studies its iron emission lines, soft X-ray excess, obscuration
and variability with NuSTAR and XMM-Newton. It began as a reanalysis of
[Marinucci et al. 2020](https://academic.oup.com/mnras/article/496/3/3412/5857190) (MNRAS 496, 3412).

## Results so far

Preliminary, as of 30 December 2026.

- **NuSTAR:** the brightness varies significantly within both observations. The colours show no significant
  change. Earlier plots suggested one because their error bars were too small.
- **XMM-Newton iron lines:** two narrow lines from highly ionized iron (Fe XXV at 6.7 keV, Fe XXVI at 6.97 keV) improve
  the fit in both observations, and do better than a broad relativistic line. 0840920301 still improves somewhat
  when a broad line is added as well, but its energy is not pinned down, so it is not a detection. See `results/`.
- **Not settled:** the covering fraction. Fits near 30% and near 85% both exist, and the 30% ones are better. The soft
  excess temperature changes with it (0.06 or 1.2 keV). Do not quote either yet.

## Start here

On tiberius:

    ./start_isis.sh        # opens ISIS with every project function loaded

Then type a function name at the `isis>` prompt, for example `figure32;` or `color_tests;`.

| Folder | What is in it |
|---|---|
| `code/` | All analysis code, numbered in the order it is used |
| `data/` | Extracted spectra, light curves and responses |
| `results/` | Saved fits, with a guide to what each one is |
| `figures/` | Saved plots, by mission |
| `docs/` | Guides, known issues, the summer 2025 write-up, and `notes/` |
| `reproduce/` | Scripts to rebuild the data from the raw files, and processing logs |
| `presentations/` | Proposal, abstracts and posters |

If a path changes, edit `config.sl`. It is the only file with data paths in it.

## Observations

| Mission | ObsID | Name in code | Plot colour |
|---|---|---|---|
| NuSTAR | 90501623002 | `obA` | blue (4) |
| NuSTAR | 60160371002 | `obB`, or prefix `b_` | orange (8) |
| XMM-Newton | 0840920301 | `A`, `_a`, `301` | purple (12) |
| XMM-Newton | 0840920201 | `B`, `_b`, `201` | green (17) |

The XMM colour figures (33-41) use blue and orange instead of purple and green. The full data live on tiberius in
`/man1/gisaac/NGC_2992/Extracted_Data`, and the code reads them from there.

## Code

| File | Contents |
|---|---|
| `00_globals.sl` | Shared variables |
| `01_nustar_extraction.sl` | `nupipeline` and `nuproducts` runs. Slow, one-time |
| `02_nustar_colors.sl` | Figures 1-32: spectra, energy bands, light curves, colours |
| `03_nustar_models.sl` | `modeling_setup`, then the `obA_...` and `obB_...` fits |
| `04_xmm_lightcurves.sl` | pn light curves, source and background |
| `05_xmm_colors.sl` | Figures 33-41: colours and extrema selection |
| `06_xmm_pn_models.sl` | `XMM_load`, grouping, and the pn fits, ending in `adj1` to `adj3` |
| `07_rgs_lines.sl` | RGS spectra and emission-line fits |
| `08_in_progress.sl` | Fe XVIII and soft excess, unfinished |
| `09_utils.sl` | `legend` |
| `10_color_test.sl` | `color_tests`: do the NuSTAR colours really change? |
| `11_line_tests.sl` | `line_options`: which iron lines do the XMM spectra need? |

## Good to know

- `docs/ISIS_AND_LIBRARIES.md` explains ISIS and Dr. Nowak's library. `docs/CODE_ISSUES.md` lists known problems.
- The isisscripts library is not copied here. The code loads the one on tiberius. The version used was
  `504a51a` (built 2025-08-05).
- Older files, including the original single-file code, are in the Git tag `before-cleanup`.
- Save any fit you may quote in `results/`, and give a changed model a new name.
