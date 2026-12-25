% Shared variables
% Split from project_code.isis. Loaded by ../ngc2992.sl

% Isaac Gutierrez, '28

% Init. commands
add_to_isis_load_path(ISISSCRIPTS_DIR);
require("isisscripts");
require("vwhere");

% Variables
variable A1,B1,A2,B2,dA1,dB1,dA2,dB2,dA1_kev_lo,dA1_kev_hi,dB1_kev_lo,dB1_kev_hi,dA2_kev_lo,dA2_kev_hi;
variable dB2_kev_lo,dB2_kev_hi,dA1_counts_kev,dB1_counts_kev,dA2_counts_kev,dB2_counts_kev;
variable dA1_cs,dB1_cs,dA2_cs,dB2_cs,dA1_idx1,dA1_idx2,dB1_idx1,dB1_idx2,dA2_idx1,dA2_idx2;
variable dB2_idx1,dB2_idx2;
variable xta,xra,xra_e,xtb,xrb,xrb_e,xa,xb,xcon,yta,yra,yra_e,ytb,yrb,yrb_e,ya,yb,ycon,zta,zra,zra_e,ztb,zrb,zrb_e,zcon;
variable za,zb,con,cxy,cyx,cyz,czy,cxz,czx,b_xta,b_xra,b_xra_e,b_xtb,b_xrb,b_xrb_e,b_xa,b_xb,b_xcon,b_yta,b_yra;
variable b_yra_e,b_ytb,b_yrb,b_yrb_e,b_ya,b_yb,b_ycon,b_zta,b_zra,b_zra_e,b_ztb,b_zrb,b_zrb_e,b_za,b_zb,b_zcon;
variable b_cxy,b_cyx,b_cyz,b_czy,b_cxz,b_czx,gb_cxy_temp,gb_cxy,gb_cyz_temp,gb_cyz,gb_cxz_temp,gb_cxz;
variable gcolor_indices,g_xcon,g_ycon,g_zcon,gb_xcon,gb_ycon,gb_zcon,sum_rates,gb_sum_rates;

variable bin_width_a,bin_width_b,temp_lowedge,temp_highedge,temp_indices_in_bin,i,k,lc;

variable src_t_a,src_x_a,src_y_a,src_gti_start_a,src_gti_stop_a;
variable src_x0_a,src_y0_a,src_r_a,src_region_a,src_tregion_a;
variable src_good_a,src_w_a,src_tfinal_a,src_finaltimes_a;
variable src_t_min_a,src_t_max_a, src_binedges_a, src_nbins_a, src_counts_a,src_finalcounts_a;

variable bkg_t_a,bkg_x_a,bkg_y_a,bkg_gti_start_a,bkg_gti_stop_a;
variable bkg_x0_a,bkg_y0_a,bkg_r_a,bkg_region_a,bkg_tregion_a,bkg_good_a;
variable bkg_w_a,bkg_tfinal_a,bkg_t_min_a,bkg_t_max_a,bkg_binedges_a;
variable bkg_nbins_a,bkg_counts_a,bkg_finalcounts_a,bkg_finaltimes_a;

variable src_t_b,src_x_b,src_y_b,src_gti_start_b,src_gti_stop_b;
variable src_x0_b,src_y0_b,src_r_b,src_region_b,src_tregion_b,src_good_b;
variable src_w_b,src_tfinal_b,src_t_min_b,src_t_max_b,src_binedges_b;
variable src_nbins_b,src_counts_b,src_finalcounts_b,src_finaltimes_b;

variable bkg_t_b,bkg_x_b,bkg_y_b,bkg_gti_start_b,bkg_gti_stop_b;
variable bkg_x0_b,bkg_y0_b,bkg_r_b,bkg_region_b,bkg_tregion_b,bkg_good_b;
variable bkg_w_b,bkg_tfinal_b,bkg_t_min_b,bkg_t_max_b,bkg_binedges_b;
variable bkg_nbins_b,bkg_counts_b,bkg_finalcounts_b,bkg_finaltimes_b;

variable gAtemp,gA_cxy,gA_cxz,gA_cyz,gBtemp,gB_cxy,gB_cxz,gB_cyz;
variable A_intensity,B_intensity;
variable gxa,gya,gza,gxb,gyb,gzb;
variable r_one,r_one_sorted_times,r_two,r_two_sorted_times;

variable src_a_t,src_a_c,bkg_a_t,bkg_a_c,src_b_t,src_b_c,src_b_t;
variable bkg_b_t,bkg_b_c,B_rmf,B_arf;
variable dir_base,dirs,pipeline,spectra,light,gti_spectra,Rmg_OGIP_Compliance;
