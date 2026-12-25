% NuSTAR spectral fits (obA = 90501623002, obB = 60160371002)
% Split from project_code.isis. Loaded by ../ngc2992.sl

define modeling_setup() {
	delete_data(all_data);
	() = xspec_abund("wilm"); % Necessary to make sure the elemental abundances of the interstellar medium are what we want
	Remove_Spectrum_Gaps=1;

	() = load_data(NGC_DATA+"/90501623002/event_cl2/nu90501623002_A_sr.pha");
	() = load_data(NGC_DATA+"/90501623002/event_cl2/nu90501623002_B_sr.pha");
	() = load_data(NGC_DATA+"/60160371002/event_cl2/nu60160371002_A_sr.pha");
	() = load_data(NGC_DATA+"/60160371002/event_cl2/nu60160371002_B_sr.pha");

	usr_grid(1,-0.5,3,0.002); % We will eventually use models that need to be evaluated beyond the edge
	usr_grid(2,-0.5,3,0.002); % of the noticed data; this makes sure that they are evaluated there. This sets
	usr_grid(3,-0.5,3,0.002); % the evaluation to happen from sqrt(10) keV + 1000 keV, in logarithmic steps.
	usr_grid(4,-0.5,3,0.002);

	% The following makes sure that the spectrum is grouped to be a fraction of the detector resolution,
	% and each channel has sufficient signal-to-noise;

	group([1,2];min_chan=[[2:10]],bounds=[3.,7.,12.,19.,27.,37.,48.,61.,75.],unit="kev",min_sn=5);
	notice_values([1,2],3.,70.;unit="kev");
	group([3,4];min_chan=[[2:10]],bounds=[3.,7.,12.,19.,27.,37.,48.,61.,75.],unit="kev",min_sn=5);
	notice_values([3,4],3.,70.;unit="kev");
	vmessage(" modeling_setup loaded successfully.");
}

