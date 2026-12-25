% XMM RGS spectra and emission-line fits
% Split from project_code.isis. Loaded by ../ngc2992.sl

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% RGS Data Plotting (all first-order due to resolution constraints)
variable xrangeadj = {1.5,2};
define RGS_r1_301() {
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	A = load_data(NGC_DATA+"/0840920301/RGS/P0840920301R1S007SRSPEC1001.FIT"); % ADJUST
	A_rmf = load_rmf(NGC_DATA+"/0840920301/RGS/r1_o1_rmf.fits");
	assign_rmf(1,1);
		group([1];min_chan=[1:2695],bounds=[0.55,0.75,0.95,1.05,1.25,1.45,1.65,1.85,2.05,2.25,2.5],unit="kev",min_counts=20);
	notice_values([1],0.55,2.5;unit="kev");
	rebin_data(1,50);
	connect_points(0);
	xlog; ylog;
	title("RGS1 (R1), 0840920301, first order");
	plot_unfold({[1]}; decol=8, xrange=xrangeadj, dsym=0, power=3);
}
define RGS_r2_301() {
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	A = load_data(NGC_DATA+"/0840920301/RGS/P0840920301R2S009SRSPEC1001.FIT"); % ADJUST
	A_rmf = load_rmf(NGC_DATA+"/0840920301/RGS/r2_o1_rmf.fits");
	assign_rmf(1,1);
		group([1];min_chan=[1:2695],bounds=[0.55,0.75,0.95,1.05,1.25,1.45,1.65,1.85,2.05,2.25,2.5],unit="kev",min_counts=20);
	notice_values([1],0.55,2.5;unit="kev");
	rebin_data(1,50);
	connect_points(0);
	xlog; ylog;
	title("RGS1 (R2), 0840920301, first order");
	plot_unfold({[1]}; decol=8, xrange=xrangeadj, dsym=0, power=3, oplt=1);
}
define RGS_r1_201() {
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	A = load_data(NGC_DATA+"/0840920201/RGS/P0840920201R1S007SRSPEC1001.FIT"); % ADJUST
	A_rmf = load_rmf(NGC_DATA+"/0840920201/RGS/r1_o1_rmf.fits");
	assign_rmf(1,1);
		group([1];min_chan=[1:2695],bounds=[0.55,0.75,0.95,1.05,1.25,1.45,1.65,1.85,2.05,2.25,2.5],unit="kev",min_counts=20);
	notice_values([1],0.55,2.5;unit="kev");
	rebin_data(1,50);
	connect_points(0);
	xlog; ylog;
	title("RGS1 (R1), 0840920201, first order");
	plot_unfold({[1]}; decol=8, xrange=xrangeadj, dsym=0, power=3);
}
define RGS_r2_201() {
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	A = load_data(NGC_DATA+"/0840920201/RGS/P0840920201R2S009SRSPEC1001.FIT"); % ADJUST
	A_rmf = load_rmf(NGC_DATA+"/0840920201/RGS/r2_o1_rmf.fits");
	assign_rmf(1,1);
		group([1];min_chan=[1:2695],bounds=[0.55,0.75,0.95,1.05,1.25,1.45,1.65,1.85,2.05,2.25,2.5],unit="kev",min_counts=20);
	notice_values([1],0.55,2.5;unit="kev");
	rebin_data(1,50);
	connect_points(0);
	xlog; ylog;
	title("RGS1 (R2), 0840920201, first order");
	plot_unfold({[1]}; decol=8, xrange=xrangeadj, dsym=0, power=3);
}
variable B,B_rmf,C,C_rmf,D,D_rmf,A_bkg,A_bkg_rmf;
define allplots() {
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	
	%SRC
	A = load_data(NGC_DATA+"/0840920301/RGS/P0840920301R1S007SRSPEC1001.FIT"); % ADJUST
	A_rmf = load_rmf(NGC_DATA+"/0840920301/RGS/r1_o1_rmf.fits");
	assign_rmf(1,1);
	B = load_data(NGC_DATA+"/0840920301/RGS/P0840920301R2S009SRSPEC1001.FIT"); % ADJUST
	B_rmf = load_rmf(NGC_DATA+"/0840920301/RGS/r2_o1_rmf.fits");
	assign_rmf(2,2);
	C = load_data(NGC_DATA+"/0840920201/RGS/P0840920201R1S007SRSPEC1001.FIT"); % ADJUST
	C_rmf = load_rmf(NGC_DATA+"/0840920201/RGS/r1_o1_rmf.fits");
	assign_rmf(3,3);
	D = load_data(NGC_DATA+"/0840920201/RGS/P0840920201R2S009SRSPEC1001.FIT"); % ADJUST
	D_rmf = load_rmf(NGC_DATA+"/0840920201/RGS/r2_o1_rmf.fits");
	assign_rmf(4,4);
	group([1];min_chan=[1:2695],bounds=[0.55,0.75,0.95,1.05,1.25,1.45,1.65,1.85,2.05,2.25,2.5],unit="kev",min_counts=20);
	notice_values([1],0.55,2.5;unit="kev");
	group([2];min_chan=[1:2695],bounds=[0.55,0.75,0.95,1.05,1.25,1.45,1.65,1.85,2.05,2.25,2.5],unit="kev",min_counts=20);
	notice_values([2],0.55,2.5;unit="kev");
	group([3];min_chan=[1:2695],bounds=[0.55,0.75,0.95,1.05,1.25,1.45,1.65,1.85,2.05,2.25,2.5],unit="kev",min_counts=20);
	notice_values([3],0.55,2.5;unit="kev");
	group([4];min_chan=[1:2695],bounds=[0.55,0.75,0.95,1.05,1.25,1.45,1.65,1.85,2.05,2.25,2.5],unit="kev",min_counts=20);
	notice_values([4],0.55,2.5;unit="kev");
	rebin_data(1,50);
	rebin_data(2,50);
	rebin_data(3,50);
	rebin_data(4,50);
	
	connect_points(0);
	xlin; ylog;
	plot_unfold({1,2,3,4}; dcol={2,17,4,5}, decol={0,0,0,0}, dsym={0,0,0,0}, power=3, scale={1,1.5,2,2.5}, xrange={1.5,1.8}); % red = A (301, R1), green = B (301,R2), blue = C (201, R1), cyan = D (301,R2)
	
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Now, need to model emission lines:
% - A: 0.514 keV (R1 for 301 and 201): Ni Ka
% - A: 0.557 keV (R1 for 301 and 201): O VII Triplet
% - B: 0.640 keV (all observations; very quiet): 0 VIII Lya
% - B: 0.730 keV (all observations; rather disparate: Fe XVII (?)
% - C: 1.740 keV (R2 for 301 and 201): Si Ka

define load_rebinned_RGS_XMM(rebin) { % Loads XMM-Newton RGS1 and RGS2 data (first order) for observations 0840920301 and 0840920201.
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	
	A = load_data(NGC_DATA+"/0840920301/RGS/P0840920301R1S007SRSPEC1001.FIT"); % R1 301
	A_rmf = load_rmf(NGC_DATA+"/0840920301/RGS/r1_o1_rmf.fits");
	assign_rmf(1,1);
	B = load_data(NGC_DATA+"/0840920301/RGS/P0840920301R2S009SRSPEC1001.FIT"); % R2 301
	B_rmf = load_rmf(NGC_DATA+"/0840920301/RGS/r2_o1_rmf.fits");
	assign_rmf(2,2);
	C = load_data(NGC_DATA+"/0840920201/RGS/P0840920201R1S007SRSPEC1001.FIT"); % R1 201
	C_rmf = load_rmf(NGC_DATA+"/0840920201/RGS/r1_o1_rmf.fits");
	assign_rmf(3,3);
	D = load_data(NGC_DATA+"/0840920201/RGS/P0840920201R2S009SRSPEC1001.FIT"); % R2 201
	D_rmf = load_rmf(NGC_DATA+"/0840920201/RGS/r2_o1_rmf.fits");
	assign_rmf(4,4);
	group([1];min_chan=[10],unit="kev",min_counts=20);
	group([2];min_chan=[10],unit="kev",min_counts=20);
	group([3];min_chan=[10],unit="kev",min_counts=20);
	group([4];min_chan=[10],unit="kev",min_counts=20);
	rebin_data(1,rebin);
	rebin_data(2,rebin);
	rebin_data(3,rebin);
	rebin_data(4,rebin);
	connect_points(0);
	xlin; ylog;
}

define XMM_fluorescence_A(){
	load_rebinned_RGS_XMM;
	
	fit_fun("constant(Isis_Active_Dataset)*(powerlaw(1)+gaussian(1)+gaussian(2))");
	set_par("constant(1).factor",1,1);
	set_par("constant(3).factor",1,1);
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.5,0,1,3);
	
	% - A: 0.514 keV (R1 for 301 and 201): Ni Ka
	set_par("gaussian(1).norm",1e-1,0,0,1);
	set_par("gaussian(1).LineE",0.514,0,0.5,0.52);
	set_par("gaussian(1).Sigma",1e-3,1);
	
	% - A: 0.557 keV (R1 for 301 and 201): O VII Triplet
	set_par("gaussian(2).norm",1e-1,0,0,1);
	set_par("gaussian(2).LineE",0.557,0,0.55,0.565);
	set_par("gaussian(2).Sigma",1e-3,1);
	
	variable min=0.45;
	variable max=0.6;
	exclude(all_data); include([1,3]);
	(,) = conf_loop(,1,0.1);
	notice_values([1],min,max;unit="kev");
	notice_values([2],min,max;unit="kev");
	notice_values([3],min,max;unit="kev");
	notice_values([4],min,max;unit="kev");
	fit_counts;
	renorm_counts;
	plot_unfold({1,3};res=2,power=3,dcol={8,17},mcol={12},dsym={0,0});
}
define XMM_fluorescence_B(){
	load_rebinned_RGS_XMM;
	
	fit_fun("constant(Isis_Active_Dataset)*(powerlaw(1)+gaussian(1)+gaussian(2))");
	set_par("constant(1).factor",1,1);
	set_par("constant(3).factor",1,1);
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.5,0,1,3);
	
	% - B: 0.640 keV (all observations; very quiet): 0 VIII Lya
	set_par("gaussian(1).norm",1e-1,0,0,1);
	set_par("gaussian(1).LineE",0.65,0,0.63,0.66);
	set_par("gaussian(1).Sigma",1e-3,1);
	
	% - B: 0.730 keV (all observations; rather disparate: Fe XVII (?)
	set_par("gaussian(2).norm",1e-1,0,0,1);
	set_par("gaussian(2).LineE",0.72,0,0.7,0.73);
	set_par("gaussian(2).Sigma",1e-3,1);
	
	exclude(all_data); include([1,2,3,4]);
	(,) = conf_loop(,1,0.1);
	notice_values([1],0.6,0.75;unit="kev");
	notice_values([2],0.6,0.75;unit="kev");
	notice_values([3],0.6,0.75;unit="kev");
	notice_values([4],0.6,0.75;unit="kev");
	fit_counts;
	renorm_counts;
	plot_unfold({1,2,3,4};res=2,power=3,dcol={8,4,17,18},mcol={12},dsym={0,0,0,0});
}
define XMM_fluorescence_C(){
	load_rebinned_RGS_XMM;
	
	fit_fun("constant(Isis_Active_Dataset)*(powerlaw(1)+gaussian(1))");
	set_par("constant(1).factor",1,1);
	set_par("constant(2).factor",1,1);
	set_par("constant(3).factor",1,1);
	set_par("constant(4).factor",1,1);
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.5,0,1,3);
	
	% - C: 2.07 keV (R2 for 301 and 201): Si XIV ?
	set_par("gaussian(1).norm",1e-1,0,0,1);
	set_par("gaussian(1).LineE",2.07,0,2.06,2.08);
	set_par("gaussian(1).Sigma",1e-3,1);
	
	variable min=2.0;
	variable max=2.15;
	exclude(all_data); include([2,4]);
	(,) = conf_loop(,1,0.1);
	notice_values([1],min,max;unit="kev");
	notice_values([2],min,max;unit="kev");
	notice_values([3],min,max;unit="kev");
	notice_values([4],min,max;unit="kev");
	fit_counts;
	plot_unfold({2,4};res=2,power=3,dcol={4,18,8,9},mcol={12},dsym={0,0});
}
define RGS1_brokenCCD(){
	load_rebinned_RGS_XMM;
	
	fit_fun("constant(Isis_Active_Dataset)*(powerlaw(1)+gaussian(1)+gaussian(2))");
	set_par("constant(1).factor",1,1);
	set_par("constant(3).factor",1,1);
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.5,0,1,3);
	
	% - A: 0.514 keV (R1 for 301 and 201): Ni Ka
	set_par("gaussian(1).norm",1e-1,0,0,1);
	set_par("gaussian(1).LineE",0.514,0,0.5,0.52);
	set_par("gaussian(1).Sigma",1e-3,1);
	
	% - A: 0.557 keV (R1 for 301 and 201): O VII Triplet
	set_par("gaussian(2).norm",1e-1,0,0,1);
	set_par("gaussian(2).LineE",0.557,0,0.55,0.565);
	set_par("gaussian(2).Sigma",1e-3,1);
	
	variable min=0.3;
	variable max=2.5;
	
	exclude(all_data); include([1,2,3,4]);
	(,) = conf_loop(,1,0.1);
	notice_values([1],min,max;unit="kev");
	notice_values([2],min,max;unit="kev");
	notice_values([3],min,max;unit="kev");
	notice_values([4],min,max;unit="kev");
	fit_counts;
	renorm_counts;
	plot_unfold({1,2,3,4};res=2,power=3,dcol={16,4,8,12},mcol={12},dsym={0,0,0,0}, scale={1,10,30,120});
	vmessage("RGS2_brokenCCD loaded successfully");
	vmessage("ObID 0840920301, RGS1: Black (Index 16)");
	vmessage("ObID 0840920301, RGS2: Blue (Index 4)");
	vmessage("ObID 0840920201, RGS1: Orange (Index 8)");
	vmessage("ObID 0840920201, RGS2: Purple (Index 12)");
	vmessage("Models: Red");
}
define RGS2_brokenCCD(){
	load_rebinned_RGS_XMM;
	
	fit_fun("constant(Isis_Active_Dataset)*(powerlaw(1)+gaussian(1)+gaussian(2))");
	set_par("constant(1).factor",1,1);
	set_par("constant(3).factor",1,1);
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.5,0,1,3);
	
	% - A: 0.64 keV (R1 for 301 and 201): O VIII
	set_par("gaussian(1).norm",1e-1,0,0,1);
	set_par("gaussian(1).LineE",0.64,0,0.63,0.66);
	set_par("gaussian(1).Sigma",1e-3,1);
	
	% - A: 0.557 keV (R1 for 301 and 201): O VII Triplet
	set_par("gaussian(2).norm",1e-1,0,0,1);
	set_par("gaussian(2).LineE",0.557,0,0.55,0.565);
	set_par("gaussian(2).Sigma",1e-3,1);
	
	variable min=0.45;
	variable max=0.7;
	
	exclude(all_data); include([1,2,3,4]);
	(,) = conf_loop(,1,0.1);
	notice_values([1],min,max;unit="kev");
	notice_values([2],min,max;unit="kev");
	notice_values([3],min,max;unit="kev");
	notice_values([4],min,max;unit="kev");
	fit_counts;
	renorm_counts;
	plot_unfold({1,2,3,4};res=2,power=3,dcol={16,4,8,12},mcol={12},dsym={0,0,0,0}, scale={1,10,30,120});
	vmessage("RGS2_brokenCCD loaded successfully");
	vmessage("ObID 0840920301, RGS1: Black (Index 16)");
	vmessage("ObID 0840920301, RGS2: Blue (Index 4)");
	vmessage("ObID 0840920201, RGS1: Orange (Index 8)");
	vmessage("ObID 0840920201, RGS2: Purple (Index 12)");
	vmessage("Models: Red");
}
define OVIII(){
	load_rebinned_RGS_XMM;
	
	fit_fun("constant(Isis_Active_Dataset)*(powerlaw(1)+gaussian(1)+gaussian(2))");
	set_par("constant(1).factor",1,1);
	set_par("constant(3).factor",1,1);
	set_par("powerlaw(1).norm",1e-1,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.5,0,1,3);
	
	% - A: 0.640 keV (R1 for 301 and 201): O VIII
	set_par("gaussian(1).norm",1e-1,0,0,1);
	set_par("gaussian(1).LineE",0.65,0,0.64,0.66);
	set_par("gaussian(1).Sigma",1e-3,1);
	
	% - A: 0.557 keV (R1 for 301 and 201): O VII Triplet
	set_par("gaussian(2).norm",1e-1,0,0,1);
	set_par("gaussian(2).LineE",0.557,0,0.55,0.565);
	set_par("gaussian(2).Sigma",1e-3,1);
	
	variable min=0.45;
	variable max=0.7;
	
	exclude(all_data); include([1,3]);
	(,) = conf_loop(,1,0.1);
	notice_values([1],min,max;unit="kev");
	notice_values([2],min,max;unit="kev");
	notice_values([3],min,max;unit="kev");
	notice_values([4],min,max;unit="kev");
	fit_counts;
	renorm_counts;
	plot_unfold({1,3};res=2,power=3,dcol={16,8},mcol={12},dsym={0,0}, scale={1,30});
	vmessage("RGS2_brokenCCD loaded successfully");
	vmessage("ObID 0840920301, RGS1: Black (Index 16)");
	vmessage("ObID 0840920301, RGS2: Blue (Index 4)");
	vmessage("ObID 0840920201, RGS1: Orange (Index 8)");
	vmessage("ObID 0840920201, RGS2: Purple (Index 12)");
	vmessage("Models: Red");
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
