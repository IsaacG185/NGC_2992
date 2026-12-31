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

Chi-squared for each model, lower is better. Background subtracted, `wilm` abundances, and the reflection has the same
slope as the power law. These are the `wider_search/` fits, each the best of 24 starting points.

| Model | Free parameters | 0840920201 (208 bins) | 0840920301 (203 bins) |
|---|---|---|---|
| No extra line | 10 | 323.4 | 278.4 |
| Broad relativistic line (`laor`) | 13 | 323.3 | 265.7 |
| **Two narrow lines, 6.7 and 6.97 keV** | 12 | **290.7** | **255.4** |
| `laor` and two narrow lines | 15 | 286.6 | 235.0 |

- **The narrow lines help in both**, by 32.7 and 23.0 for two extra parameters. They were only tested as a pair.
- **`laor` on its own** does nothing in 0840920201 and helps less than the narrow lines in 0840920301.
- **In 0840920301, adding `laor` to the narrow lines** still gains 20.4 for three parameters. Its energy goes to a limit
  (6.00 or 7.00 keV) with nearly the same fit, so it may be making up for a flaw in the continuum. Unresolved.

### The two searches

| Folder | Starting points | Covering fraction found | Soft excess temperature |
|---|---|---|---|
| `first_search/` | 12 | 85 to 89% in most fits | about 1.2 keV |
| `wider_search/` | 24, including low covering and a cool soft excess | 24 to 36% | 0.06 keV |

The wider search found better fits for every model it tried. This is why the covering fraction is not settled. The wider search has not
been run with the reflection slope frozen (`free`).

In `wider_search/results.txt`, ignore the "better by" column: each model was run separately, so there was nothing to compare with.
An earlier version of these results used `angr` abundances by mistake. It is in the Git tag `before-cleanup`.
