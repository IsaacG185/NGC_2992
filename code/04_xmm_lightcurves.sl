% XMM pn light curves (a = 0840920301, b = 0840920201)
% Split from project_code.isis. Loaded by ../ngc2992.sl

define XMM_src_a_lc() { % a = 0840920301, b = 0840920201, must be run in directory where file is located.
	
	% Writes in data
	(src_t_a,src_x_a,src_y_a) = fits_read_col(NGC_DATA+"/0840920301/pn/3556_0840920301_EPN_S001_ImagingEvts.ds[EVENTS]","time","x","y");
	(src_gti_start_a,src_gti_stop_a) = fits_read_col(NGC_DATA+"/0840920301/pn/3556_0840920301_EPN_S001_ImagingEvts.ds[STDGTI04]","start","stop");
	
	% Center of defined circular region we want (SOURCE).
	src_x0_a = 25965.312; 
	src_y0_a = 25947.707;   
	src_r_a = 600;     
	
	% Gets data only in circle
	src_region_a = where((src_x_a - src_x0_a)^2 + (src_y_a - src_y0_a)^2 <= src_r_a^2);
	src_tregion_a = src_t_a[src_region_a];
	
	% GTI Filtering
	src_good_a = Integer_Type[0];
	for (i = 0; i < length(src_gti_start_a); i++) {
    	src_w_a = where(src_tregion_a >= src_gti_start_a[i] and src_tregion_a <= src_gti_stop_a[i]);
    	if (length(src_w_a) > 0) {
        src_good_a = [src_good_a, src_w_a];
    	}
	}
	src_tfinal_a = src_tregion_a[src_good_a];
	
	
	% Define bin width in seconds
	bin_width_a = 100.0;
	src_t_min_a = min(src_tfinal_a);
	src_t_max_a = max(src_tfinal_a);
	src_binedges_a = [src_t_min_a : src_t_max_a : bin_width_a];
	
	src_nbins_a = length(src_binedges_a) - 1;
	src_counts_a = Integer_Type[src_nbins_a];
	
	src_finalcounts_a = Integer_Type[src_nbins_a];
	for (k=0;k<src_nbins_a;k++) {
		temp_lowedge = src_binedges_a[k];
		temp_highedge = src_binedges_a[k+1];
		
		
		temp_indices_in_bin = where(src_tfinal_a >= temp_lowedge and src_tfinal_a < temp_highedge);
		src_finalcounts_a[k] = length(temp_indices_in_bin);
	}
	
	src_finaltimes_a = Double_Type[src_nbins_a];

	for (i = 0; i < src_nbins_a; i++) {
    	src_finaltimes_a[i] = 0.5 * (src_binedges_a[i] + src_binedges_a[i+1]);
	}

	xlabel("Time (s)");
	ylabel("Counts per 100s bin");
	title("Light Curve (Circular Region), pn, 0840920301, source");
	plot(src_finaltimes_a, src_finalcounts_a);

}
define XMM_bkg_a_lc() { % a = 0840920301, b = 0840920201, must be run in directory where file is located.
	
	% Writes in data
	(bkg_t_a,bkg_x_a,bkg_y_a) = fits_read_col(NGC_DATA+"/0840920301/pn/3556_0840920301_EPN_S001_ImagingEvts.ds[EVENTS]","time","x","y");
	(bkg_gti_start_a,bkg_gti_stop_a) = fits_read_col(NGC_DATA+"/0840920301/pn/3556_0840920301_EPN_S001_ImagingEvts.ds[STDGTI04]","start","stop");
	
	% Center of defined circular region we want (SOURCE).
	bkg_x0_a = 27959.935; 
	bkg_y0_a = 23726.127;   
	bkg_r_a = 1200;     
	
	% Gets data only in circle
	bkg_region_a = where((bkg_x_a - bkg_x0_a)^2 + (bkg_y_a - bkg_y0_a)^2 <= bkg_r_a^2);
	bkg_tregion_a = bkg_t_a[bkg_region_a];
	
	% GTI Filtering
	bkg_good_a = Integer_Type[0];
	for (i = 0; i < length(bkg_gti_start_a); i++) {
    	bkg_w_a = where(bkg_tregion_a >= bkg_gti_start_a[i] and bkg_tregion_a <= bkg_gti_stop_a[i]);
    	if (length(bkg_w_a) > 0) {
        bkg_good_a = [bkg_good_a, bkg_w_a];
    	}
	}
	bkg_tfinal_a = bkg_tregion_a[bkg_good_a];
	
	
	% Define bin width in seconds
	bin_width_a = 100.0;
	bkg_t_min_a = min(bkg_tfinal_a);
	bkg_t_max_a = max(bkg_tfinal_a);
	bkg_binedges_a = [bkg_t_min_a : bkg_t_max_a : bin_width_a];
	
	bkg_nbins_a = length(bkg_binedges_a) - 1;
	bkg_counts_a = Integer_Type[bkg_nbins_a];
	
	bkg_finalcounts_a = Integer_Type[bkg_nbins_a];
	for (k=0;k<bkg_nbins_a;k++) {
		temp_lowedge = bkg_binedges_a[k];
		temp_highedge = bkg_binedges_a[k+1];
		
		
		temp_indices_in_bin = where(bkg_tfinal_a >= temp_lowedge and bkg_tfinal_a < temp_highedge);
		bkg_finalcounts_a[k] = length(temp_indices_in_bin);
	}
	
	bkg_finaltimes_a = Double_Type[bkg_nbins_a];

	for (i = 0; i < bkg_nbins_a; i++) {
    	bkg_finaltimes_a[i] = 0.5 * (bkg_binedges_a[i] + bkg_binedges_a[i+1]);
	}

	xlabel("Time (s)");
	ylabel("Counts per 100s bin");
	title("Light Curve (Circular Region), pn, 0840920301, background");
	plot(bkg_finaltimes_a, bkg_finalcounts_a);

}
define XMM_src_b_lc() { % a = 0840920301, b = 0840920201, must be run in directory where file is located.
	
	% Writes in data
	(src_t_b,src_x_b,src_y_b) = fits_read_col(NGC_DATA+"/0840920201/pn/3555_0840920201_EPN_S001_ImagingEvts.ds[EVENTS]","time","x","y");
	(src_gti_start_b,src_gti_stop_b) = fits_read_col(NGC_DATA+"/0840920201/pn/3555_0840920201_EPN_S001_ImagingEvts.ds[STDGTI04]","start","stop");
	
	% Center of defined circular region we want (SOURCE).
	src_x0_b = 26638.424; 
	src_y0_b = 27899.707;   
	src_r_b = 600;     
	
	% Gets data only in circle
	src_region_b = where((src_x_b - src_x0_b)^2 + (src_y_b - src_y0_b)^2 <= src_r_b^2);
	src_tregion_b = src_t_b[src_region_b];
	
	% GTI Filtering
	src_good_b = Integer_Type[0];
	for (i = 0; i < length(src_gti_start_b); i++) {
    	src_w_b = where(src_tregion_b >= src_gti_start_b[i] and src_tregion_b <= src_gti_stop_b[i]);
    	if (length(src_w_b) > 0) {
        src_good_b = [src_good_b, src_w_b];
    	}
	}
	src_tfinal_b = src_tregion_b[src_good_b];
	
	
	% Define bin width in seconds
	bin_width_b = 100.0;
	src_t_min_b = min(src_tfinal_b);
	src_t_max_b = max(src_tfinal_b);
	src_binedges_b = [src_t_min_b : src_t_max_b : bin_width_b];
	
	src_nbins_b = length(src_binedges_b) - 1;
	src_counts_b = Integer_Type[src_nbins_b];
	
	src_finalcounts_b = Integer_Type[src_nbins_b];
	for (k=0;k<src_nbins_b;k++) {
		temp_lowedge = src_binedges_b[k];
		temp_highedge = src_binedges_b[k+1];
	
		
		temp_indices_in_bin = where(src_tfinal_b >= temp_lowedge and src_tfinal_b < temp_highedge);
		src_finalcounts_b[k] = length(temp_indices_in_bin);
	}
	
	src_finaltimes_b = Double_Type[src_nbins_b];

	for (i = 0; i < src_nbins_b; i++) {
    	src_finaltimes_b[i] = 0.5 * (src_binedges_b[i] + src_binedges_b[i+1]);
	}

	xlabel("Time (s)");
	ylabel("Counts per 100s bin");
	title("Light Curve (Circular Region), pn, 0840920201, source");
	plot(src_finaltimes_b, src_finalcounts_b);
}
define XMM_bkg_b_lc() { % a = 0840920301, b = 0840920201, must be run in directory where file is located.
	
	% Writes in data
	(bkg_t_b,bkg_x_b,bkg_y_b) = fits_read_col(NGC_DATA+"/0840920201/pn/3555_0840920201_EPN_S001_ImagingEvts.ds[EVENTS]","time","x","y");
	(bkg_gti_start_b,bkg_gti_stop_b) = fits_read_col(NGC_DATA+"/0840920201/pn/3555_0840920201_EPN_S001_ImagingEvts.ds[STDGTI04]","start","stop");
	
	% Center of defined circular region we want (SOURCE).
	bkg_x0_b = 28597.216; 
	bkg_y0_b = 25582.586;   
	bkg_r_b = 1200;     
	
	% Gets data only in circle
	bkg_region_b = where((bkg_x_b - bkg_x0_b)^2 + (bkg_y_b - bkg_y0_b)^2 <= bkg_r_b^2);
	bkg_tregion_b = bkg_t_b[bkg_region_b];
	
	% GTI Filtering
	bkg_good_b = Integer_Type[0];
	for (i = 0; i < length(bkg_gti_start_b); i++) {
    	bkg_w_b = where(bkg_tregion_b >= bkg_gti_start_b[i] and bkg_tregion_b <= bkg_gti_stop_b[i]);
    	if (length(bkg_w_b) > 0) {
        bkg_good_b = [bkg_good_b, bkg_w_b];
    	}
	}
	bkg_tfinal_b = bkg_tregion_b[bkg_good_b];
	
	
	% Define bin width in seconds
	bin_width_b = 100.0;
	bkg_t_min_b = min(bkg_tfinal_b);
	bkg_t_max_b = max(bkg_tfinal_b);
	bkg_binedges_b = [bkg_t_min_b : bkg_t_max_b : bin_width_b];
	
	bkg_nbins_b = length(bkg_binedges_b) - 1;
	bkg_counts_b = Integer_Type[bkg_nbins_b];
	
	bkg_finalcounts_b = Integer_Type[bkg_nbins_b];
	for (k=0;k<bkg_nbins_b;k++) {
		temp_lowedge = bkg_binedges_b[k];
		temp_highedge = bkg_binedges_b[k+1];
	
		
		temp_indices_in_bin = where(bkg_tfinal_b >= temp_lowedge and bkg_tfinal_b < temp_highedge);
		bkg_finalcounts_b[k] = length(temp_indices_in_bin);
	}
	
	bkg_finaltimes_b = Double_Type[bkg_nbins_b];

	for (i = 0; i < bkg_nbins_b; i++) {
    	bkg_finaltimes_b[i] = 0.5 * (bkg_binedges_b[i] + bkg_binedges_b[i+1]);
	}

	xlabel("Time (s)");
	ylabel("Counts per 100s bin");
	title("Light Curve (Circular Region), pn, 0840920201, source");
	plot(bkg_finaltimes_b, bkg_finalcounts_b);
}
define save_XMM_src_a_lc() {
	variable lc = struct{time,C_counts_per_bin};
	lc.time = src_finaltimes_a;
	lc.C_counts_per_bin = src_finalcounts_a;
	fits_write_binary_table("XMM_src_a_lc.fits", "LIGHTCURVE", lc);
}
define save_XMM_bkg_a_lc() {
	variable lc = struct{time,C_counts_per_bin};
	lc.time = bkg_finaltimes_a;
	lc.C_counts_per_bin = bkg_finalcounts_a;
	fits_write_binary_table("XMM_bkg_a_lc.fits", "LIGHTCURVE", lc);
}
define save_XMM_src_b_lc() {
	variable lc = struct{time,C_counts_per_bin};
	lc.time = src_finaltimes_b;
	lc.C_counts_per_bin = src_finalcounts_b;
	fits_write_binary_table("XMM_src_b_lc.fits", "LIGHTCURVE", lc);
}
define save_XMM_bkg_b_lc() {
	variable lc = struct{time,C_counts_per_bin};
	lc.time = bkg_finaltimes_b;
	lc.C_counts_per_bin = bkg_finalcounts_b;
	fits_write_binary_table("XMM_bkg_b_lc.fits", "LIGHTCURVE", lc);
}
define XMM_lc_a() {
	delete_data(all_data);
	(src_a_t,src_a_c) = fits_read_col(NGC_DATA+"/0840920301/pn/XMM_src_a_lc.fits","time", "C_counts_per_bin");
	(bkg_a_t,bkg_a_c) = fits_read_col(NGC_DATA+"/0840920301/pn/XMM_bkg_a_lc.fits","time", "C_counts_per_bin");
	title("Source and Background, XMM-Newton, pn, 0830920301");
	plotxy(src_a_t,src_a_c; dcol=12, yrange={0,1500});
	plotxy(bkg_a_t,bkg_a_c; dcol=3, oplt=1);
}
define XMM_lc_b() {
	delete_data(all_data);
	(src_b_t,src_b_c) = fits_read_col(NGC_DATA+"/0840920201/pn/XMM_src_b_lc.fits","time", "C_counts_per_bin");
	(bkg_b_t,bkg_b_c) = fits_read_col(NGC_DATA+"/0840920201/pn/XMM_bkg_b_lc.fits","time", "C_counts_per_bin");
	title("Source and Background, XMM-Newton, pn, 0830920201");
	plotxy(src_b_t,src_b_c; dcol=12, yrange={0,1500});
	plotxy(bkg_b_t,bkg_b_c; dcol=3, oplt=1);
}
