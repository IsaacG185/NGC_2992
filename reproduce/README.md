# Reproducing this project from scratch

| Step | How |
|---|---|
| 1. Get the raw data | Download the four observations below |
| 2. Process NuSTAR | `process_nustar.sh OBSID RAW_FOLDER OUTPUT_FOLDER` |
| 3. Process XMM | `process_xmm.sh OBSID ODF_FOLDER OUTPUT_FOLDER` |
| 4. Point the code at the new files | Set `NGC2992_DATA`, or edit `config.sl` |
| 5. Make plots and fits | `./start_isis.sh`, then a function name such as `figure32;` |

To check only steps 4 and 5, skip processing and set `NGC2992_DATA` to this repository's `data/extracted`.

## Raw data

| ObsID | Mission | Source |
|---|---|---|
| 90501623002 | NuSTAR | https://heasarc.gsfc.nasa.gov/FTP/nustar/data/obs/05/9//90501623002/ |
| 60160371002 | NuSTAR | https://heasarc.gsfc.nasa.gov/FTP/nustar/data/obs/01/6//60160371002/ |
| 0840920301 | XMM-Newton | https://nxsa.esac.esa.int/nxsa-web/#search (search by ID) |
| 0840920201 | XMM-Newton | https://nxsa.esac.esa.int/nxsa-web/#search (search by ID) |

Unzip the XMM ODF files after downloading.

## Software used in summer 2025, from the write-up

- SAS 22.1.0 (`xmmsas_22.1.0-a8f2c2afa-20250304`)
- HEASoft 6.35.2 for the XMM steps
- ISIS 1.6.2-51 (checked December 2026)

`provenance/` holds the exact XMM calibration lists, any processing logs, file lists and installed software versions.
`save_provenance.sh` creates it on tiberius.

## Not reproducible yet

- **Checked for one observation so far.** Rerunning NuSTAR 60160371002 from the raw files (December 2026) gave the
  same exposure times and source counts within 0.1%. NuSTAR 90501623002 and both XMM observations have not been rerun.
- **NuSTAR calibration version** used in June 2025 is not written down. Newer calibration gives slightly
  different files. The processed files' headers may record it.
- **Saved fits and the code do not match for some XMM models.** See `docs/CODE_ISSUES.md`, item 6.
- **Extrema spectra** (`extrema_src_spectra`) are left out on purpose, because their time intervals are wrong
  (item 7). The original commands are in `docs/summer_2025_writeup.txt`.
- **Dr. Nowak's 2026 spectra and model** are his files, in `/man1/SOURCES/NGC2992` on tiberius. Ask him
  before adding them here.
- `XMM_src_a_lc.fits` and the three matching light curves are missing on tiberius. The code that makes them
  (`code/04_xmm_lightcurves.sl`) uses a source circle that does not match the one above.
