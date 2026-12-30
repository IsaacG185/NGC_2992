% NuSTAR figures 1-32: spectra, energy bands, light curves, colours
% Split from project_code.isis. Loaded by ../ngc2992.sl

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
define NuSTAR_load_temp() { % Loads data into ISIS. Linear Axes by default for graphing.
	delete_data(all_data);
	delete_rmf([1,2,3,4]);
	delete_arf([1,2,3,4]);
	Remove_Spectrum_Gaps=1;
	
	% A1 - Data index 1; A2 - Data index 2...
	A1 = load_data(NGC_DATA+"/90501623002/event_cl2/nu90501623002_A_sr.pha"); % ADJUST
	A2 = load_data(NGC_DATA+"/90501623002/event_cl2/nu90501623002_A_sr.pha"); % ADJUST
	B1 = load_data(NGC_DATA+"/60160371002/event_cl2/nu60160371002_B_sr.pha"); % ADJUST
	B2 = load_data(NGC_DATA+"/90501623002/event_cl2/nu90501623002_B_sr.pha"); % ADJUST
	xlin; ylin;
}

define figure1() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMA");
	plot_counts({3,3}; bkg={0,-1}, dcol={8,16});
}
define figure2() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMB");
	plot_counts({4,4}; bkg={0,-1}, dcol={8,16});
}
define figure3() {
	NuSTAR_load_temp;
	xlog; ylog; title("90501623002, FPMA");
	plot_counts({1,1}; bkg={0,-1}, dcol={4,16});
}
define figure4() {
	NuSTAR_load_temp;
	xlog; ylog; title("90501623002, FPMB");
	plot_counts({2,2}; bkg={0,-1}, dcol={4,16});
}
define example1() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMA");
	plot_counts({3,3}; bkg={0,-1}, dcol={8,16}, xrange={3,10});
}
define example2() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMA");
	plot_counts({3,3}; bkg={0,-1}, dcol={8,16}, xrange={10,30});
}
define example3() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMA");
	plot_counts({3,3}; bkg={0,-1}, dcol={8,16}, xrange={30,79});
}
define counts_bin_splitting() {
	NuSTAR_load_temp;
	dA1 = get_data_counts(1);
	dB1 = get_data_counts(2);
	dA2 = get_data_counts(3);
	dB2 = get_data_counts(4);
	(dA1_kev_lo,dA1_kev_hi) = _A(dA1.bin_lo,dA1.bin_hi); % Inverts values to convert from photon wavelength to energy.
	(dB1_kev_lo,dB1_kev_hi) = _A(dB1.bin_lo,dB1.bin_hi);
	(dA2_kev_lo,dA2_kev_hi) = _A(dA2.bin_lo,dA2.bin_hi);
	(dB2_kev_lo,dB2_kev_hi) = _A(dB2.bin_lo,dB2.bin_hi);
	dA1_counts_kev = reverse(dA1.value); % d.value here returns the number of the bin, not the value of energy.
	dB1_counts_kev = reverse(dB1.value);
	dA2_counts_kev = reverse(dA2.value);
	dB2_counts_kev = reverse(dB2.value);
	dA1_cs = cumsum(dA1_counts_kev)/sum(dA1_counts_kev);
	dB1_cs = cumsum(dB1_counts_kev)/sum(dB1_counts_kev);
	dA2_cs = cumsum(dA2_counts_kev)/sum(dA2_counts_kev);
	dB2_cs = cumsum(dB2_counts_kev)/sum(dB2_counts_kev);
	dA1_idx1 = wherefirst(dA1_cs >= 0.33);
	dA1_idx2 = wherefirst(dA1_cs >= 0.66);
	dB1_idx1 = wherefirst(dB1_cs >= 0.33);
	dB1_idx2 = wherefirst(dB1_cs >= 0.66);
	dA2_idx1 = wherefirst(dA2_cs >= 0.33);
	dA2_idx2 = wherefirst(dA2_cs >= 0.66);
	dB2_idx1 = wherefirst(dB2_cs >= 0.33);
	dB2_idx2 = wherefirst(dB2_cs >= 0.66);
	vmessage("First increment A1 (PI channel):");
	print(dA1_idx1);
	vmessage("Second increment A1 (PI channel):");
	print(dA1_idx2);
	vmessage("First increment B1 (PI channel):");
	print(dB1_idx1);
	vmessage("Second increment B1 (PI channel):");
	print(dB1_idx2);
	vmessage("First increment A2 (PI channel):");
	print(dA2_idx1);
	vmessage("Second increment A2 (PI channel):");
	print(dA2_idx2);
	vmessage("First increment B2 (PI channel):");
	print(dB2_idx1);
	vmessage("Second increment B2 (PI channel):");
	print(dB2_idx2);
	vmessage("First increment A1 (keV):");
	print((dA1_kev_lo[dA1_idx1]+dA1_kev_hi[dA1_idx1])/2);
	vmessage("Second increment A1 (keV):");
	print((dA1_kev_lo[dA1_idx2]+dA1_kev_hi[dA1_idx2])/2);
	vmessage("First increment B1 (keV):");
	print((dB1_kev_lo[dB1_idx1]+dB1_kev_hi[dB1_idx1])/2);
	vmessage("Second increment B1 (keV):");
	print((dB1_kev_lo[dB1_idx2]+dB1_kev_hi[dB1_idx2])/2);
	vmessage("First increment A2 (keV):");
	print((dA2_kev_lo[dA2_idx1]+dA2_kev_hi[dA2_idx1])/2);
	vmessage("Second increment A2 (keV):");
	print((dA2_kev_lo[dA2_idx2]+dA2_kev_hi[dA2_idx2])/2);
	vmessage("First increment B2 (keV):");
	print((dB2_kev_lo[dB2_idx1]+dB2_kev_hi[dB2_idx1])/2);
	vmessage("Second increment B2 (keV):");
	print((dB2_kev_lo[dB2_idx2]+dB2_kev_hi[dB2_idx2])/2);
	vmessage("See counts_bin_splitting function in project_code.isis for derivations of these values");
}
define figure5() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMA, PI Channels 35 - 97 (3 - 5.5 keV)");
	plot_counts({3,3}; bkg={0,-1}, dcol={8,16}, xrange={3,5.5});
}
define figure6() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMA, PI Channels 98 - 187 (5.54 - 9.10 keV)");
	plot_counts({3,3}; bkg={0,-1}, dcol={8,16}, xrange={5.54,9.10});
}
define figure7() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMA, PI Channels 188 - 1909 (9.14 keV - 79 keV)");
	plot_counts({3,3}; bkg={0,-1}, dcol={8,16}, xrange={9.14,79});
}
define figure8() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMB, PI Channels 35 - 96 (3 - 5.46 keV)");
	plot_counts({4,4}; bkg={0,-1}, dcol={8,16}, xrange={3,5.46});
}
define figure9() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMB, PI Channels 97 - 185 (5.5 - 9.02 keV)");
	plot_counts({4,4}; bkg={0,-1}, dcol={8,16}, xrange={5.5,9.02});
}
define figure10() {
	NuSTAR_load_temp;
	xlog; ylog; title("60160371002, FPMB, PI Channels 186 - 1909 (9.06 - 79 keV)");
	plot_counts({4,4}; bkg={0,-1}, dcol={8,16}, xrange={9.06,79});
}
define figure11() {
	NuSTAR_load_temp;
	xlog; ylog; title("90501623002, FPMA, PI Channels 35 - 98 (3 - 5.54 keV)");
	plot_counts({1,1}; bkg={0,-1}, dcol={4,16}, xrange={3,5.54});
}
define figure12() {
	NuSTAR_load_temp;
	xlog; ylog; title("90501623002, FPMA, PI Channels 99 - 188 (5.58 - 9.14 keV)");
	plot_counts({1,1}; bkg={0,-1}, dcol={4,16}, xrange={5.58,9.14});
}
define figure13() {
	NuSTAR_load_temp;
	xlog; ylog; title("90501623002, FPMA, PI Channels 189 - 1909 (9.18 - 79 keV)");
	plot_counts({1,1}; bkg={0,-1}, dcol={4,16}, xrange={9.18,79});
}
define figure14() {
	NuSTAR_load_temp;
	xlog; ylog; title("90501623002, FPMB, PI Channels 35 - 98 (3 - 5.54 keV)");
	plot_counts({2,2}; bkg={0,-1}, dcol={4,16}, xrange={3,5.54});
}
define figure15() {
	NuSTAR_load_temp;
	xlog; ylog; title("90501623002, FPMB, PI Channels 99 - 186 (5.58 - 9.06 keV)");
	plot_counts({2,2}; bkg={0,-1}, dcol={4,16}, xrange={5.58,9.06});
}
define figure16() {
	NuSTAR_load_temp;
	xlog; ylog; title("90501623002, FPMB, PI Channels 187 - 1909 (9.10 keV - 79 keV)");
	plot_counts({2,2}; bkg={0,-1}, dcol={4,16}, xrange={9.10,79});
}
define s_c() {
	(xta,xra,xra_e) = fits_read_col(NGC_DATA+"/90501623002/event_cl2/nu_35_98_A01_sr.lc", "time", "rate", "error");
	(xtb,xrb,xrb_e) = fits_read_col(NGC_DATA+"/90501623002/event_cl2/nu_35_98_B01_sr.lc", "time", "rate", "error");
	xa = sitar_rebin_rate(xta,600,xra,xra_e;delgap);
	xb = sitar_rebin_rate(xtb,600,xrb,xrb_e;delgap, usr_bin=xa);
	xcon = struct{rate, err, time};
	xcon.rate = (xa.rate+xb.rate) / 2;
	xcon.err = sqrt(xa.err^2+xb.err^2)/2;
	xcon.time = ((xa.bin_lo+xa.bin_hi) / 2 + (xb.bin_lo+xb.bin_hi) / 2) / 2;
	(yta,yra,yra_e) = fits_read_col(NGC_DATA+"/90501623002/event_cl2/nu_99_188_A01_sr.lc", "time", "rate", "error");
	(ytb,yrb,yrb_e) = fits_read_col(NGC_DATA+"/90501623002/event_cl2/nu_99_186_B01_sr.lc", "time", "rate", "error");
	ya = sitar_rebin_rate(yta,600,yra,yra_e;delgap);
	yb = sitar_rebin_rate(ytb,600,yrb,yrb_e;delgap, usr_bin=ya);
	ycon = struct{rate,err, time};
	ycon.rate = (ya.rate+yb.rate) / 2;
	ycon.err = sqrt(ya.err^2+yb.err^2)/2;
	ycon.time = ((ya.bin_lo+ya.bin_hi) / 2 + (yb.bin_lo+yb.bin_hi) / 2) / 2;
	(zta,zra,zra_e) = fits_read_col(NGC_DATA+"/90501623002/event_cl2/nu_189_1909_A01_sr.lc", "time", "rate", "error");
	(ztb,zrb,zrb_e) = fits_read_col(NGC_DATA+"/90501623002/event_cl2/nu_187_1909_B01_sr.lc", "time", "rate", "error");
	za = sitar_rebin_rate(zta,600,zra,zra_e;delgap);
	zb = sitar_rebin_rate(ztb,600,zrb,zrb_e;delgap, usr_bin=za);
	zcon = struct{rate,err,time};
	zcon.rate = (za.rate+zb.rate) / 2;
	zcon.err = sqrt(za.err^2+zb.err^2)/2;
	zcon.time = ((za.bin_lo+za.bin_hi) / 2 + (zb.bin_lo+zb.bin_hi) / 2) / 2;
	
	% Observation 60160371002 defined below
	(b_xta,b_xra,b_xra_e) = fits_read_col(NGC_DATA+"/60160371002/event_cl2/nu_35_97_A01_sr.lc", "time", "rate", "error");
	(b_xtb,b_xrb,b_xrb_e) = fits_read_col(NGC_DATA+"/60160371002/event_cl2/nu_35_96_B01_sr.lc", "time", "rate", "error");
	b_xa = sitar_rebin_rate(b_xta,300,b_xra,b_xra_e;delgap);
	b_xb = sitar_rebin_rate(b_xtb,300,b_xrb,b_xrb_e;delgap, usr_bin=b_xa);
	b_xcon = struct{rate,err,time};
	b_xcon.rate = (b_xa.rate + b_xb.rate) / 2;
	b_xcon.err = sqrt(b_xa.err^2+b_xb.err^2)/2;
	b_xcon.time = ((b_xa.bin_lo+b_xa.bin_hi) / 2 + (b_xb.bin_lo+b_xb.bin_hi) / 2) / 2;
	(b_yta,b_yra,b_yra_e) = fits_read_col(NGC_DATA+"/60160371002/event_cl2/nu_98_187_A01_sr.lc", "time", "rate", "error");
	(b_ytb, b_yrb, b_yrb_e) = fits_read_col(NGC_DATA+"/60160371002/event_cl2/nu_97_185_B01_sr.lc", "time", "rate", "error");
	b_ya = sitar_rebin_rate(b_yta,300,b_yra,b_yra_e;delgap);
	b_yb = sitar_rebin_rate(b_ytb,300,b_yrb,b_yrb_e;delgap, usr_bin=b_ya);
	b_ycon = struct{rate,err,time};
	b_ycon.rate = (b_ya.rate + b_yb.rate) / 2;
	b_ycon.err = sqrt(b_ya.err^2+b_yb.err^2)/2;
	b_ycon.time = ((b_ya.bin_lo+b_ya.bin_hi) / 2 + (b_yb.bin_lo+b_yb.bin_hi) / 2) / 2;
	(b_zta,b_zra,b_zra_e) = fits_read_col(NGC_DATA+"/60160371002/event_cl2/nu_188_1909_A01_sr.lc", "time", "rate", "error");
	(b_ztb,b_zrb, b_zrb_e) = fits_read_col(NGC_DATA+"/60160371002/event_cl2/nu_186_1909_B01_sr.lc", "time", "rate", "error");
	b_za = sitar_rebin_rate(b_zta,300,b_zra,b_zra_e;delgap);
	b_zb = sitar_rebin_rate(b_ztb,300,b_zrb,b_zrb_e; delgap, usr_bin=b_za);
	b_zcon = struct{rate,err,time};
	b_zcon.rate = (b_za.rate+b_zb.rate) / 2;
	b_zcon.err = sqrt(b_za.err^2+b_zb.err^2)/2;
	b_zcon.time = ((b_za.bin_lo+b_za.bin_hi) / 2 + (b_zb.bin_lo+b_zb.bin_hi) / 2) / 2;
	
	% 90501623002 colors are defined below.
	cxy = struct{cons,err,time};
	cxy.cons = (xcon.rate-ycon.rate)/(xcon.rate+ycon.rate);
	cxy.err = 2/(xcon.rate + ycon.rate)^2*sqrt(ycon.rate^2*xcon.err^2+xcon.rate^2*ycon.err^2);
	cxy.time = (xcon.time+ycon.time) / 2;
	cyx = struct{cons,err,time};
	cyx.cons = (ycon.rate-xcon.rate)/(ycon.rate+xcon.rate);
	cyx.err =  2/(ycon.rate+xcon.rate)^2*sqrt(xcon.rate^2*ycon.err^2+ycon.rate^2*xcon.err^2);
	cyx.time = (ycon.time+xcon.time) / 2;
	cyz = struct{cons,err,time};
	cyz.cons = (ycon.rate-zcon.rate)/(ycon.rate+zcon.rate);
	cyz.err = 2/(ycon.rate+zcon.rate)^2*sqrt(zcon.rate^2*ycon.err^2+ycon.rate^2*zcon.err^2);
	cyz.time = (ycon.time+zcon.time) / 2;
	czy = struct{cons,err,time};
	czy.cons = (zcon.rate-ycon.rate)/(zcon.rate+ycon.rate);
	czy.err = 2/(zcon.rate+ycon.rate)^2*sqrt(ycon.rate^2*zcon.err^2+zcon.rate^2*ycon.err^2);
	czy.time = (zcon.time+ycon.time) / 2;
	cxz = struct{cons,err,time};
	cxz.cons = (xcon.rate-zcon.rate)/(xcon.rate+zcon.rate);
	cxz.err = 2/(xcon.rate+zcon.rate)^2*sqrt(zcon.rate^2*xcon.err^2+xcon.rate^2*zcon.err^2);
	cxz.time = (xcon.time+zcon.time) / 2;
	czx = struct{cons,err,time};
	czx.cons = (zcon.rate-xcon.rate)/(zcon.rate+xcon.rate);
	czx.err = 2/(zcon.rate+xcon.rate)^2*sqrt(xcon.rate^2*zcon.err^2+zcon.rate^2*xcon.err^2);
	czx.time = (zcon.time+xcon.time) / 2;
	
	% Observation 60160371002 colors
	b_cxy = struct{cons,err,time};
	b_cxy.cons = (b_xcon.rate-b_ycon.rate)/(b_xcon.rate+b_ycon.rate);
	b_cxy.err = 2/(b_xcon.rate+b_ycon.rate)^2*sqrt(b_ycon.rate^2*b_xcon.err^2+b_xcon.rate^2*b_ycon.err^2);
	b_cxy.time = (b_xcon.time+b_ycon.time) / 2;
	b_cyx = struct{cons,err,time};
	b_cyx.cons = (b_ycon.rate-b_xcon.rate)/(b_ycon.rate+b_xcon.rate);
	b_cyx.err = 2/(b_ycon.rate+b_xcon.rate)^2*sqrt(b_xcon.rate^2*b_ycon.err^2+b_ycon.rate^2*b_xcon.err^2);
	b_cyx.time = (b_ycon.time+b_xcon.time) / 2;
	b_cyz = struct{cons,err,time};
	b_cyz.cons = (b_ycon.rate-b_zcon.rate)/(b_ycon.rate+b_zcon.rate);
	b_cyz.err = 2/(b_ycon.rate+b_zcon.rate)^2*sqrt(b_zcon.rate^2*b_ycon.err^2+b_ycon.rate^2*b_zcon.err^2);
	b_cyz.time = (b_ycon.time+b_zcon.time) / 2;
	b_czy = struct{cons,err,time};
	b_czy.cons = (b_zcon.rate-b_ycon.rate)/(b_zcon.rate+b_ycon.rate);
	b_czy.err = 2/(b_zcon.rate+b_ycon.rate)^2*sqrt(b_ycon.rate^2*b_zcon.err^2+b_zcon.rate^2*b_ycon.err^2);
	b_czy.time = (b_zcon.time+b_ycon.time) / 2;
	b_cxz = struct{cons,err,time};
	b_cxz.cons = (b_xcon.rate-b_zcon.rate)/(b_xcon.rate+b_zcon.rate);
	b_cxz.err = 2/(b_xcon.rate+b_zcon.rate)^2*sqrt(b_zcon.rate^2*b_xcon.err^2+b_xcon.rate^2*b_zcon.err^2);
	b_cxz.time = (b_xcon.time+b_zcon.time) / 2;
	b_czx = struct{cons,err,time};
	b_czx.cons = (b_zcon.rate-b_xcon.rate)/(b_zcon.rate+b_xcon.rate);
	b_czx.err = 2/(b_zcon.rate+b_xcon.rate)^2*sqrt(b_xcon.rate^2*b_zcon.err^2+b_zcon.rate^2*b_xcon.err^2);
	b_czx.time = (b_zcon.time+b_xcon.time) / 2;
	
	% Good color intervals (color data that uses GTIs)
	gb_cxy_temp = wherenot(isnan(b_cxy.cons) or isinf(b_cxy.cons) or isnan(b_cxy.err) or isinf(b_cxy.err) or
isnan(b_cyz.cons) or isinf(b_cyz.cons) or isnan(b_cyz.err) or isinf(b_cyz.err) or isnan(b_cxz.cons) or isinf(b_cxz.cons) or isnan(b_cxz.err) or isinf(b_cxz.err));
	gb_cxy = struct{cons,err,time};
	gb_cxy.cons = b_cxy.cons[gb_cxy_temp];
	gb_cxy.err = b_cxy.err[gb_cxy_temp];
	gb_cxy.time = b_cxy.time[gb_cxy_temp];
	gb_cyz_temp = wherenot(isnan(b_cxy.cons) or isinf(b_cxy.cons) or isnan(b_cxy.err) or isinf(b_cxy.err) or
isnan(b_cyz.cons) or isinf(b_cyz.cons) or isnan(b_cyz.err) or isinf(b_cyz.err) or isnan(b_cxz.cons) or isinf(b_cxz.cons) or isnan(b_cxz.err) or isinf(b_cxz.err));
	gb_cyz = struct{cons,err,time};
	gb_cyz.cons = b_cyz.cons[gb_cyz_temp];
	gb_cyz.err = b_cyz.err[gb_cyz_temp];
	gb_cyz.time = b_cyz.time[gb_cyz_temp];
	gb_cxz_temp = wherenot(isnan(b_cxy.cons) or isinf(b_cxy.cons) or isnan(b_cxy.err) or isinf(b_cxy.err) or
isnan(b_cyz.cons) or isinf(b_cyz.cons) or isnan(b_cyz.err) or isinf(b_cyz.err) or isnan(b_cxz.cons) or isinf(b_cxz.cons) or isnan(b_cxz.err) or isinf(b_cxz.err));
	gb_cxz = struct{cons,err,time};
	gb_cxz.cons = b_cxz.cons[gb_cxz_temp];
	gb_cxz.err = b_cxz.err[gb_cxz_temp];
	gb_cxz.time = b_cxz.time[gb_cxz_temp];
	
	% Adjusts sizes of b_xcon, b_ycon, and b_zcon to match sizes of second observation colors to compare rates and colors and overplot both data sets to compare behavior of emissions between observations.
	
	gcolor_indices = wherenot(isnan(b_cxy.cons) or isinf(b_cxy.cons) or isnan(b_cxy.err) or isinf(b_cxy.err) or
isnan(b_cyz.cons) or isinf(b_cyz.cons) or isnan(b_cyz.err) or isinf(b_cyz.err) or isnan(b_cxz.cons) or isinf(b_cxz.cons) or isnan(b_cxz.err) or isinf(b_cxz.err));
	gb_xcon = struct{rate,err,time};
	gb_xcon.rate = b_xcon.rate[gcolor_indices];
	gb_xcon.err = b_xcon.err[gcolor_indices];
	gb_xcon.time = b_xcon.time[gcolor_indices];
	gb_ycon = struct{rate,err,time};
	gb_ycon.rate = b_ycon.rate[gcolor_indices];
	gb_ycon.err = b_ycon.err[gcolor_indices];
	gb_ycon.time = b_ycon.time[gcolor_indices];
	gb_zcon = struct{rate,err,time};
	gb_zcon.rate = b_zcon.rate[gcolor_indices];
	gb_zcon.err = b_zcon.err[gcolor_indices];
	gb_zcon.time = b_zcon.time[gcolor_indices];
	
	% Sum of all rates (for comparison in graphing);
	sum_rates = struct{rate,err};
	sum_rates.rate = xcon.rate+ycon.rate+zcon.rate;
	sum_rates.err = sqrt(xcon.err^2+ycon.err^2+zcon.err^2);
	gb_sum_rates = struct{rate,err};
	gb_sum_rates.rate = gb_xcon.rate+gb_ycon.rate+gb_zcon.rate;
	gb_sum_rates.err = sqrt(gb_xcon.err^2+gb_ycon.err^2+gb_zcon.err^2);
}
define figure17() {
	s_c;
	connect_points(0);
	xlabel("cxy"); ylabel("cyz");
	title("Colors xy vs. yz, 90501623002, FPMA and FPMB");
	plotxy(cxy.cons,cxy.err,cxy.err,cyz.cons,cyz.err,cyz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=4);
	
}
define figure18() {
	s_c;
	connect_points(0);
	xlabel("cxy"); ylabel("cxz");
	title("Colors xy vs. xz, 90501623002, FPMA and FPMB");
	plotxy(cxy.cons,cxy.err,cxy.err,cxz.cons,cxz.err,cxz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=4);
}
define figure19() {
	s_c;
	connect_points(0);
	xlabel("cyz"); ylabel("cxz");
	title("Colors yz vs. xz, 90501623002, FPMA and FPMB");
	plotxy(cyz.cons,cyz.err,cyz.err,cxz.cons,cxz.err,cxz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=4);
}
define example4() {
	s_c;
	connect_points(0);
	xlabel("b_cxy"); ylabel("b_cyz");
	title("Colors xy vs. yz, 60160371002, FPMA and FPMB");
	plotxy(b_cxy.cons,b_cxy.err,b_cxy.err,b_cyz.cons,b_cyz.err,b_cyz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=8);	
}
define example5() {
	s_c;
	connect_points(0);
	xlabel("b_cxy"); ylabel("b_cxz");
	title("Colors xy vs. xz, 60160371002, FPMA and FPMB");
	plotxy(b_cxy.cons,b_cxy.err,b_cxy.err,b_cxz.cons,b_cxz.err,b_cxz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=8);
}
define example6() {
	s_c;
	connect_points(0);
	xlabel("b_cyz"); ylabel("b_cxz");
	title("Colors yz vs. xz, 60160371002, FPMA and FPMB");
	plotxy(b_cyz.cons,b_cyz.err,b_cyz.err,b_cxz.cons,b_cxz.err,b_cxz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=8);
}
define figure20(){
	s_c;
	connect_points(0);
	xlabel("gb_cxy"); ylabel("gb_cyz");
	title("GTI Colors xy vs. yz, 60160371002, FPMA and FPMB");
	plotxy(gb_cxy.cons,gb_cxy.err,gb_cxy.err,gb_cyz.cons,gb_cyz.err,gb_cyz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=8);
}
define figure21() {
	s_c;
	connect_points(0);
	xlabel("gb_cxy"); ylabel("gb_cxz");
	title("GTI Colors xy vs. xz, 60160371002, FPMA and FPMB");
	plotxy(gb_cxy.cons,gb_cxy.err,gb_cxy.err,gb_cxz.cons,gb_cxz.err,gb_cxz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=8);
}
define figure22() {
	s_c;
	connect_points(0);
	xlabel("gb_cyz"); ylabel("gb_cxz");
	title("GTI Colors yz vs. xz, 60160371002, FPMA and FPMB");
	plotxy(gb_cyz.cons,gb_cyz.err,gb_cyz.err,gb_cxz.cons,gb_cxz.err,gb_cxz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=8);
}
define figure23() {
	s_c;
	connect_points(0);
	xlabel("con_cxy"); ylabel("con_cyz"); title("Colors of xy and yz from two observations, FPMA and FPMB");
	plotxy(cxy.cons,cxy.err,cxy.err,cyz.cons,cyz.err,cyz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=4);
	plotxy(gb_cxy.cons,gb_cxy.err,gb_cxy.err,gb_cyz.cons,gb_cyz.err,gb_cyz.err; oplt=1, dcol=8);
}
define figure24() {
	s_c;
	connect_points(0);
	xlabel("con_cxy"); ylabel("con_cxz"); title("Colors of xy and xz from two observations, FPMA and FPMB");
	plotxy(cxy.cons,cxy.err,cxy.err,cxz.cons,cxz.err,cxz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=4);
	plotxy(gb_cxy.cons,gb_cxy.err,gb_cxy.err,gb_cxz.cons,gb_cxz.err,gb_cxz.err; oplt=1, dcol=8);
}
define figure25() {	
	s_c;
	connect_points(0);
	xlabel("con_cyz"); ylabel("con_cxz"); title("Colors of yz and xz from two observations FPMA and FPMB");
	plotxy(cyz.cons,cyz.err,cyz.err,cxz.cons,cxz.err,cxz.err; xrange={-0.5,0.5}, yrange={-0.2,0.2}, dcol=4);
	plotxy(gb_cyz.cons,gb_cyz.err,gb_cyz.err,gb_cxz.cons,gb_cxz.err,gb_cxz.err; oplt=1, dcol=8);

}
define figure26() {
	s_c;
	connect_points(0);
	xlabel("time"); ylabel("con_cxy"); title("Color of xy vs. time from two observations"); 
	plotxy(cxy.time,,,cxy.cons,cxy.err,cxy.err; dcol=4, xrange={NULL,NULL},yrange={NULL,NULL});
	plotxy(gb_cxy.time,,,gb_cxy.cons,gb_cxy.err,gb_cxy.err; oplt=1, dcol=8);
}
define figure27() { 
	s_c;
	connect_points(0);
	xlabel("time"); ylabel("con_cyz"); title("Color of yz vs. time from two observations"); 
	plotxy(cyz.time,,,cyz.cons,cyz.err,cyz.err; dcol=4, xrange={NULL,NULL},yrange={NULL,NULL});
	plotxy(gb_cyz.time,,,gb_cyz.cons,gb_cyz.err,gb_cyz.err; oplt=1, dcol=8);
}
define figure28() {
	s_c;
	connect_points(0);
	xlabel("time"); ylabel("con_cxz"); title("Color of xz vs. time from two observations"); 
	plotxy(cxz.time,,,cxz.cons,cxz.err,cxz.err; dcol=4, xrange={NULL,NULL},yrange={NULL,NULL});
	plotxy(gb_cxz.time,,,gb_cxz.cons,gb_cxz.err,gb_cxz.err; oplt=1, dcol=8);
}
define figure29() { 
	s_c;
	connect_points(0);
	xlabel("Rates (xyz)"); ylabel("con_cxy"); title("Rate of three energy bands (Intensity) vs. color of xy from two observations, FPMA and FPMB");
	plotxy(sum_rates.rate,sum_rates.err,sum_rates.err,cxy.cons,cxy.err,cxy.err; xrange={0, 6}, yrange={-0.5,0.5}, decol=4, dcol=4);
	plotxy(gb_sum_rates.rate,gb_sum_rates.err,gb_sum_rates.err,gb_cxy.cons,gb_cxy.err,gb_cxy.err; oplt=1, decol=8,dcol=8);
}
define figure30() { 
	s_c;
	connect_points(0);
	xlabel("Rates (xyz)"); ylabel("con_cyz"); title("Rate of three energy bands (Intensity) vs. color of yz from two observations FPMA and FPMB");
	plotxy(sum_rates.rate,sum_rates.err,sum_rates.err,cyz.cons,cyz.err,cyz.err; xrange={0, 6}, yrange={-0.5,0.5}, decol=4, dcol=4);
	plotxy(gb_sum_rates.rate,gb_sum_rates.err,gb_sum_rates.err,gb_cyz.cons,gb_cyz.err,gb_cyz.err; oplt=1, decol=8, dcol=8);
}
define figure31() {
	s_c;
	connect_points(0);
	xlabel("Rates (xyz)"); ylabel("con_cxz"); title("Rate of three energy bands (Intensity) vs. color of xz from two observations");
	plotxy(sum_rates.rate,sum_rates.err,sum_rates.err,cxz.cons,cxz.err,cxz.err; xrange={0, 6}, yrange={-0.5,0.5}, decol=4, dcol=4);
	plotxy(gb_sum_rates.rate,gb_sum_rates.err,gb_sum_rates.err,gb_cxz.cons, gb_cxz.err,gb_cxz.err; oplt=1, decol=8,dcol=8);
}

define figure32() {
	s_c;
	connect_points(0);
	xlabel("Time (s)"); ylabel("Rates [xyz] (counts/s)"); title("Rates/Intensity of three energy bands (counts/s) vs. time (s) from two observations");
	plotxy(cxy.time,,,sum_rates.rate,sum_rates.err,sum_rates.err;yrange={1.5,5},decol=4,dcol=4);
	plotxy(gb_cxy.time,,,gb_sum_rates.rate,gb_sum_rates.err,gb_sum_rates.err; oplt=1,xrange={NULL,NULL}, yrange={1.5,5},decol=8,dcol=8);

}
