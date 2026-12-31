# ISIS and Dr. Nowak's libraries

## What each piece is

| Piece | What it does | Where it is |
|---|---|---|
| **ISIS** | The program: loads spectra, fits models, plots. Similar in role to XSPEC | Already on tiberius |
| **S-Lang** | The language you type inside ISIS. `%` starts a comment | Comes with ISIS |
| **XSPEC models** | `tbabs`, `powerlaw`, `pexmon`, `laor` and so on, borrowed by ISIS | Loaded by Dr. Nowak's setup script |
| **isisscripts** | About 1,000 extra ISIS functions from Remeis Observatory and MIT | `/man1/PACKAGES/isisscripts` |
| **src/Mike** | Dr. Nowak's own part of isisscripts, and the only part your code uses directly | `/man1/PACKAGES/isisscripts/src/Mike` |
| **HEASoft, SAS, ds9** | Run before ISIS, to turn raw data into spectra and light curves | tiberius |

You do not need to install anything to work on tiberius. `start_isis.sh` sets up all of it.
You also never load the files in `src/` one by one: `require("isisscripts")` loads a single combined
file, `share/isisscripts.sl`.

## The library functions you already use

Out of all of isisscripts, your code directly calls these eight:

| Function | What it does | File in `src/Mike` |
|---|---|---|
| `plot_counts` | Spectrum in counts per bin | `isis_fancy_plots.sl` |
| `plot_data` | Spectrum in counts per second per keV | `isis_fancy_plots.sl` |
| `plot_unfold` | Spectrum corrected for the detector, with model and residuals | `isis_fancy_plots.sl` |
| `plotxy` | Any x against y, with error bars | `isis_fancy_plots.sl` |
| `pg_color` | Sets up the extra plot colours | `isis_fancy_plots.sl` |
| `sitar_rebin_rate` | Rebins a light curve | `sitar.sl` |
| `usr_grid` | Evaluates the model beyond the data range | `isisrc_conf.sl` |
| `wherefirst` | First index where a condition is true | `isis_emcee_hammer.sl` (fallback) |

## What else is in src/Mike

| File | Use it for |
|---|---|
| `isis_fancy_plots.sl` | Plotting. Also `plot_comps` (each model component), `open_print` / `close_print` (save to file), `keynote_size`, `nice_width` |
| `sitar.sl` | Timing: `sitar_avg_psd` (power spectra), `sitar_lags`, `sitar_epfold_rate` (period search), `sitar_global_optimum` (Bayesian Blocks) |
| `isis_emcee_hammer.sl` | `emcee` (MCMC error estimates), `chain_plot`, `chain_hist` |
| `isisrc_flux.sl` | `eqw` (line equivalent width), `data_flux`, `model_flux` |
| `isisrc_conf.sl` | Fit methods and statistics, `conf_map` (2-D confidence contours), `corback` |
| `isisrc_data.sl` | `list_all`, `clear_all`, radio and optical data loading |
| `isisrc_fitfun.sl` | Extra models: pile-up correction and power-spectrum shapes |
| `isisrc_line_models.sl` | Tools for fitting many lines |
| `isisrc_group.sl` | Converts grouping between ISIS and XSPEC. Marked by its author as superseded |
| `append_chain.sl` | Joins MCMC chains |
| `msg.sl`, `Mike.sl` | Small helpers |

`eqw` and `emcee` look the most useful next, for iron line strengths and for parameter errors.

## Getting help inside ISIS

    help sitar_rebin_rate      % documentation
    plot_unfold();             % many of Dr. Nowak's functions print usage if called empty
    apropos("sitar");          % search function names

## A fit from start to finish

    XMM_load;                                       % your function: loads A as 1, B as 2
    list_data;                                      % what is loaded?
    group([1]; min_sn=50, unit="kev", bounds=[0.4], min_chan=[2]);
    notice_values([1], 0.4, 10.; unit="kev");       % choose the energy range
    exclude(all_data); include([1]);                % fit only dataset 1
    fit_fun("tbabs(1)*powerlaw(1)");
    set_par("tbabs(1).nH", 0.053, 1);               % value, 1 = frozen
    set_par("powerlaw(1).PhoIndex", 1.8, 0, 1, 3);  % value, 0 = free, min, max
    renorm_counts;                                  % scale first
    fit_counts;                                     % then fit
    list_par;
    (lo, hi) = conf_loop(, 1, 0.1);                 % 90% limits on free parameters
    save_par("results/my_fit.par");                 % reload with load_par

Declare `lo` and `hi` first with `variable lo, hi;`.

## Three things that trip people up

1. **`^` binds tighter than `/`.** `x^1/2` means `(x^1)/2`. Use `sqrt(x)`.
2. **Options after `;` are not checked.** A misspelled option is ignored without a warning.
3. **`{1,2}` and `[1,2]` differ in plots.** `{1,2}` draws two datasets; `{[1,2]}` adds them into one.

## Further reading

- Dr. Nowak's introduction for XSPEC users: http://space.mit.edu/home/mnowak/isis_vs_xspec/
- ISIS documentation and manual: https://space.mit.edu/cxc/isis/docs.html
- XMM-Newton handbook: https://xmm-tools.cosmos.esa.int/external/xmm_user_support/documentation/uhb/
- To install ISIS on your own computer: https://space.mit.edu/cxc/isis/install.html. It needs HEASoft first.
