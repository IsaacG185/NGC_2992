# NGC 2992: X-ray spectral and timing analysis

Isaac Gutierrez, with Dr. Michael Nowak (Washington University in St. Louis).

NGC 2992 is a Seyfert galaxy. The project began as a reanalysis of the iron K lines reported by
Marinucci et al. 2020 (MNRAS 496, 3412) and now includes the soft excess, obscuration and variability.

## Start here

On tiberius:

    ./check_data.sh        # are the data files where the code expects them?
    ./start_isis.sh        # opens ISIS with every project function loaded

Then type a function name at the `isis>` prompt, for example `figure32;` or `XMM_A_adj1;`.
If a path changes, edit `config.sl`. It is the only file with data paths in it.

| If you want to... | Open |
|---|---|
| Learn ISIS and what Dr. Nowak's library does | `docs/ISIS_AND_LIBRARIES.md` |
| See known problems in the code, most important first | `docs/CODE_ISSUES.md` |
| Follow the summer 2025 analysis step by step | `docs/summer_2025_writeup.txt` |
| See current tasks | `notes/spring_2026_to_do.txt` |

## Observations

| Mission | ObsID | Name in code | Plot colour |
|---|---|---|---|
| NuSTAR | 90501623002 | `obA` | blue (4) |
| NuSTAR | 60160371002 | `obB`, or prefix `b_` | orange (8) |
| XMM-Newton | 0840920301 | `A`, `_a`, `301` | purple (12) |
| XMM-Newton | 0840920201 | `B`, `_b`, `201` | green (17) |
| Chandra HETG | to be confirmed | none yet | none yet |

The XMM colour figures (33-41) use blue and orange instead of purple and green.
The full data live on tiberius in `/man1/gisaac/NGC_2992/Extracted_Data`, and the code reads them from there.
Copies of the small finished files (spectra, light curves, responses) are in `data/extracted`.

## Code

`ngc2992.sl` loads these in order. Together they are the old `project_code.isis`.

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

## Other folders

| Folder | Contents |
|---|---|
| `docs/` | Guides, setup, extraction and the summer 2025 write-up |
| `notes/` | Working notes and to-do lists |
| `figures/` | Saved plots, by mission |
| `presentations/` | Proposal, abstracts, posters |
| `references/` | ISIS manual, XMM handbook, Marinucci 2020 |
| `external/isisscripts/` | Copy of the library. The code loads the server's copy, not this one |
| `archive/` | Original files that were split, replaced or duplicated |

## Habits that keep this tidy

- Sort new work by topic, not by semester. Git already records the dates.
- Save every fit you may quote, with `save_par("results/NAME.par");`, and commit it.
- When a model changes, give it a new name. Do not reuse `adj1`.
