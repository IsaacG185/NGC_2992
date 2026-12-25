% XMM figures 33-41: energy bands, colours, extrema selection
% Split from project_code.isis. Loaded by ../ngc2992.sl

variable A,B,A_rmf,A_arf,B_rmf,B_arf;
variable dA,dB,dA_kev_lo,dA_kev_hi,dB_kev_lo,dB_kev_hi,dA_counts_kev;
variable dB_counts_kev,dA_cs,dB_cs,dA_idx1,dA_idx2,dB_idx1,dB_idx2;
define XMM_counts_bin_splitting() {
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	A = load_data(NGC_DATA+"/0840920301/pn/src_spectra.fits"); % ADJUST
	B = load_data(NGC_DATA+"/0840920201/pn/src_spectra.fits"); % ADJUST
	A_rmf = load_rmf(NGC_DATA+"/0840920301/pn/src_spectra.rmf");
	A_arf = load_arf(NGC_DATA+"/0840920301/pn/src_spectra.arf");
	B_rmf = load_rmf(NGC_DATA+"/0840920201/pn/src_spectra.rmf");
	B_arf = load_arf(NGC_DATA+"/0840920201/pn/src_spectra.arf");
	assign_rmf(A_rmf,1);
	assign_arf(A_arf,1);
	assign_rmf(B_rmf,2);
	assign_arf(B_arf,2);
	dA = get_data_counts(1);
	dB = get_data_counts(2);
	(dA_kev_lo,dA_kev_hi) = _A(dA.bin_lo,dA.bin_hi); % Inverts values to convert from photon wavelength to energy.
	(dB_kev_lo,dB_kev_hi) = _A(dB.bin_lo,dB.bin_hi);
	dA_counts_kev = reverse(dA.value); % d.value here returns the number of the bin, not the value of energy.
	dB_counts_kev = reverse(dB.value);
	dA_cs = cumsum(dA_counts_kev)/sum(dA_counts_kev);
	dB_cs = cumsum(dB_counts_kev)/sum(dB_counts_kev);
	dA_idx1 = wherefirst(dA_cs >= 0.33);
	dA_idx2 = wherefirst(dA_cs >= 0.66);
	dB_idx1 = wherefirst(dB_cs >= 0.33);
	dB_idx2 = wherefirst(dB_cs >= 0.66);
	vmessage("First increment A (Channel Number):");
	print(dA_idx1);
	vmessage("Second increment A (Channel Number):");
	print(dA_idx2);
	vmessage("First increment B (Channel Number):");
	print(dB_idx1);
	vmessage("Second increment B (Channel Number):");
	print(dB_idx2);
	vmessage("First increment A (keV):");
	print((dA_kev_lo[dA_idx1]+dA_kev_hi[dA_idx1])/2);
	vmessage("Second increment A (keV):");
	print((dA_kev_lo[dA_idx2]+dA_kev_hi[dA_idx2])/2);
	vmessage("First increment B (keV):");
	print((dB_kev_lo[dB_idx1]+dB_kev_hi[dB_idx1])/2);
	vmessage("Second increment B (keV):");
	print((dB_kev_lo[dB_idx2]+dB_kev_hi[dB_idx2])/2);
	% The relation between energy value and PI channel is as follows:
	% Energy = 1000 * PI
	vmessage(" First increment A (PI Channel)");
	print(((dA_kev_lo[dA_idx1]+dA_kev_hi[dA_idx1]) / 2) * 1000);
	vmessage(" Second increment A (PI Channel)");
	print(((dA_kev_lo[dA_idx2]+dA_kev_hi[dA_idx2]) / 2) * 1000);
	vmessage(" First increment B (PI Channel)");
	print(((dB_kev_lo[dB_idx1]+dB_kev_hi[dB_idx1]) / 2) * 1000);
	vmessage(" Second increment B (PI Channel)");
	print(((dB_kev_lo[dB_idx2]+dB_kev_hi[dB_idx2]) / 2) * 1000);
	
	vmessage("See XMM_counts_bin_splitting function in project_code.isis for derivations of these values");
}
variable bin_size = 100;
variable A_cxy,A_cxz,A_cyz,B_cxy,B_cxz,B_cyz;
define XMM_s_c() { 

	(xta,xra,xra_e) = fits_read_col(NGC_DATA+"/0840920301/pn/A_400_1746.lc", "time", "rate", "error");
	(xtb,xrb,xrb_e) = fits_read_col(NGC_DATA+"/0840920201/pn/B_400_1746.lc", "time", "rate", "error");
	xa = sitar_rebin_rate(xta,bin_size,xra,xra_e;delgap);
	xb = sitar_rebin_rate(xtb,bin_size,xrb,xrb_e;delgap);
	
	(yta,yra,yra_e) = fits_read_col(NGC_DATA+"/0840920301/pn/A_1747_3378.lc", "time", "rate", "error");
	(ytb,yrb,yrb_e) = fits_read_col(NGC_DATA+"/0840920201/pn/B_1747_3378.lc", "time", "rate", "error");
	ya = sitar_rebin_rate(yta,bin_size,yra,yra_e;delgap);
	yb = sitar_rebin_rate(ytb,bin_size,yrb,yrb_e;delgap);
	
	(zta,zra,zra_e) = fits_read_col(NGC_DATA+"/0840920301/pn/A_3379_10000.lc", "time", "rate", "error");
	(ztb,zrb,zrb_e) = fits_read_col(NGC_DATA+"/0840920201/pn/B_3379_10000.lc", "time", "rate", "error");
	za = sitar_rebin_rate(zta,bin_size,zra,zra_e;delgap);
	zb = sitar_rebin_rate(ztb,bin_size,zrb,zrb_e;delgap);
	
	A_cxy = struct{rate,err,time};
	A_cxy.rate = (xa.rate-ya.rate)/(xa.rate+ya.rate);
	A_cxy.err = 2/(xa.rate+ya.rate)^2*(ya.rate^2*xa.err^2+xa.rate^2*ya.err^2)^1/2;
	A_cxy.time = ((xa.bin_lo+xa.bin_hi)/2 + (ya.bin_lo+ya.bin_hi)/2) / 2;
	
	A_cxz = struct{rate,err,time};
	A_cxz.rate = (xa.rate-za.rate)/(xa.rate+za.rate);
	A_cxz.err = 2/(xa.rate+za.rate)^2*(za.rate^2*xa.err^2+xa.rate^2*za.err^2)^1/2;
	A_cxz.time = ((xa.bin_lo+xa.bin_hi)/2 + (za.bin_lo+za.bin_hi)/2) / 2;
	
	A_cyz = struct{rate,err,time};
	A_cyz.rate = (ya.rate-za.rate)/(ya.rate+za.rate);
	A_cyz.err = 2/(ya.rate+za.rate)^2*(za.rate^2*ya.err^2+ya.rate^2*za.err^2)^1/2;
	A_cyz.time = ((ya.bin_lo+ya.bin_hi)/2 + (za.bin_lo+za.bin_hi)/2) / 2;
	
	B_cxy = struct{rate,err,time};
	B_cxy.rate = (xb.rate-yb.rate)/(xb.rate+yb.rate);
	B_cxy.err = 2/(xb.rate+yb.rate)^2*(yb.rate^2*xb.err^2+xb.rate^2*yb.err^2)^1/2;
	B_cxy.time = ((xb.bin_lo+xb.bin_hi)/2 + (yb.bin_lo+yb.bin_hi)/2) / 2;
	
	B_cxz = struct{rate,err,time};
	B_cxz.rate = (xb.rate-zb.rate)/(xb.rate+zb.rate);
	B_cxz.err = 2/(xb.rate+zb.rate)^2*(zb.rate^2*xb.err^2+xb.rate^2*zb.err^2)^1/2;
	B_cxz.time = ((xb.bin_lo+xb.bin_hi)/2 + (zb.bin_lo+zb.bin_hi)/2) / 2;
	
	B_cyz = struct{rate,err,time};
	B_cyz.rate = (yb.rate-zb.rate)/(yb.rate+zb.rate);
	B_cyz.err = 2/(yb.rate+zb.rate)^2*(zb.rate^2*yb.err^2+yb.rate^2*zb.err^2)^1/2;
	B_cyz.time = ((yb.bin_lo+yb.bin_hi)/2 + (zb.bin_lo+zb.bin_hi)/2) / 2;
	
	% Cleaning indices
	gAtemp = wherenot(isnan(A_cxy.rate) or isinf(A_cxy.rate) or isnan(A_cxy.err) or isinf(A_cxy.err) or
isnan(A_cyz.rate) or isinf(A_cyz.rate) or isnan(A_cyz.err) or isinf(A_cyz.err) or isnan(A_cxz.rate) or isinf(A_cxz.rate) or isnan(A_cxz.err) or isinf(A_cxz.err));

	gA_cxy = struct{rate,err,time};
	gA_cxy.rate = A_cxy.rate[gAtemp];
	gA_cxy.err = A_cxy.err[gAtemp];
	gA_cxy.time = A_cxy.time[gAtemp];
	
	gA_cxz = struct{rate,err,time};
	gA_cxz.rate = A_cxz.rate[gAtemp];
	gA_cxz.err = A_cxz.err[gAtemp];
	gA_cxz.time = A_cxz.time[gAtemp];
	
	gA_cyz = struct{rate,err,time};
	gA_cyz.rate = A_cyz.rate[gAtemp];
	gA_cyz.err = A_cyz.err[gAtemp];
	gA_cyz.time = A_cyz.time[gAtemp];
	
	gBtemp = wherenot(isnan(B_cxy.rate) or isinf(B_cxy.rate) or isnan(B_cxy.err) or isinf(B_cxy.err) or
isnan(B_cyz.rate) or isinf(B_cyz.rate) or isnan(B_cyz.err) or isinf(B_cyz.err) or isnan(B_cxz.rate) or isinf(B_cxz.rate) or isnan(B_cxz.err) or isinf(B_cxz.err));

	gB_cxy = struct{rate,err,time};
	gB_cxy.rate = B_cxy.rate[gBtemp];
	gB_cxy.err = B_cxy.err[gBtemp];
	gB_cxy.time = B_cxy.time[gBtemp];
	
	gB_cxz = struct{rate,err,time};
	gB_cxz.rate = B_cxz.rate[gBtemp];
	gB_cxz.err = B_cxz.err[gBtemp];
	gB_cxz.time = B_cxz.time[gBtemp];
	
	gB_cyz = struct{rate,err,time};
	gB_cyz.rate = B_cyz.rate[gBtemp];
	gB_cyz.err = B_cyz.err[gBtemp];
	gB_cyz.time = B_cyz.time[gBtemp];
	
	% Intensities

	gxa = struct{rate,time,err};
	gxa.rate = xa.rate[gAtemp];
	gxa.time = (xa.bin_lo[gAtemp] + xa.bin_hi[gAtemp]) / 2;
	gxa.err = xa.err[gAtemp];
	
	gya = struct{rate,time,err};
	gya.rate = ya.rate[gAtemp];
	gya.time = (ya.bin_lo[gAtemp] + ya.bin_hi[gAtemp]) / 2;
	gya.err = ya.err[gAtemp];
	
	gza = struct{rate,time,err};
	gza.rate = za.rate[gAtemp];
	gza.time = (za.bin_lo[gAtemp] + za.bin_hi[gAtemp]) / 2;
	gza.err = za.err[gAtemp];
	
	gxb = struct{rate,time,err};
	gxb.rate = xb.rate[gBtemp];
	gxb.time = (xb.bin_lo[gBtemp] + xb.bin_hi[gBtemp]) / 2;
	gxb.err = xb.err[gBtemp];
	
	gyb = struct{rate,time,err};
	gyb.rate = yb.rate[gBtemp];
	gyb.time = (yb.bin_lo[gBtemp] + yb.bin_hi[gBtemp]) / 2;
	gyb.err = yb.err[gBtemp];
	
	gzb = struct{rate,time,err};
	gzb.rate = zb.rate[gBtemp];
	gzb.time = (zb.bin_lo[gBtemp] + zb.bin_hi[gBtemp]) / 2;
	gzb.err = zb.err[gBtemp];
	
	A_intensity = struct{rate, err};
	A_intensity.rate = gxa.rate+gya.rate+gza.rate;
	A_intensity.err = sqrt(gxa.err^2+gya.err^2+gza.err^2);
	B_intensity = struct{rate, err};
	B_intensity.rate = gxb.rate+gyb.rate+gzb.rate;
	B_intensity.err = sqrt(gxb.err^2+gyb.err^2+gzb.err^2);
	
}
define figure33() {
	XMM_s_c;
	connect_points(0);
	xlabel("cxy"); ylabel("cyz"); title("XMM Colors xy vs yz from both observations");
	plotxy(gA_cxy.rate,gA_cxy.err,gA_cxy.err,gA_cyz.rate,gA_cyz.err,gA_cyz.err; dcol=4,xrange={-0.2,0.2},yrange={-0.4,0.2});
	plotxy(gB_cxy.rate,gB_cxy.err,gB_cxy.err,gB_cyz.rate,gB_cyz.err,gB_cyz.err; dcol=8,oplt=1);
}
define figure34() {
	XMM_s_c;
	connect_points(0);
	xlabel("cxy"); ylabel("cxz"); title("XMM Colors xy vs xz from both observations");
	plotxy(gA_cxy.rate,gA_cxy.err,gA_cxy.err,gA_cxz.rate,gA_cxz.err,gA_cxz.err; dcol=4,xrange={-0.2,0.2},yrange={-0.5,0.2});
	plotxy(gB_cxy.rate,gB_cxy.err,gB_cxy.err,gB_cxz.rate,gB_cxz.err,gB_cxz.err; dcol=8,oplt=1);
}
define figure35() {
	XMM_s_c;
	connect_points(0);
	xlabel("cyz"); ylabel("cxz"); title("XMM Colors yz vs xz from both observations");
	plotxy(gA_cyz.rate,gA_cyz.err,gA_cyz.err,gA_cxz.rate,gA_cxz.err,gA_cxz.err; dcol=4,xrange={-0.4,0.2},yrange={-0.5,0.2});
	plotxy(gB_cyz.rate,gB_cyz.err,gB_cyz.err,gB_cxz.rate,gB_cxz.err,gB_cxz.err; dcol=8,oplt=1);
}
define figure36() {
	XMM_s_c;
	connect_points(0);
	xlabel("Intensity of Rates (xyz)"); ylabel("cxy"); title("Intensity (xyz) vs. Colors of xy for both XMM observations");
	plotxy(A_intensity.rate,A_intensity.err,A_intensity.err,gA_cxy.rate,gA_cxy.err,gA_cxy.err; dcol=4,xrange={5,30},yrange={-0.2,0.2});
	plotxy(B_intensity.rate,B_intensity.err,B_intensity.err,gB_cxy.rate,gB_cxy.err,gB_cxy.err; dcol=8,oplt=1);
	
}
define figure37() {
	XMM_s_c;
	connect_points(0);
	xlabel("Intensity of Rates (xyz)"); ylabel("cyz"); title("Intensity (xyz) vs. Colors of yz for both XMM observations");
	plotxy(A_intensity.rate,A_intensity.err,A_intensity.err,gA_cyz.rate,gA_cyz.err,gA_cyz.err; dcol=4,xrange={5,30},yrange={-0.4,0.2});
	plotxy(B_intensity.rate,B_intensity.err,B_intensity.err,gB_cyz.rate,gB_cyz.err,gB_cyz.err; dcol=8,oplt=1);
	
}
define figure38() {
	XMM_s_c;
	connect_points(0);
	xlabel("Intensity of Rates (xyz)"); ylabel("cxz"); title("Intensity (xyz) vs. Colors of xz for both XMM observations");
	plotxy(A_intensity.rate,A_intensity.err,A_intensity.err,gA_cxz.rate,gA_cxz.err,gA_cxz.err; dcol=4,xrange={5,30},yrange={-0.3,0.2});
	plotxy(B_intensity.rate,B_intensity.err,B_intensity.err,gB_cxz.rate,gB_cxz.err,gB_cxz.err; dcol=8,oplt=1);
	
}
define sort_array_ascending(arr) {
    variable n = length(arr);
    variable sorted = arr[*];  % make a copy to avoid modifying original

    variable i, j, min_idx, temp;

    for (i = 0; i < n - 1; i++) {
        min_idx = i;
        for (j = i + 1; j < n; j++) {
            if (sorted[j] < sorted[min_idx]) {
                min_idx = j;
            }
        }
        % Swap elements
        if (min_idx != i) {
            temp = sorted[i];
            sorted[i] = sorted[min_idx];
            sorted[min_idx] = temp;
        }
    }

    return sorted;
}
define extrema_finding() {
	% Intensity (xyz) vs. Colors of xz, figure35, focusing on A (301)
	% First region: cxz from 0.0357 to 0.134, I from 7.19 to 13.5
	% Second region: cxz from -0.143 to -0.0336 , I from 7.08 to 13.8
	XMM_s_c;
	r_one = struct{index,index_time};
	r_one.index = where(gA_cxy.rate >= 0.0357 & gA_cxy.rate <= 0.134 & A_intensity.rate >= 7.19 & A_intensity.rate <= 13.5);
	r_one.index_time = gA_cxy.time[r_one.index];
	r_one_sorted_times = sort_array_ascending(r_one.index_time);
	
	r_two = struct{index,index_time};
	r_two.index = where(gA_cxy.rate >= -0.143 & gA_cxy.rate <= -0.0336 & A_intensity.rate >= 7.08 & A_intensity.rate <= 13.8);
	r_two.index_time = gA_cxy.time[r_two.index];
	r_two_sorted_times = sort_array_ascending(r_two.index_time);
}
define figure39() {
	XMM_s_c;
	extrema_finding;
	connect_points(0);
	xlabel("Intensity of Rates (xyz)"); ylabel("cxy"); title("Intensity (xyz) vs. Colors of xz for both XMM observations, two extrema");
	plotxy(A_intensity.rate[r_one.index],A_intensity.err[r_one.index],A_intensity.err[r_one.index],gA_cxy.rate[r_one.index],gA_cxy.err[r_one.index],gA_cxy.err[r_one.index]; dcol=4,xrange={5,30},yrange={-0.2,0.2});
	 % plotxy(B_intensity.rate[r_one.index],B_intensity.err[r_one.index],B_intensity.err[r_one.index],gB_cxy.rate[r_one.index],gB_cxy.err[r_one.index],gB_cxy.err[r_one.index]; dcol=8,xrange={5,30},yrange={-0.2,0.2}, oplt=1);
	vmessage(" call r_one_sorted_times and r_two_sorted_times for GTIs");
	vmessage(" save time intervals for extrema in current directory using save_extrema_finding");
}
define figure40() {
	XMM_s_c;
	extrema_finding;
	connect_points(0);
	xlabel("Intensity of Rates (xyz)"); ylabel("cxy"); title("Intensity (xyz) vs. Colors of xz for both XMM observations, two extrema");
	plotxy(A_intensity.rate[r_two.index],A_intensity.err[r_two.index],A_intensity.err[r_two.index],gA_cxy.rate[r_two.index],gA_cxy.err[r_two.index],gA_cxy.err[r_two.index]; dcol=4,xrange={5,30},yrange={-0.2,0.2}, oplt=1);
	 % plotxy(B_intensity.rate[r_two.index],B_intensity.err[r_two.index],B_intensity.err[r_two.index],gB_cxy.rate[r_two.index],gB_cxy.err[r_two.index],gB_cxy.err[r_two.index]; dcol=8,xrange={5,30},yrange={-0.2,0.2}, oplt=1);
	vmessage(" call r_one_sorted_times and r_two_sorted_times for GTIs");
	vmessage(" save time intervals for extrema in current directory using save_extrema_finding");
}
define figure41() {
	XMM_s_c;
	extrema_finding;
	connect_points(0);
	xlabel("Intensity of Rates (xyz)"); ylabel("cxy"); title("Intensity (xyz) vs. Colors of xz for both XMM observations, two extrema");
	plotxy(A_intensity.rate[r_one.index],A_intensity.err[r_one.index],A_intensity.err[r_one.index],gA_cxy.rate[r_one.index],gA_cxy.err[r_one.index],gA_cxy.err[r_one.index]; dcol=4,xrange={5,30},yrange={-0.2,0.2});
	plotxy(A_intensity.rate[r_two.index],A_intensity.err[r_two.index],A_intensity.err[r_two.index],gA_cxy.rate[r_two.index],gA_cxy.err[r_two.index],gA_cxy.err[r_two.index]; dcol=4,xrange={5,30},yrange={-0.2,0.2}, oplt=1);
	 % plotxy(B_intensity.rate[r_one.index],B_intensity.err[r_one.index],B_intensity.err[r_one.index],gB_cxy.rate[r_one.index],gB_cxy.err[r_one.index],gB_cxy.err[r_one.index]; dcol=8,xrange={5,30},yrange={-0.2,0.2}, oplt=1);
	 % plotxy(B_intensity.rate[r_two.index],B_intensity.err[r_two.index],B_intensity.err[r_two.index],gB_cxy.rate[r_two.index],gB_cxy.err[r_two.index],gB_cxy.err[r_two.index]; dcol=8,xrange={5,30},yrange={-0.2,0.2}, oplt=1);
	vmessage(" call r_one_sorted_times and r_two_sorted_times for GTIs");
	vmessage(" save time intervals for extrema in current directory using save_extrema_finding");
}
variable n1,n2,r_one_save,r_two_save,l,m;
define save_extrema_finding() {
	extrema_finding;

	% Allocate arrays for start/stop times
	variable n1 = (length(r_one_sorted_times) / 2);
	variable n2 = (length(r_two_sorted_times) / 2);

	variable r_one_save = struct{START, STOP};
	r_one_save.START = Double_Type[n1];
	r_one_save.STOP = Double_Type[n1];

	variable r_two_save = struct{START, STOP};
	r_two_save.START = Double_Type[n2];
	r_two_save.STOP = Double_Type[n2];

	% Fill r_one_save arrays
	variable l = 0;
	while (l < n1) {
		r_one_save.START[l] = r_one_sorted_times[2*l];
		r_one_save.STOP[l]  = r_one_sorted_times[2*l + 1];
		l++;
	}

	% Fill r_two_save arrays
	m = 0;
	while (m < n2) {
		r_two_save.START[m] = r_two_sorted_times[2*m];
		r_two_save.STOP[m]  = r_two_sorted_times[2*m + 1];
		m++;
	}

	% Write GTI files
	fits_write_binary_table("r_one_times.fits", "STDGTI", r_one_save);
	fits_write_binary_table("r_two_times.fits", "STDGTI", r_two_save);
}
