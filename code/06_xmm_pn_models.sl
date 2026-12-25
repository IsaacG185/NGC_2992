% XMM pn spectral loading, grouping and fits
% Split from project_code.isis. Loaded by ../ngc2992.sl

define XMM_load() { % Loads XMM-Newton pn data for observations 0840920301 and 0840920201
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	A = load_data(NGC_DATA+"/0840920301/pn/src_spectra.fits"); % ADJUST
	A_rmf = load_rmf(NGC_DATA+"/0840920301/pn/src_spectra.rmf");
	A_arf = load_arf(NGC_DATA+"/0840920301/pn/src_spectra.arf");
	assign_rmf(A_rmf,1);
	assign_arf(A_arf,1);
	B = load_data(NGC_DATA+"/0840920201/pn/src_spectra.fits"); % ADJUST
	B_rmf = load_rmf(NGC_DATA+"/0840920201/pn/src_spectra.rmf");
	B_arf = load_arf(NGC_DATA+"/0840920201/pn/src_spectra.arf");
	assign_rmf(B_rmf,2);
	assign_arf(B_arf,2);
}
define extrema_spectra() {
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	A = load_data(NGC_DATA+"/0840920301/pn/extrema_src_spectra.fits"); % ADJUST
	A_rmf = load_rmf(NGC_DATA+"/0840920301/pn/extrema_src_spectra.rmf");
	A_arf = load_arf(NGC_DATA+"/0840920301/pn/extrema_src_spectra.arf");
	assign_rmf(A_rmf,1);
	assign_arf(A_arf,1);
	title("Spectra of two extrema, ObID 0840920301");
	plot_data(1);
}
define XMM_regrouping1() { 
	XMM_load;
	group([1,2];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=5);
	notice_values([1,2],0.4,10.;unit="kev");
	plot_data({1,2};scale={1,1},dcol={4,8});
}
define XMM_regrouping2() { 
	XMM_load;
	group([1,2];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=100);
	xlog; ylog;
	notice_values([1,2],0.4,10.;unit="kev");
	plot_unfold({1,2};scale={1,0.9},dcol={4,8});
}
define NuSTAR_load() { % Loads data into ISIS.
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	
	% A1 - Data index 1; A2 - Data index 2...
	A1 = load_data(NGC_DATA+"/90501623002/event_cl2/nu90501623002_A_sr.pha"); % ADJUST
	B1 = load_data(NGC_DATA+"/60160371002/event_cl2/nu60160371002_A_sr.pha"); % ADJUST
}
define NuSTAR_regrouping2() { 
	NuSTAR_load;
	notice_values([1,2],3,35;unit="kev");
	plot_data({1,2};scale={1,0.9},dcol={4,8});
}
define XMM_regrouping3() { 
	XMM_load;
	group([1,2];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=100);
	notice_values([1,2],5,8;unit="kev");
	plot_data({1,2};scale={1,0.9},dcol={4,8});
}
define XMM_A_tbabs_no_laor() {
	XMM_load;
	
	group([1];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([1],0.4,10.;unit="kev");
	
	% fit_fun("constant(Isis_Active_Dataset)*((tbabs(1)*(powerlaw(1)+pexmon(1)))+tbabs(2))");
	fit_fun("constant(Isis_Active_Dataset)*((tbabs(1))*(tbabs(2))*(powerlaw(1)+pexmon(1)))");
	exclude(all_data); include([1]);
	
	set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.001,3);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1.6,2.0);
	set_par("pexmon(1).rel_refl",-1,1);
	set_par("pexmon(1).Incl",45,1);
	set_par("pexmon(1).norm",1e-5,0,1e-6,1);
	set_par("pexmon(1).Fe_abund",1,1);
	set_par("pexmon(1).redshift",0.0077,1);
	set_par("pexmon(1).foldE",1,1);
	set_par("pexmon(1).PhoIndex",1.2,1);
	set_par("pexmon(1).abund",1,1);
	set_par("tbabs(2).nH",0.4,1);
	
	
	renorm_counts;
	fit_counts;
	title("Model of 0840920301, tbabs_src, tbabs_galaxy, powerlaw, pexmon");
	xlog; ylog;
	plot_unfold({[1]};res=2,power=3);
}
define XMM_A_tbabs_laor() {
	XMM_load;
	
	group([1];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([1],0.4,10.;unit="kev");
	fit_fun("constant(Isis_Active_Dataset)*((tbabs(1))*(tbabs(2))*(powerlaw(1)+pexmon(1))+laor(1))");
	exclude(all_data); include([1]);
	
	set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.001,3);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1.6,2.0);
	set_par("pexmon(1).rel_refl",-1,1);
	set_par("pexmon(1).Incl",45,1);
	set_par("pexmon(1).norm",1e-5,0,1e-6,1);
	set_par("pexmon(1).Fe_abund",1,1);
	set_par("pexmon(1).redshift",0.0077,1);
	set_par("pexmon(1).foldE",1,1);
	set_par("pexmon(1).PhoIndex",1.2,1);
	set_par("pexmon(1).abund",1,1);
	set_par("tbabs(2).nH",0.4,1);
	set_par("laor(1).norm",1e-5,0,1e-6,1);
	set_par("laor(1).lineE",6.4,0,6,7);
	set_par("laor(1).Incl",45,1); % Has smaller bounds than pexmon; cannot be tied.
	set_par("laor(1).Index",0.01,0,1e-3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	
	renorm_counts;
	fit_counts;
	title("Model of 0840920301, tbabs_src, tbabs_galaxy, powerlaw, pexmon, laor");
	xlog; ylog;
	plot_unfold({[1]};res=2,power=3);
}
define XMM_B_tbabs_no_laor() {
	XMM_load;
	
	group([2];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([2],0.4,10.;unit="kev");
	fit_fun("constant(Isis_Active_Dataset)*((tbabs(1))*(tbabs(2))*(powerlaw(1)+pexmon(1)))");
	exclude(all_data); include([2]);
	
	set_par("constant(2).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0.001,3);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1.6,2.0);
	set_par("pexmon(1).rel_refl",-1,1);
	set_par("pexmon(1).Incl",45,1);
	set_par("pexmon(1).norm",1e-5,0,1e-6,1);
	set_par("pexmon(1).Fe_abund",1,1);
	set_par("pexmon(1).redshift",0.0077,1);
	set_par("pexmon(1).foldE",1,1);
	set_par("pexmon(1).PhoIndex",1.2,1);
	set_par("pexmon(1).abund",1,1);
	set_par("tbabs(2).nH",0.4,1);
	
	
	renorm_counts;
	fit_counts;
	title("Model of 0840920201, tbabs_src, tbabs_galaxy, powerlaw, pexmon");
	xlog; ylog;
	plot_unfold({[2]};res=2,power=3);
}
define XMM_B_tbabs_laor() {
	XMM_load;
	
	group([2];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([1],0.4,10.;unit="kev");
	fit_fun("constant(Isis_Active_Dataset)*((tbabs(1))*(tbabs(2))*(powerlaw(1)+pexmon(1))+laor(1))");
	exclude(all_data); include([2]);
	
	set_par("constant(2).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0.001,3);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1.6,2.0);
	set_par("pexmon(1).rel_refl",-1,1);
	set_par("pexmon(1).Incl",45,1);
	set_par("pexmon(1).norm",1e-5,0,1e-6,1);
	set_par("pexmon(1).Fe_abund",1,1);
	set_par("pexmon(1).redshift",0.0077,1);
	set_par("pexmon(1).foldE",1,1);
	set_par("pexmon(1).PhoIndex",1.2,1);
	set_par("pexmon(1).abund",1,1);
	set_par("tbabs(2).nH",0.4,1);
	set_par("laor(1).norm",1e-4,0,1e-6,1);
	set_par("laor(1).lineE",6.4,0,6,7);
	set_par("laor(1).Incl",45,1); % Has smaller bounds than pexmon; cannot be tied.
	set_par("laor(1).Index",0.01,0,1e-3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	
	renorm_counts;
	fit_counts;
	title("Model of 0840920201, tbabs_src, tbabs_galaxy, powerlaw, pexmon, laor");
	xlog; ylog;
	plot_unfold({[2]};res=2,power=3);
}
define XMM_A_test_no_laor() {
	XMM_load;
	
	group([1];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([1],0.4,10.;unit="kev");
	fit_fun("constant(Isis_Active_Dataset)*((tbabs(1))*(tbabs(2))*(TBpcf(2)*powerlaw(1)+pexmon(1)+gaussian(1)+bbody(1)))");
	exclude(all_data); include([1]);
	
	set_par("constant(1).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0,100);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1.6,2.0);
	set_par("pexmon(1).rel_refl",-1,1);
	set_par("pexmon(1).Incl",45,1);
	set_par("pexmon(1).norm",1e-5,0,1e-10,1);
	set_par("pexmon(1).Fe_abund",1,1);
	set_par("pexmon(1).redshift",0.0077,1);
	set_par("pexmon(1).foldE",1000,1);
	set_par("pexmon(1).PhoIndex",1.2,1);
	set_par("pexmon(1).abund",1,1);
	set_par("tbabs(2).nH",0.4,1);
	set_par("TBpcf(2).nH",1.08,0,0,1000);
	set_par("TBpcf(2).pcf",0.5,0,0,1);
	set_par("gaussian(1).norm",1e-2,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",1.74,0,1.5,1.8);
	set_par("gaussian(1).Sigma",1e-3,1);
	set_par("bbody(1).norm",1e-2,0,1e-10,1e-1);
	set_par("bbody(1).kT",0.5,0,1e-4,200);
	
	renorm_counts;
	fit_counts;
	(,) = conf_loop(,1,0.1);
	title("Model of 0840920301, TBpcf, tbabs_src, tbabs_galaxy, powerlaw, pexmon, gaussian, bbody");
	xlog; ylog; pg_color;
	plot_unfold({[1]};res=2,power=3);
}
define XMM_A_test_laor() {
	XMM_load;
	
	group([1];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([1],0.4,10.;unit="kev");
	fit_fun("constant(Isis_Active_Dataset)*((tbabs(1))*(tbabs(2))*(TBpcf(2)*powerlaw(1)+pexmon(1)+gaussian(1)+bbody(1)+laor(1)))");
	exclude(all_data); include([1]);
	
	set_par("constant(1).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0,100);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1.6,2.0);
	set_par("pexmon(1).rel_refl",-1,1);
	set_par("pexmon(1).Incl",45,1);
	set_par("pexmon(1).norm",1e-5,0,1e-10,1);
	set_par("pexmon(1).Fe_abund",1,1);
	set_par("pexmon(1).redshift",0.0077,1);
	set_par("pexmon(1).foldE",1000,1);
	set_par("pexmon(1).PhoIndex",1.2,1);
	set_par("pexmon(1).abund",1,1);
	set_par("tbabs(2).nH",0.4,1);
	set_par("TBpcf(2).nH",1.08,0,0,1000);
	set_par("TBpcf(2).pcf",0.5,0,0,1);
	set_par("gaussian(1).norm",1e-2,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",1.74,0,1.5,1.8);
	set_par("gaussian(1).Sigma",1e-3,1);
	set_par("bbody(1).norm",1e-2,0,1e-12,1e-1);
	set_par("bbody(1).kT",0.5,0,1e-4,200);
	
	set_par("laor(1).norm",1e-5,0,1e-8,1);
	set_par("laor(1).lineE",6.4,0,6,7);
	set_par("laor(1).Incl",45,1); % Has smaller bounds than pexmon; cannot be tied.
	set_par("laor(1).Index",5,0,2,10);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	
	renorm_counts;
	fit_counts;
	(,) = conf_loop(,1,0.1);
	title("Model of 0840920301, TBpcf, tbabs_src, tbabs_galaxy, powerlaw, pexmon, gaussian, bbody, laor");
	xlog; ylog; pg_color;
	plot_unfold({[1]};res=2,power=3,dcol=12);
}
define XMM_B_test_no_laor() {
	XMM_load;
	
	group([2];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([2],0.4,10.;unit="kev");
	fit_fun("constant(Isis_Active_Dataset)*((tbabs(1))*(tbabs(2))*(TBpcf(2)*powerlaw(1)+pexmon(1)+gaussian(1)+bbody(1)))");
	exclude(all_data); include([2]);
	
	set_par("constant(2).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0,100);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1.6,2.0);
	set_par("pexmon(1).rel_refl",-1,1);
	set_par("pexmon(1).Incl",45,1);
	set_par("pexmon(1).norm",1e-5,0,1e-10,1);
	set_par("pexmon(1).Fe_abund",1,1);
	set_par("pexmon(1).redshift",0.0077,1);
	set_par("pexmon(1).foldE",1000,1);
	set_par("pexmon(1).PhoIndex",1.2,1);
	set_par("pexmon(1).abund",1,1);
	set_par("tbabs(2).nH",0.4,1);
	set_par("TBpcf(2).nH",1.08,0,0,1000);
	set_par("TBpcf(2).pcf",0.5,0,0,1);
	set_par("gaussian(1).norm",1e-2,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",1.74,0,1.5,1.8);
	set_par("gaussian(1).Sigma",1e-3,1);
	set_par("bbody(1).norm",1e-2,0,1e-10,1e-1);
	set_par("bbody(1).kT",0.5,0,1e-4,200);
	
	renorm_counts;
	fit_counts;
	(,) = conf_loop(,1,0.1);
	title("Model of 0840920201, TBpcf, tbabs_src, tbabs_galaxy, powerlaw, pexmon, gaussian, bbody");
	xlog; ylog; pg_color;
	plot_unfold({[2]};res=2,power=3,dcol=17);
}
define XMM_B_test_laor() {
	XMM_load;
	
	group([2];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([2],0.4,10.;unit="kev");
	fit_fun("constant(Isis_Active_Dataset)*((tbabs(1))*(tbabs(2))*(TBpcf(2)*powerlaw(1)+pexmon(1)+gaussian(1)+bbody(1)+laor(1)))");
	exclude(all_data); include([2]);
	
	set_par("constant(2).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0,100);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1.6,2.0);
	set_par("pexmon(1).rel_refl",-1,1);
	set_par("pexmon(1).Incl",45,1);
	set_par("pexmon(1).norm",1e-5,0,1e-10,1);
	set_par("pexmon(1).Fe_abund",1,1);
	set_par("pexmon(1).redshift",0.0077,1);
	set_par("pexmon(1).foldE",1000,1);
	set_par("pexmon(1).PhoIndex",1.2,1);
	set_par("pexmon(1).abund",1,1);
	set_par("tbabs(2).nH",0.4,1);
	set_par("TBpcf(2).nH",1.08,0,0,1000);
	set_par("TBpcf(2).pcf",0.5,0,0,1);
	set_par("gaussian(1).norm",1e-2,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",1.74,0,1.5,1.8);
	set_par("gaussian(1).Sigma",1e-3,1);
	set_par("bbody(1).norm",1e-2,0,1e-12,1e-1);
	set_par("bbody(1).kT",0.5,0,1e-4,200);
	
	set_par("laor(1).norm",1e-5,0,1e-8,1);
	set_par("laor(1).lineE",6.4,0,6,7);
	set_par("laor(1).Incl",45,1); % Has smaller bounds than pexmon; cannot be tied.
	set_par("laor(1).Index",5,0,2,10);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	
	renorm_counts;
	fit_counts;
	(,) = conf_loop(,1,0.1);
	title("Model of 0840920201, TBpcf, tbabs_src, tbabs_galaxy, powerlaw, pexmon, gaussian, bbody, laor");
	xlog; ylog; pg_color;
	plot_unfold({[2]};res=2,power=3,dcol=17);
}




%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
define XMM_A_adj1() {
	XMM_load;
	group([1];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([1],0.4,10.;unit="kev");

	fit_fun("constant(Isis_Active_Dataset)*tbabs(2)*(TBpcf(1)*(powerlaw(1)+bbody(1)+pexmon(1)))");
	exclude(all_data); include([1]);
	
	set_par("constant(1).factor",1,1);
	
	% Milky Way obstruction
	set_par("tbabs(2).nH",0.053,1); % From HEASARC website
	
	% Heterogenous interstellar dust obstruction
	set_par("TBpcf(1).nH",1,0,0,100); % This range is a guess
	set_par("TBpcf(1).pcf",0.5,0,0,1); % We don't know the fraction
	
	% General emissions from NGC 2992
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1,3); % Photon Index; photon energies
	
	% Soft X-ray component (present around 0.4 to 0.9 keV); meant to be placeholder for more
	% detailed model.
	set_par("bbody(1).norm",1e-1,0,0,1);
	set_par("bbody(1).kT",0.5,0,0.4,0.9);
	
	% Iron Ka, Kb, Compton shoulder for Ka, and Nickel Ka lines
	set_par("pexmon(1).norm",1e-1,0,0,1);
	set_par("pexmon(1).rel_refl",-1,1); % Frozen to include reflecting portion of emissions
	set_par("pexmon(1).Incl",45,1); % 5 Actual inclination unknown; frozen at 45 for now
	set_par("pexmon(1).Fe_abund",1,1); % Iron abundance
	set_par("pexmon(1).redshift",0.0077,1); % Known redshift of NGC 2992
	set_par("pexmon(1).foldE",1000,1); % Told to freeze this here
	set_par("pexmon(1).abund",1,1); % Metal abundance
	set_par("pexmon(1).PhoIndex",1.5,0,1.1,2.5);
	
	renorm_counts;
	fit_counts;
	(,) = conf_loop(,1,0.1);
	title("Model 0840920301");
	xlog; ylog;
	plot_unfold({[1]};res=2,power=3);
}
define XMM_B_adj1() {
	XMM_load;
	group([2];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([2],0.4,10.;unit="kev");

	fit_fun("constant(Isis_Active_Dataset)*tbabs(2)*(TBpcf(1)*(powerlaw(1)+bbody(1)+pexmon(1)))");
	exclude(all_data); include([2]);
	
	set_par("constant(2).factor",1,1);
	
	% Milky Way obstruction
	set_par("tbabs(2).nH",0.053,1); % From HEASARC website
	
	% Heterogenous interstellar dust obstruction
	set_par("TBpcf(1).nH",1,0,0,100); % This range is a guess
	set_par("TBpcf(1).pcf",0.5,0,0,1); % We don't know the fraction
	
	% General emissions from NGC 2992
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1,3); % Photon Index; photon energies
	
	% Soft X-ray component (present around 0.4 to 0.9 keV); meant to be placeholder for more
	% detailed model.
	set_par("bbody(1).norm",1e-1,0,0,1);
	set_par("bbody(1).kT",0.5,0,0.4,0.9);
	
	% Iron Ka, Kb, Compton shoulder for Ka, and Nickel Ka lines
	set_par("pexmon(1).norm",1e-1,0,0,1);
	set_par("pexmon(1).rel_refl",-1,1); % Frozen to include reflecting portion of emissions
	set_par("pexmon(1).Incl",45,1); % 5 Actual inclination unknown; frozen at 45 for now
	set_par("pexmon(1).Fe_abund",1,1); % Iron abundance
	set_par("pexmon(1).redshift",0.0077,1); % Known redshift of NGC 2992
	set_par("pexmon(1).foldE",1000,1); % Told to freeze this here
	set_par("pexmon(1).abund",1,1); % Metal abundance
	set_par("pexmon(1).PhoIndex",1.5,0,1.1,2.5);
	
	renorm_counts;
	fit_counts;
	(,) = conf_loop(,1,0.1);
	title("Model 0840920201");
	xlog; ylog;
	plot_unfold({[2]};res=2,power=3);
}
define XMM_A_adj2() {
	XMM_load;
	group([1];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([1],0.4,10.;unit="kev");

	fit_fun("constant(Isis_Active_Dataset)*tbabs(2)*((powerlaw(1)+bbody(1)+pexmon(1)))");
	exclude(all_data); include([1]);
	
	set_par("constant(1).factor",1,1);
	
	% Milky Way obstruction
	set_par("tbabs(2).nH",0.053,1); % From HEASARC website
	
	% General emissions from NGC 2992
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1,3); % Photon Index; photon energies
	
	% Soft X-ray component (present around 0.4 to 0.9 keV); meant to be placeholder for more
	% detailed model.
	set_par("bbody(1).norm",1e-1,0,0,1);
	set_par("bbody(1).kT",0.5,0,0.4,0.9);
	
	% Iron Ka, Kb, Compton shoulder for Ka, and Nickel Ka lines
	set_par("pexmon(1).norm",1e-1,0,0,1);
	set_par("pexmon(1).rel_refl",-1,1); % Frozen to include reflecting portion of emissions
	set_par("pexmon(1).Incl",45,1); % 5 Actual inclination unknown; frozen at 45 for now
	set_par("pexmon(1).Fe_abund",1,1); % Iron abundance
	set_par("pexmon(1).redshift",0.0077,1); % Known redshift of NGC 2992
	set_par("pexmon(1).foldE",1000,1); % Told to freeze this here
	set_par("pexmon(1).abund",1,1); % Metal abundance
	set_par("pexmon(1).PhoIndex",1.5,0,1.1,2.5);
	
	renorm_counts;
	fit_counts;
	(,) = conf_loop(,1,0.1);
	title("Model 0840920301");
	xlog; ylog;
	plot_unfold({[1]};res=2,power=3);
}
define XMM_B_adj2() {
	XMM_load;
	group([2];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([2],0.4,10.;unit="kev");

	fit_fun("constant(Isis_Active_Dataset)*tbabs(2)*((powerlaw(1)+bbody(1)+pexmon(1)))");
	exclude(all_data); include([2]);
	
	set_par("constant(2).factor",1,1);
	
	% Milky Way obstruction
	set_par("tbabs(2).nH",0.053,1); % From HEASARC website
	
	
	% General emissions from NGC 2992
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1,3); % Photon Index; photon energies
	
	% Soft X-ray component (present around 0.4 to 0.9 keV); meant to be placeholder for more
	% detailed model.
	set_par("bbody(1).norm",1e-1,0,0,1);
	set_par("bbody(1).kT",0.5,0,0.4,0.9);
	
	% Iron Ka, Kb, Compton shoulder for Ka, and Nickel Ka lines
	set_par("pexmon(1).norm",1e-1,0,0,1);
	set_par("pexmon(1).rel_refl",-1,1); % Frozen to include reflecting portion of emissions
	set_par("pexmon(1).Incl",45,1); % 5 Actual inclination unknown; frozen at 45 for now
	set_par("pexmon(1).Fe_abund",1,1); % Iron abundance
	set_par("pexmon(1).redshift",0.0077,1); % Known redshift of NGC 2992
	set_par("pexmon(1).foldE",1000,1); % Told to freeze this here
	set_par("pexmon(1).abund",1,1); % Metal abundance
	set_par("pexmon(1).PhoIndex",1.5,0,1.1,2.5);
	
	renorm_counts;
	fit_counts;
	(,) = conf_loop(,1,0.1);
	title("Model 0840920201");
	xlog; ylog;
	plot_unfold({[2]};res=2,power=3);
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
define XMM_A_adj3() {
	XMM_load;
	group([1];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([1],0.4,10.;unit="kev");

	fit_fun("constant(Isis_Active_Dataset)*tbabs(2)*(TBpcf(1)*(powerlaw(1)+bbody(1)+pexmon(1)))");
	exclude(all_data); include([1]);
	
	set_par("constant(1).factor",1,1);
	
	% Milky Way obstruction
	set_par("tbabs(2).nH",0.053,1); % From HEASARC website
	
	% Heterogenous interstellar dust obstruction
	set_par("TBpcf(1).nH",1,0,0,100); % This range is a guess
	set_par("TBpcf(1).pcf",0.5,0,0,1); % We don't know the fraction
	
	% General emissions from NGC 2992
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1,3); % Photon Index; photon energies
	
	% Soft X-ray component (present around 0.4 to 0.9 keV); meant to be placeholder for more
	% detailed model.
	set_par("bbody(1).norm",1e-1,0,0,1);
	set_par("bbody(1).kT",0.8,1);
	
	% Iron Ka, Kb, Compton shoulder for Ka, and Nickel Ka lines
	set_par("pexmon(1).norm",1e-1,0,0,1);
	set_par("pexmon(1).rel_refl",-1,1); % Frozen to include reflecting portion of emissions
	set_par("pexmon(1).Incl",45,1); % 5 Actual inclination unknown; frozen at 45 for now
	set_par("pexmon(1).Fe_abund",1,1); % Iron abundance
	set_par("pexmon(1).redshift",0.0077,1); % Known redshift of NGC 2992
	set_par("pexmon(1).foldE",1000,1); % Told to freeze this here
	set_par("pexmon(1).abund",1,1); % Metal abundance
	
	variable run=0.85;
	variable y;
	for (y=0; y < 18; y++) {
	set_par("TBpcf(2).pcf",run,1);
	renorm_counts;
	fit_counts;
	(,) = conf_loop(,1,0.1;save, prefix=sprintf("%.2f",run) + ".par", nice=19);
	save_par(sprintf("%.2f",run) + "_lastmodel.save");
	run = run - 0.05;
	}
}
define XMM_B_adj3() {
	XMM_load;
	group([2];min_chan=[2:16],bounds=[0.2,0.45,0.8,1.25,1.8,2.45,
   	3.2,4.05,5.0,6.05,7.2,8.45,9.8,11.25,12.8],unit="kev",min_sn=50);
	notice_values([2],0.4,10.;unit="kev");

	fit_fun("constant(Isis_Active_Dataset)*tbabs(2)*(TBpcf(1)*(powerlaw(1)+bbody(1)+pexmon(1)))");
	exclude(all_data); include([2]);
	
	set_par("constant(2).factor",1,1);
	
	% Milky Way obstruction
	set_par("tbabs(2).nH",0.053,1); % From HEASARC website
	
	% Heterogenous interstellar dust obstruction
	set_par("TBpcf(1).nH",1,0,0,100); % This range is a guess
	set_par("TBpcf(1).pcf",0.5,0,0,1); % We don't know the fraction
	
	% General emissions from NGC 2992
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.8,0,1,3); % Photon Index; photon energies
	
	% Soft X-ray component (present around 0.4 to 0.9 keV); meant to be placeholder for more
	% detailed model.
	set_par("bbody(1).norm",1e-1,0,0,1);
	set_par("bbody(1).kT",0.8,1);
	
	% Iron Ka, Kb, Compton shoulder for Ka, and Nickel Ka lines
	set_par("pexmon(1).norm",1e-1,0,0,1);
	set_par("pexmon(1).rel_refl",-1,1); % Frozen to include reflecting portion of emissions
	set_par("pexmon(1).Incl",45,1); % 5 Actual inclination unknown; frozen at 45 for now
	set_par("pexmon(1).Fe_abund",1,1); % Iron abundance
	set_par("pexmon(1).redshift",0.0077,1); % Known redshift of NGC 2992
	set_par("pexmon(1).foldE",1000,1); % Told to freeze this here
	set_par("pexmon(1).abund",1,1); % Metal abundance
	
	variable run=0.85;
	variable y;
	for (y=0; y < 18; y++) {
	set_par("TBpcf(2).pcf",run,1);
	renorm_counts;
	fit_counts;
	(,) = conf_loop(,1,0.1;save, prefix=sprintf("%.2f",run) + ".par", nice=19);
	save_par(sprintf("%.2f",run) + "_lastmodel.save");
	run = run - 0.05;
	}
}
