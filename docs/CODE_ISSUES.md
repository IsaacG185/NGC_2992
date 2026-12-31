# Known problems in the code

Found by reading the code on 24 December 2026, then checked on the real data on 30 December.

**What has changed since:**

| # | Status |
|---|---|
| 1 | **Fixed.** With correct errors, the NuSTAR colours show no significant change (`code/10_color_test.sl`). Saved plots in `figures/nustar/` were made before the fix |
| 2 | **Confirmed, but small.** Background is only 0.3 to 1.2% of the pn counts. `11_line_tests.sl` subtracts it; the older fits in `06` still do not |
| 4 | **Probably minor.** The average background is too low for flares to matter much |
| 5 | **Mostly answered.** Two narrow ionized lines fit better than laor in both observations. A broad line on top of them is unresolved in 0840920301. See `results/README.md` |
| 6 | **Partly explained.** Single fits get stuck, so different starting points give different answers. This also affects the covering fraction |
| 10 | **Harmless for these data.** The time bins of the two detectors line up exactly |
| 11 | **Fixed** |

Everything else below is still open. The text describes each problem as it was first found.

## Could change results: take these to Dr. Nowak

**1. Colour error bars are about 6 to 7 times too small, so the colour changes may be mostly noise.**
`s_c` (file 02) and `XMM_s_c` (05) use `^1/2` for a square root, 18 times. S-Lang reads that as "divide by 2".
Separately, `s_c` averages two detectors without halving the combined error, which makes the rate errors
in figure 32 twice too large.

I measured the saved plot `Colors_of_xy_and_xz_from_two_observations.ps`:

| ObsID | Typical error drawn | Estimated correct error | Scatter of the points |
|---|---|---|---|
| 90501623002 | 0.004 | 0.027 | 0.032 to 0.034 |
| 60160371002 | 0.006 | 0.045 | 0.051 to 0.053 |

The corrected errors are estimates that use average count rates. They are nearly as large as the scatter, so
the colour variability in the abstract needs rechecking. Affects figures 17-31 and 33-41.
*Fix:* `sqrt(...)`, and `xcon.err = sqrt(xa.err^2+xb.err^2)/2` for each band.

**2. The XMM pn fits may not subtract background.** `bkg_spectra.fits` is made, but no code loads it.
ISIS only finds it alone if the `BACKFILE` keyword in `src_spectra.fits` names it.
*Check:* `XMM_load; list_data;`. *Fix:* `() = define_back(1, NGC_DATA+"/0840920301/pn/bkg_spectra.fits");`
and the same for dataset 2.

**3. XMM colours use the whole detector.** The write-up's `evselect` commands for `A_400_1746.lc` and the other
band light curves select energy only, with no source circle and no background subtraction.
Affects figures 33-41 and the extrema spectra.

**4. No flare filtering is recorded for XMM.** The usual step is to cut times of high 10-12 keV background.
Nothing in the notes shows it was done or judged unnecessary.

**5. The laor line was dropped, but the recorded numbers favour it.** Adding laor lowered chi-squared by 19.9
(301: 311.7 to 291.8) and 29.8 (201: 359.9 to 330.0) for three more free parameters. A simple chi-squared
test gives chance probabilities near 2e-4 and 1e-6. That test is not reliable for adding a line, so
simulations are needed, but "not worth it statistically" does not follow. This bears on the abstract's claim about
the Marinucci lines.

**6. The recorded chi-squared values cannot be reproduced from this code.** In the notes, `adj1` is a model with laor.
In every version in Git, `adj1` has no laor. The fits behind the notes were not committed.
*Check:* look on tiberius for `.par` and `.save` files.

**7. The extrema time intervals are built wrongly.** `save_extrema_finding` (05) pairs up neighbouring bin
centres as start and stop. That includes unselected time between them and drops selected time.
*Fix:* one interval per selected bin, from centre minus 50 s to centre plus 50 s.

**8. The extrema cut may use the wrong colour.** The comment and plot titles say `cxz`; the code cuts on `cxy`.

## Bugs: clear fixes

| # | Where | Problem |
|---|---|---|
| 9 | `NuSTAR_load_temp` (02) | The figures expect 90501623002 A and B as datasets 1 and 2, then 60160371002 A and B as 3 and 4. It loads 90501623002 A, 90501623002 A, 60160371002 B, 90501623002 B. Only figures 3, 11, 12 and 13 show what their titles say. Figures 1, 2, 4-10, 14-16, examples 1-3 and `counts_bin_splitting` are wrong. `modeling_setup` loads the right files, so the NuSTAR fits are not affected |
| 10 | `s_c` (02) | `usr_bin=xa` should be `user_bin`, with fields `lo` and `hi`. It is ignored, so the two detectors are not forced onto the same time bins |
| 11 | `s_c` (02) | The `b_czy` block overwrites `b_cxy.err` |
| 12 | `XMM_A_adj3`, `XMM_B_adj3` (06) | The scan sets `TBpcf(2).pcf`, but the model contains `TBpcf(1)`, so the covering fraction is never stepped |
| 13 | `obA_powerlaw_tbabs_gaussian_highecut_laor` (03) | No `fit_fun`, so it uses whatever model was set before |
| 14 | `XMM_fluorescence_A/B/C`, `RGS1_brokenCCD`, `RGS2_brokenCCD`, `OVIII` (07) | Call `load_rebinned_RGS_XMM` without its required argument, so they stop with an error. They also run `conf_loop` before choosing the energy range and fitting |
| 15 | `XMM_B_tbabs_laor` (06) | Sets the energy range on dataset 1 but fits dataset 2 |
| 16 | `XMM_A_tbabs_...`, `XMM_B_tbabs_...` (06) | `pexmon` `foldE` is frozen at 1 keV, which nearly removes the reflection. Later models use 1000 |
| 17 | `cleaning_and_extraction_script_I` (01) | Missing `/` in `dir_base+dirs[i]`, so the folder is not found |
| 18 | `cleaning_and_extraction_script_II` (01) | `Rmg_OGIP_Compliance` should be `Rmf_OGIP_Compliance` |
| 19 | `Fe_XVIII` (08) | Dataset 1 is set twice and 4 never; the model is never fitted |

## Smaller things to check

- **Source position for 301.** `XMM_src_a_lc` centres on (25965, 25948); the write-up uses (26621, 27899), about
  103 arcsec away. The background circle moves by a similar amount, so it may be a different coordinate
  frame. Check in ds9.
- **Line label.** The 0.514 keV line is labelled Ni Ka, but Ni Ka is near 7.5 keV.
- **Titles.** `90501523002` should be `90501623002` (8 places); `0830920...` should be `0840920...` (2 places).
- **Chandra.** The to-do list says id 4304; the saved plot says TGCat 4280. Confirm the ObsID.
