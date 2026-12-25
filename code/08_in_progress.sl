% Unfinished: Fe XVIII, soft excess
% Split from project_code.isis. Loaded by ../ngc2992.sl


% Start of Fall 2025 Research

define Fe_XVIII() { % Highlight XVIII line with RGS spectra (0.873 keV); use laor fits to explain pexmon * relativity component;
	load_rebinned_RGS_XMM(100);
	exclude(all_data); include({1,2,3,4});
	
	fit_fun("constant(Isis_Active_Dataset)*laor(1)");
	notice_values(1,0.3,0.9;unit="keV");
	notice_values(2,0.3,0.9;unit="keV");
	notice_values(3,0.3,0.9;unit="keV");
	notice_values(1,0.3,0.9;unit="keV");
	plot_data({1,2,3,4}; xrange={0.3,0.9}, dcol={1,2,5,4});
}

define soft_excess() { % there is also a soft-excess, but we do not know why (look at pn data for bbody; tgcat.mit.edu, obsid 11858, 12103, 12104, 2010_02_12, look at region from 0.5-0.7). 
% This could be very far away from the black hole. This is Random soft X-rays excess.
	
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