define example7() { 
	% This is a model for observation 90501623002; obA = 90501623002, obB = 60160371002		
	exclude(all_data); include([1,2]);
	
	% fit_fun("constant(Isis_Active_Dataset)*(modelgoeshere)"); this is template for models
	% In our case,
		
	fit_fun("constant(Isis_Active_Dataset)*powerlaw(1)*tbabs(1)");
	list_free;
		
	% Freeze 1,2,3, and 4.
	set_par("constant(1).factor",1,1);
	set_par("constant(2).factor",1,1);
	% set_par("constant(3).factor",1,1);
	% set_par("constant(4).factor",1,1);
	
	% Was told to use a gamma parameter (phoIndex) of about 1.5
	set_par("powerlaw(1).PhoIndex",1.5,0,1.2,1.8);
	% Seyfert galaxies are usually in range of 1e-5 to 1e-1 for all norms from what I understand.
	set_par("powerlaw(1).norm",1e-3,0,1e-5,1e-1);
	
	% Using HEASARC nH tool, I found a value of 5.21e+20 cm-2, which converted to nH units is 0.0521 (which uses 1e+22 cm-2 instead). The range covers most cases.
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	
	% Plotting and adjusting chi values
	renorm_counts;
	fit_counts;
	% Then,
	title("Model of 90501623002 without residual compensation");
	xlog; ylog;
	plot_unfold({[1,2]}; dcol=4,res=2); % The {[1,2]} adds up both focal plane modules into one composite data set.
}
define example8() { 		
	exclude(all_data); include([3,4]);
	
	fit_fun("constant(Isis_Active_Dataset)*powerlaw(1)*tbabs(1)");
	list_free;

	% Freeze 1,2,3, and 4.
	% set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,1);
	set_par("constant(3).factor",1,1);
	set_par("constant(4).factor",1,1);
	
	set_par("powerlaw(1).PhoIndex",1.5,0,1.2,1.8);
	set_par("powerlaw(1).norm",1e-3,0,1e-5,1e-1);
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	
	% Plotting and adjusting chi values
	renorm_counts;
	fit_counts;
	% Then,
	title("Model of 60160371002 without residual compensation");
	xlog; ylog;
	plot_unfold({[3,4]}; dcol=8,res=2);
}
define example9() {
	% We must fit the residuals found in the 0 to 10 keV range; this looks like an emission line, so we use gaussian(1) on the power law. 
	
	fit_fun("constant(Isis_Active_Dataset)*(powerlaw(1)+gaussian(1))*tbabs(1)");
	exclude(all_data); include([1,2]);
		
	set_par("constant(1).factor",1,1);
	set_par("constant(2).factor",1,1);
	% set_par("constant(3).factor",1,1);
	% set_par("constant(4).factor",1,1);
	set_par("powerlaw(1).PhoIndex",1.5,0,1.2,1.8);
	set_par("powerlaw(1).norm",1e-3,0,1e-5,1e-1);
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6.2,6.4);
		
	renorm_counts;
	fit_counts;
	title("Model of 90501523002 with residual compensation");
	xlog; ylog;
	plot_unfold({[1,2]}; dcol=4,res=2);
}
define example10() {
	
	fit_fun("constant(Isis_Active_Dataset)*(powerlaw(1)+gaussian(1))*tbabs(1)");
	exclude(all_data); include([3,4]);
		
	% set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,1);
	set_par("constant(3).factor",1,1);
	set_par("constant(4).factor",1,1);
	set_par("powerlaw(1).PhoIndex",1.5,0,1.2,1.8);
	set_par("powerlaw(1).norm",1e-3,0,1e-5,1e-1);
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6.2,6.4);
		
	renorm_counts;
	fit_counts;
	title("Model of 60160371002 with residual compensation (gaussian)");
	xlog; ylog;
	plot_unfold({[3,4]}; dcol=8,res=2);
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Modeling	
define obA_modelI() { % [185] BOOKMARK

	% fit_fun("constant(Isis_Active_Dataset)*((bknpower(1)*highecut(1))+gaussian(1)+laor(1))*tbabs(1)");
	fit_fun("constant(Isis_Active_Dataset)*((powerlaw(1)*highecut(1))+gaussian(1)+laor(1))*tbabs(1)");
	exclude(all_data); include([1,2]);
	
	set_par("constant(1).factor",1,1);
	set_par("constant(2).factor",1,0,0.9,1.1); % Free one constant
	% set_par("constant(3).factor",1,1);
	% set_par("constant(4).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6,7);
	set_par("gaussian(1).Sigma",1e-3,0,0,1);
	% set_par("bknpower(1).norm",1e-3,0,1e-5,1e-1);
	% set_par("bknpower(1).PhoIndx1",1.67325,0,1.2,1.8); % Sets value equal to PhoIndx2 after fitting.
	% set_par("bknpower(1).PhoIndx2",2.5,0,1.5,3);
	% set_par("bknpower(1).BreakE",10,0,8,15);
	set_par("powerlaw(1).PhoIndex",1.67325,0,1.2,1.8);
	set_par("powerlaw(1).norm",1e-3,0,1e-5,1e-1);
	set_par("highecut(1).cutoffE",20,0,10,70);
	set_par("highecut(1).foldE",100,0,20,1000);
	set_par("laor(1).norm",1e-3,0,1e-5,1e-1);
	tie("gaussian(1).LineE","laor(1).lineE");
	set_par("laor(1).Index",3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	set_par("laor(1).Incl",30,1);
	
	renorm_counts;
	fit_counts;
	title("Model of 90501523002 (bknpower, tbabs, gaussian, highecut, laor)");
	xlog; ylog;
	plot_unfold({[1,2]};dcol=4,res=2,power=3);
}
define obB_modelI() { 

	% fit_fun("constant(Isis_Active_Dataset)*((bknpower(1)*highecut(1))+gaussian(1)+laor(1))*tbabs(1)");
	fit_fun("constant(Isis_Active_Dataset)*((powerlaw(1)*highecut(1))+gaussian(1)+laor(1))*tbabs(1)");
	exclude(all_data); include([3,4]);
	
	% set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,0,0.9,1.1);
	set_par("constant(3).factor",1,1);
	set_par("constant(4).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6,7);
	set_par("gaussian(1).Sigma",1e-3,0,0,1);
	% set_par("bknpower(1).norm",1e-3,0,1e-5,1e-1);
	% set_par("bknpower(1).PhoIndx1",1.67325,0,1.2,1.8); % Sets value equal to PhoIndx2 after fitting.
	% set_par("bknpower(1).PhoIndx2",2.5,0,1.5,3);
	% set_par("bknpower(1).BreakE",10,0,8,15);
	set_par("powerlaw(1).PhoIndex",1.67325,0,1.2,1.8);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("highecut(1).cutoffE",20,0,10,70);
	set_par("highecut(1).foldE",100,0,20,1000);
	set_par("laor(1).norm",1e-3,0,1e-5,1e-1);
	tie("gaussian(1).LineE","laor(1).lineE");
	set_par("laor(1).Index",3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	set_par("laor(1).Incl",30,1);
	
	renorm_counts;
	fit_counts;
	title("Model of 60160371002 (powerlaw, tbabs, gaussian, highecut, laor)");
	xlog; ylog;
	plot_unfold({[3,4]};res=2,power=3);
}
define obA_bknpower_tbabs_gaussian_highecut() {

	fit_fun("constant(Isis_Active_Dataset)*((bknpower(1)*highecut(1))+gaussian(1))*tbabs(1)");
	
	exclude(all_data); include([1,2]);
	
	set_par("constant(1).factor",1,1);
	set_par("constant(2).factor",1,0,0.9,1.1); % Free one constant
	% set_par("constant(3).factor",1,1);
	% set_par("constant(4).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6,7);
	set_par("gaussian(1).Sigma",1e-3,0,0,1);
	set_par("bknpower(1).norm",1e-2,0,1e-5,1e-1);
	set_par("bknpower(1).PhoIndx1",1.67325,0,1.2,1.8); % Sets value equal to PhoIndx2 after fitting.
	set_par("bknpower(1).PhoIndx2",2.5,0,1.5,3);
	set_par("bknpower(1).BreakE",10,0,8,15);
	set_par("highecut(1).cutoffE",20,0,10,70);
	set_par("highecut(1).foldE",100,0,20,1000);
	
	renorm_counts;
	fit_counts;
	title("Model of 90501523002 (bknpower, tbabs, gaussian, highecut)");
	xlog; ylog;
	plot_unfold({[1,2]};res=2,power=3);
}
define obA_bknpower_tbabs_gaussian_highecut_laor() {

	fit_fun("constant(Isis_Active_Dataset)*((bknpower(1)*highecut(1))+gaussian(1)+laor(1))*tbabs(1)");

	exclude(all_data); include([1,2]);
	
	set_par("constant(1).factor",1,1);
	set_par("constant(2).factor",1,0,0.9,1.1); % Free one constant
	% set_par("constant(3).factor",1,1);
	% set_par("constant(4).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6,7);
	set_par("gaussian(1).Sigma",1e-3,0,0,1);
	set_par("bknpower(1).norm",1e-3,0,1e-5,1e-1);
	set_par("bknpower(1).PhoIndx1",1.67325,0,1.2,1.8); % Sets value equal to PhoIndx2 after fitting.
	set_par("bknpower(1).PhoIndx2",2.5,0,1.5,3);
	set_par("bknpower(1).BreakE",10,0,8,15);
	set_par("highecut(1).cutoffE",20,0,10,70);
	set_par("highecut(1).foldE",100,0,20,1000);
	set_par("laor(1).norm",1e-3,0,1e-5,1e-1);
	tie("gaussian(1).LineE","laor(1).lineE");
	set_par("laor(1).Index",3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	set_par("laor(1).Incl",30,1);
	
	renorm_counts;
	fit_counts;
	title("Model of 90501523002 (bknpower, tbabs, gaussian, highecut, laor)");
	xlog; ylog;
	plot_unfold({[1,2]};res=2,power=3);
}
define obA_powerlaw_tbabs_gaussian_highecut() {
	
	fit_fun("constant(Isis_Active_Dataset)*((powerlaw(1)*highecut(1))+gaussian(1))*tbabs(1)");
	exclude(all_data); include([1,2]);
	
	set_par("constant(1).factor",1,1);
	set_par("constant(2).factor",1,0,0.9,1.1); % Free one constant
	% set_par("constant(3).factor",1,1);
	% set_par("constant(4).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6,7);
	set_par("gaussian(1).Sigma",1e-3,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.67325,0,1.2,1.8);
	set_par("powerlaw(1).norm",1e-3,0,1e-5,1e-1);
	set_par("highecut(1).cutoffE",20,0,10,70);
	set_par("highecut(1).foldE",100,0,20,1000);
	
	renorm_counts;
	fit_counts;
	title("Model of 90501523002 (powerlaw, tbabs, gaussian, highecut)");
	xlog; ylog;
	plot_unfold({[1,2]};res=2,power=3);
}
define obA_powerlaw_tbabs_gaussian_highecut_laor() {

	exclude(all_data); include([1,2]);
	
	set_par("constant(1).factor",1,1);
	set_par("constant(2).factor",1,0,0.9,1.1); % Free one constant
	% set_par("constant(3).factor",1,1);
	% set_par("constant(4).factor",1,1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6,7);
	set_par("gaussian(1).Sigma",1e-3,0,0,1);
	set_par("powerlaw(1).PhoIndex",1.67325,0,1.2,1.8);
	set_par("powerlaw(1).norm",1e-3,0,1e-5,1e-1);
	set_par("highecut(1).cutoffE",20,0,10,70);
	set_par("highecut(1).foldE",100,0,20,1000);
	set_par("laor(1).norm",1e-3,0,1e-5,1e-1);
	tie("gaussian(1).LineE","laor(1).lineE");
	set_par("laor(1).Index",3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	set_par("laor(1).Incl",30,1);
	
	renorm_counts;
	fit_counts;
	title("Model of 90501523002 (powerlaw, tbabs, gaussian, highecut, laor)");
	xlog; ylog;
	plot_unfold({[1,2]};res=2,power=3);
}
define obB_bknpower_tbabs_gaussian_highecut() {

	fit_fun("constant(Isis_Active_Dataset)*((bknpower(1)*highecut(1))+gaussian(1))*tbabs(1)");
	exclude(all_data); include([3,4]);
	
	% set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,0,0.9,1.1);
	set_par("constant(3).factor",1,1);
	set_par("constant(4).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6,7);
	set_par("gaussian(1).Sigma",1e-3,0,0,1);
	set_par("bknpower(1).norm",1e-2,0,1e-5,1e-1);
	set_par("bknpower(1).PhoIndx1",1.67325,0,1.2,1.8); % Sets value equal to PhoIndx2 after fitting.
	set_par("bknpower(1).PhoIndx2",2.5,0,1.5,3);
	set_par("bknpower(1).BreakE",10,0,8,15);
	
	set_par("highecut(1).cutoffE",20,0,10,70);
	set_par("highecut(1).foldE",100,0,20,1000);
	
	
	renorm_counts;
	fit_counts;
	title("Model of 60160371002 (bknpower, tbabs, gaussian, highecut)");
	xlog; ylog;
	plot_unfold({[3,4]};res=2,power=3);
}
define obB_bknpower_tbabs_gaussian_highecut_laor() {

	fit_fun("constant(Isis_Active_Dataset)*((bknpower(1)*highecut(1))+gaussian(1)+laor(1))*tbabs(1)");
	
	exclude(all_data); include([3,4]);
	
	% set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,0,0.9,1.1);
	set_par("constant(3).factor",1,1);
	set_par("constant(4).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6,7);
	set_par("gaussian(1).Sigma",1e-3,0,0,1);
	set_par("bknpower(1).norm",1e-3,0,1e-5,1e-1);
	set_par("bknpower(1).PhoIndx1",1.67325,0,1.2,1.8); % Sets value equal to PhoIndx2 after fitting.
	set_par("bknpower(1).PhoIndx2",2.5,0,1.5,3);
	set_par("bknpower(1).BreakE",10,0,8,15);
	
	set_par("highecut(1).cutoffE",20,0,10,70);
	set_par("highecut(1).foldE",100,0,20,1000);
	set_par("laor(1).norm",1e-3,0,1e-5,1e-1);
	tie("gaussian(1).LineE","laor(1).lineE");
	set_par("laor(1).Index",3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	set_par("laor(1).Incl",30,1);
	
	renorm_counts;
	fit_counts;
	title("Model of 60160371002 (bknpower, tbabs, gaussian, highecut, laor)");
	xlog; ylog;
	plot_unfold({[3,4]};res=2,power=3);
}
define obB_powerlaw_tbabs_gaussian_highecut() {

	fit_fun("constant(Isis_Active_Dataset)*((powerlaw(1)*highecut(1))+gaussian(1))*tbabs(1)");
	exclude(all_data); include([3,4]);
	
	% set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,0,0.9,1.1);
	set_par("constant(3).factor",1,1);
	set_par("constant(4).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6,7);
	set_par("gaussian(1).Sigma",1e-3,0,0,1);

	set_par("powerlaw(1).PhoIndex",1.67325,0,1.2,1.8);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("highecut(1).cutoffE",20,0,10,70);
	set_par("highecut(1).foldE",100,0,20,1000);
	
	renorm_counts;
	fit_counts;
	title("Model of 60160371002 (powerlaw, tbabs, gaussian, highecut)");
	xlog; ylog;
	plot_unfold({[3,4]};res=2,power=3);
}
define obB_powerlaw_tbabs_gaussian_highecut_laor() { %FAULTY; ran obA version of this, then evaluated this based of conf_loop parameters of obA.

	fit_fun("constant(Isis_Active_Dataset)*((powerlaw(1)*highecut(1))+gaussian(1)+laor(1))*tbabs(1)");
	
	exclude(all_data); include([3,4]);
	
	% set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,0,0.9,1.1);
	set_par("constant(3).factor",1,1);
	set_par("constant(4).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("gaussian(1).norm",1e-3,0,1e-5,1e-1);
	set_par("gaussian(1).LineE",6.3,0,6,7);
	set_par("gaussian(1).Sigma",1e-3,0,0,1);
	
	set_par("powerlaw(1).PhoIndex",1.67325,0,1.2,1.8);
	set_par("powerlaw(1).norm",1e-2,0,1e-5,1e-1);
	set_par("highecut(1).cutoffE",20,0,10,70);
	set_par("highecut(1).foldE",100,0,20,1000);
	set_par("laor(1).norm",1e-3,0,1e-5,1e-1);
	tie("gaussian(1).LineE","laor(1).lineE");
	set_par("laor(1).Index",3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	set_par("laor(1).Incl",30,1);
	
	renorm_counts;
	fit_counts;
	title("Model of 60160371002 (powerlaw, tbabs, gaussian, highecut, laor)");
	xlog; ylog;
	plot_unfold({[3,4]};res=2,power=3);
}
define obA_pexmon_tbabs_laor() {
	exclude(all_data); include([1,2]);
	fit_fun("constant(Isis_Active_Dataset)*(pexmon(1)+laor(1))*tbabs(1)");
	
	set_par("constant(1).factor",1,1);
	set_par("constant(2).factor",1,0,0.9,1.1);
	% set_par("constant(3).factor",1,1);
	% set_par("constant(4).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("laor(1).norm",1e-3,0,1e-5,1e-1);
	
	set_par("laor(1).lineE",6.4,0,6,7);
	set_par("laor(1).Index",3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	set_par("laor(1).Incl",30,1);
	
	set_par("pexmon(1).norm",1e-1,0,1e-5,1);
	set_par("pexmon(1).PhoIndex",1.67325,0,1.2,2.5);
	set_par("pexmon(1).rel_refl",1.5,0,1,10000);
	set_par("pexmon(1).redshift",0.00771,1);
	set_par("pexmon(1).abund",1,0,0,10);
	tie("pexmon(1).abund","pexmon(1).Fe_abund");
	set_par("pexmon(1).Incl",30,0,10,80);
	
	renorm_counts;
	fit_counts;
	title("Model of 90501523002 (pexmon, tbabs, laor)");
	xlog; ylog;
	plot_unfold({[1,2]};res=2,power=3);
}
define obB_pexmon_tbabs_laor() {
	exclude(all_data); include([3,4]);
	fit_fun("constant(Isis_Active_Dataset)*(pexmon(1)+laor(1))*tbabs(1)");
	
	% set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,0,0.9,1.1);
	set_par("constant(3).factor",1,1);
	set_par("constant(4).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("laor(1).norm",1e-3,0,1e-5,1e-1);
	
	set_par("laor(1).lineE",6.4,0,6,7);
	set_par("laor(1).Index",3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	set_par("laor(1).Incl",30,1);
	
	set_par("pexmon(1).norm",1e-4,0,1e-5,1);
	set_par("pexmon(1).PhoIndex",1.67325,0,1.2,2.5);
	set_par("pexmon(1).rel_refl",1.5,0,1,10000);
	set_par("pexmon(1).redshift",0.00771,1);
	set_par("pexmon(1).abund",1,0,0,10);
	tie("pexmon(1).abund","pexmon(1).Fe_abund");
	set_par("pexmon(1).Incl",30,0,10,80);
	
	renorm_counts;
	fit_counts;
	title("Model of 60160371002 (pexmon, tbabs, laor)");
	xlog; ylog;
	plot_unfold({[3,4]};res=2,power=3);
}
define obA_cutoffpl_pexmon_tbabs_laor() {
	exclude(all_data); include([1,2]);
	fit_fun("constant(Isis_Active_Dataset)*(cutoffpl(1)+pexmon(1)+laor(1))*tbabs(1)");
	
	set_par("constant(1).factor",1,1);
	set_par("constant(2).factor",1,0,0.9,1.1);
	% set_par("constant(3).factor",1,1);
	% set_par("constant(4).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("laor(1).norm",1e-3,0,0,1e-1);
	set_par("laor(1).lineE",6.4,0,6,7);
	set_par("laor(1).Index",3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	
	set_par("pexmon(1).norm",1e-2,0,1e-5,1);
	set_par("pexmon(1).PhoIndex",1.67325,0,1.2,2);
	set_par("pexmon(1).rel_refl",-1,0,-10,0);
	set_par("pexmon(1).redshift",0.00771,1);
	set_par("pexmon(1).abund",1,1);
	set_par("pexmon(1).Fe_abund",1,1);
	set_par("pexmon(1).Incl",45,1);
	
	set_par("cutoffpl(1).norm",1e-3,0,1e-4,2);
	set_par("cutoffpl(1).PhoIndex",1.67325,0,1.2,3);
	set_par("cutoffpl(1).HighECut",20,0,10,500);
	
	renorm_counts;
	fit_counts;
	title("Model of 90501523002 (pexmon, cutoffpl, tbabs, laor)");
	xlog; ylog;
	plot_unfold({[1,2]};res=2,power=3,dcol=4);
	
}
define obB_gabs_cutoffpl_pexmon_tbabs_laor() {
	% Instructed to add absorption to only this line
	exclude(all_data); include([3,4]);
	fit_fun("constant(Isis_Active_Dataset)*gabs(1)*((cutoffpl(1)+pexmon(1)+laor(1))*tbabs(1))");
	
	% set_par("constant(1).factor",1,1);
	% set_par("constant(2).factor",1,0,0.9,1.1);
	set_par("constant(3).factor",1,1);
	set_par("constant(4).factor",1,0,0.9,1.1);
	
	set_par("tbabs(1).nH",0.0521,0,0.01,10);
	set_par("laor(1).norm",1e-3,0,0,1e-1);
	set_par("laor(1).lineE",6.4,0,6,7);
	set_par("laor(1).Index",3,1);
	set_par("laor(1).Rin_G",1.235,1);
	set_par("laor(1).Rout_G",400,1);
	
	set_par("pexmon(1).norm",1e-6,0,1e-7,1);
	set_par("pexmon(1).PhoIndex",1.67325,0,1.2,2);
	set_par("pexmon(1).rel_refl",-1,0,-10,0);
	set_par("pexmon(1).redshift",0.00771,1);
	set_par("pexmon(1).abund",1,1);
	set_par("pexmon(1).Fe_abund",1,1);
	set_par("pexmon(1).Incl",45,1);
	
	set_par("cutoffpl(1).norm",1e-3,0,1e-4,2);
	set_par("cutoffpl(1).PhoIndex",1.67325,0,1.2,3);
	set_par("cutoffpl(1).HighECut",20,0,10,500);
	
	set_par("gabs(1).LineE",6.4,0,6,7);
	set_par("gabs(1).Sigma",0.01,1);
	set_par("gabs(1).Strength",1,0,0,1);
	
	renorm_counts;
	fit_counts;
	title("Model of 60160371002 (gabs, pexmon, cutoffpl, tbabs, laor)");
	xlog; ylog;
	plot_unfold({[3,4]};res=2,power=3,dcol=8);
	
}
% modeling_setup; -- this call now happens at the end of ngc2992.sl
