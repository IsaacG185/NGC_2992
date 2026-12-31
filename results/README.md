# Saved fits

Load any `.par` file in ISIS with `load_par("results/...");`.
Files ending in `_limits.par` are the `conf_loop` output, where `min` and `max` are the confidence limits.

| Folder | What it is | Use it? |
|---|---|---|
| `xmm_iron_lines/` | December 2026 test of which iron lines the XMM spectra need. Made by `code/11_line_tests.sl` | Yes, preliminary |
| `xmm_covering_scan/` | Summer 2025 fits with the covering fraction (`pcf`) frozen at each value in the file name | Superseded |
| `nustar_fits/` | Summer 2025 NuSTAR fits, named `observation_model` | Yes, with care |

The two 2025 folders keep the final fits only. About 1,900 temporary files that `conf_loop` left behind are in the
Git tag `before-cleanup`.

## Iron line test

Improvement in chi-squared over the model with no extra line (reflection slope frozen; background subtracted):

| Model | Extra parameters | 0840920201 | 0840920301 |
|---|---|---|---|
| Broad relativistic line (`laor`) | 3 | 36.6 | 22.1 |
| One wide Gaussian | 3 | 56.4 | 24.7 |
| **Two narrow lines, 6.7 and 6.97 keV** | 2 | **53.5** | **34.7** |
| `laor` and two narrow lines | 5 | 53.9 | 36.4 |

`tied` in a file name means the reflection had the same slope as the power law; `free` means it stayed frozen at 1.2.
The conclusion is the same either way. The two lines were only tested as a pair. All the numbers are in `results.txt`.
