% Loads the whole project:  isis -g ngc2992.sl   (or run ./start_isis.sh)

private variable HERE = path_dirname(__FILE__);
private variable _f;
() = evalfile(path_concat(HERE, "config.sl"));

foreach _f (["00_globals", "01_nustar_extraction", "02_nustar_colors",
             "03_nustar_models", "04_xmm_lightcurves", "05_xmm_colors",
             "06_xmm_pn_models", "07_rgs_lines", "08_in_progress", "09_utils",
             "10_color_test", "11_line_tests"])
   () = evalfile(path_concat(HERE, "code/" + _f + ".sl"));

% Loads and groups the four NuSTAR spectra, as project_code.isis always did.
% Comment this out for a faster start when working on XMM only.
modeling_setup;
