% Which iron lines do the XMM pn spectra need?
% Compares no extra line, two narrow lines (6.7 and 6.97 keV), one wide line, laor, and laor + narrow.
% Background is subtracted. Every model is tried from 24 starting points, because single fits get stuck.
%
%   line_options(id, tied, "folder");
%     id    1 = 0840920301, 2 = 0840920201
%     tied  1 = reflection has the same slope as the power law, 0 = its slope stays frozen at 1.2
%     The folder must exist. Results are added to results.txt inside it. Takes an hour or more.

define bl_log(d, s) { variable f = fopen(d+"/results.txt","a"); () = fputs(s+"\n",f); () = fclose(f); }
define bl_restore(pars) { variable p; foreach p (pars) set_par(p.name, p.value); }
define bl_fit(methods) {
  variable m, info = NULL;
  foreach m (methods) { set_fit_method(m); () = fit_counts(&info); }
  return info;
}
define la_restore(pars) {
  variable p;
  foreach p (pars) if (p.name != "pexmon(1).PhoIndex") set_par(p.name, p.value);
}
define la_lines(kind, e) {
  if (is_substr(kind,"narrow")) {
    set_par("gaussian(2).norm",5e-6,0,0,1); set_par("gaussian(2).LineE",6.65,1); set_par("gaussian(2).Sigma",1e-3,1);
    set_par("gaussian(3).norm",5e-6,0,0,1); set_par("gaussian(3).LineE",6.92,1); set_par("gaussian(3).Sigma",1e-3,1);
  }
  if (is_substr(kind,"wide")) {
    set_par("gaussian(4).norm",3e-5,0,0,1); set_par("gaussian(4).LineE",e,0,6,7); set_par("gaussian(4).Sigma",0.3,0,0.01,2);
  }
  if (is_substr(kind,"laor")) {
    set_par("laor(1).norm",3e-5,0,0,1); set_par("laor(1).lineE",e,0,6,7); set_par("laor(1).Incl",45,1);
    set_par("laor(1).Index",3,0,2,10); set_par("laor(1).Rin_G",1.235,1); set_par("laor(1).Rout_G",400,1);
  }
}
define line_options(id, tied, dir) {
  variable obs = ["0840920301","0840920201"][id-1], tag = obs + [" free"," tied"][tied];
  variable kind, e, c, k, info, best, pars, start, chi0 = 0, extra;
  variable kinds = qualifier("kinds", ["none","narrow","wide","laor","laor+narrow"]);
  () = xspec_abund("wilm");
  XMM_load;
  () = define_back(id, NGC_DATA+"/"+obs+"/pn/bkg_spectra.fits");
  group([id];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
  notice_values([id],0.4,10.;unit="kev");
  exclude(all_data); include([id]);
  load_par(qualifier("start", NGC_REPO+"/results/xmm_iron_lines/first_search/"+obs+"_free_none.par"));
  if (tied) tie("powerlaw(1).PhoIndex","pexmon(1).PhoIndex");
  variable base = "constant(Isis_Active_Dataset)*((tbabs(1))*(tbabs(2))*(TBpcf(2)*powerlaw(1)+pexmon(1)+gaussian(1)+bbody(1)";
  fit_fun(base+"))"); start = get_params();
  foreach kind (kinds) {
    extra = "";
    if (is_substr(kind,"narrow")) extra += "+gaussian(2)+gaussian(3)";
    if (is_substr(kind,"wide")) extra += "+gaussian(4)";
    if (is_substr(kind,"laor")) extra += "+laor(1)";
    fit_fun(base+extra+"))");
    best = NULL;
    foreach e ([6.4, 6.7]) foreach c ([0.35, 0.6, 0.9]) foreach k ([0.06, 0.2, 0.5, 1.2]) {
      la_restore(start); la_lines(kind, e);
      set_par("TBpcf(2).pcf",c); set_par("bbody(1).kT",k);
      info = bl_fit(["lmdif","lmdif"]);
      if (info != NULL && (best == NULL || info.statistic < best.statistic)) { best = info; pars = get_params(); }
    }
    la_restore(pars); info = bl_fit(["subplex","lmdif"]);
    if (info.statistic <= best.statistic) { best = info; pars = get_params(); }
    la_restore(pars); save_par(dir+"/"+strreplace(tag," ","_")+"_"+kind+".par");
    if (kind == "none") chi0 = best.statistic;
    extra = "";
    if (is_substr(kind,"wide")) extra = sprintf(" E=%.2f width=%.2f", get_par("gaussian(4).LineE"), get_par("gaussian(4).Sigma"));
    if (is_substr(kind,"laor")) extra = sprintf(" E=%.2f Index=%.2f norm=%.1e",
    get_par("laor(1).lineE"), get_par("laor(1).Index"), get_par("laor(1).norm"));
    if (is_substr(kind,"narrow")) extra += sprintf(" n6.7=%.1e n6.97=%.1e", get_par("gaussian(2).norm"), get_par("gaussian(3).norm"));
    bl_log(dir, sprintf("%s %-11s chi2=%.1f bins=%d free=%d better by %.1f  pcf=%.2f kT=%.2f slope=%.2f%s", tag, kind,
    best.statistic, best.num_bins, best.num_variable_params, chi0-best.statistic,
    get_par("TBpcf(2).pcf"), get_par("bbody(1).kT"), get_par("powerlaw(1).PhoIndex"), extra));
  }
  bl_log(dir, tag+" DONE");
}
