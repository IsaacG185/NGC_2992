% Is a broad iron line (laor) needed in the XMM pn spectra?
% Same model as XMM_A/B_test_laor. broad_line(1 or 2, 1 or 0) = (observation, subtract background?)
define bl_log(d, s) { variable f = fopen(d+"/results.txt","a"); () = fputs(s+"\n",f); () = fclose(f); }
define bl_restore(pars) { variable p; foreach p (pars) set_par(p.name, p.value); }
define bl_fit(methods) {
variable m, info = NULL;
foreach m (methods) { set_fit_method(m); () = fit_counts(&info); }
return info;
}
define broad_line(id, bkg, dir) {
variable obs = ["0840920301","0840920201"][id-1], tag = obs + ["_nobkg","_bkg"][bkg];
variable c, e, x, info, best0 = NULL, best1 = NULL, pars0, pars1, t = _time;
XMM_load;
if (bkg) () = define_back(id, NGC_DATA+"/"+obs+"/pn/bkg_spectra.fits");
group([id];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
notice_values([id],0.4,10.;unit="kev");
variable base = "constant(Isis_Active_Dataset)*((tbabs(1))*(tbabs(2))*(TBpcf(2)*powerlaw(1)+pexmon(1)+gaussian(1)+bbody(1)";
fit_fun(base+"))");
exclude(all_data); include([id]);
set_par("constant("+string(id)+").factor",1,1);
set_par("tbabs(1).nH",0.0521,0,0,100);
set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
set_par("powerlaw(1).PhoIndex",1.8,0,1.6,2.0);
set_par("pexmon(1).rel_refl",-1,1); set_par("pexmon(1).Incl",45,1);
set_par("pexmon(1).norm",1e-5,0,1e-10,1);
set_par("pexmon(1).Fe_abund",1,1); set_par("pexmon(1).redshift",0.0077,1);
set_par("pexmon(1).foldE",1000,1); set_par("pexmon(1).PhoIndex",1.2,1); set_par("pexmon(1).abund",1,1);
set_par("tbabs(2).nH",0.4,1);
set_par("TBpcf(2).nH",1.08,0,0,1000); set_par("TBpcf(2).pcf",0.5,0,0,1);
set_par("gaussian(1).norm",1e-2,0,1e-5,1e-1); set_par("gaussian(1).LineE",1.74,0,1.5,1.8); set_par("gaussian(1).Sigma",1e-3,1);
set_par("bbody(1).norm",1e-2,0,1e-12,1e-1); set_par("bbody(1).kT",0.5,0,1e-4,200);
variable start = get_params();
foreach c ([0.5, 0.85]) foreach x ([0.5, 0.15]) {
bl_restore(start); set_par("TBpcf(2).pcf",c); set_par("bbody(1).kT",x); set_par("bbody(1).norm",1e-4);
set_par("powerlaw(1).norm",2e-2); set_par("pexmon(1).norm",5e-3); set_par("gaussian(1).norm",2e-5);
info = bl_fit(["lmdif","lmdif"]);
if (info != NULL && (best0 == NULL || info.statistic < best0.statistic)) { best0 = info; pars0 = get_params(); }
}
bl_restore(pars0); info = bl_fit(["subplex","lmdif"]);
if (info.statistic <= best0.statistic) { best0 = info; pars0 = get_params(); }
bl_restore(pars0); save_par(dir+"/"+tag+"_no_laor.par");
bl_log(dir, sprintf("%-17s WITHOUT line: chi2=%.2f bins=%d free=%d  pcf=%.3f nH=%.2f kT=%.3f index=%.3f (%d s)",
tag, best0.statistic, best0.num_bins, best0.num_variable_params,
get_par("TBpcf(2).pcf"), get_par("TBpcf(2).nH"), get_par("bbody(1).kT"),
get_par("powerlaw(1).PhoIndex"), _time-t));
fit_fun(base+"+laor(1)))");
foreach e ([6.4, 6.8]) foreach x ([3.0, 5.0]) {
bl_restore(pars0);
set_par("laor(1).norm",1e-5,0,0,1); set_par("laor(1).lineE",e,0,6,7); set_par("laor(1).Incl",45,1);
set_par("laor(1).Index",x,0,2,10); set_par("laor(1).Rin_G",1.235,1); set_par("laor(1).Rout_G",400,1);
info = bl_fit(["lmdif","lmdif"]);
if (info != NULL && (best1 == NULL || info.statistic < best1.statistic)) { best1 = info; pars1 = get_params(); }
}
bl_restore(pars1); info = bl_fit(["subplex","lmdif"]);
if (info.statistic <= best1.statistic) { best1 = info; pars1 = get_params(); }
bl_restore(pars1); save_par(dir+"/"+tag+"_laor.par");
bl_log(dir, sprintf("%-17s WITH line:    chi2=%.2f free=%d  IMPROVEMENT=%.2f  pcf=%.3f lineE=%.2f Index=%.2f norm=%.2e (%d s)",
tag, best1.statistic, best1.num_variable_params, best0.statistic-best1.statistic,
get_par("TBpcf(2).pcf"), get_par("laor(1).lineE"), get_par("laor(1).Index"), get_par("laor(1).norm"), _time-t));
bl_log(dir, tag+" DONE");
}
