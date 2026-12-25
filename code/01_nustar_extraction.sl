% nupipeline / nuproducts calls. Slow; run once per dataset
% Split from project_code.isis. Loaded by ../ngc2992.sl

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% cleaning_and_extraction_script_I

% Run in ISIS in the directory defined by dir_base below. 
% Make sure you are in this appropriate directory before running, 
% and make sure that you have a copy of the original data in this directory, 
% knowing that the original data will be modified into the extracted data. 
% The code below cleans the data and puts into directories: dir_base/dirs[i]/event_cl2 
% since we are utilizing two observations). 
% Make event_cl2 in each data directory before running, just to be safe.
define cleaning_and_extraction_script_I() {
add_to_isis_load_path(ISISSCRIPTS_DIR); % ADJUST
require("isisscripts");
dir_base = NGC_DATA; % ADJUST
dirs=["60160371002", "90501623002"];
variable i,j,ldirs=length(dirs), command;
pipeline=1;
spectra=0;
light=0;
gti_spectra=1;



if(pipeline)
{
   _for i (0,ldirs-1,1)
   {
      () =chdir(dir_base+dirs[i]);
      command="nupipeline indir="+dir_base+dirs[i]+
              "/ steminputs=nu"+dirs[i]+
              " outdir=./event_cl2 clobber=yes > pipeline_log_"+dirs[i]+".txt";
      () = system(command);
   }
}

() = chdir(dir_base);
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% cleaning_and_extraction_script_II

% The code below extracts spectra from the cleaned data processed through ds9 to separate the signal and the background images from the NuSTAR observations.
% Now, run SAOImageDS9 and extract eight separate data sets, two observation dates, 
% each with two for each focal plane module files (FPMA and FPMB on NuSTAR) extracted once for source and once for background. 
% I used nu60160371002A01_cl.evt and nu60160371002B01_cl.evt for the 60160371002 observation and nu90501623002A01_cl.evt and nu90501623002B01_cl.evt for the 90501623002 observation. 
% These are found in their respective event_cl2 directories (so /man1/gisaac/NGC_2992/Extracted_Data/Observation_ID_Here/). 
% Again, I extracted two data sets from each of these files, one for background and one for source. 
% These must be named fpma_src, fpmb_src, fpma_bkg, and fpmb_bkg, for each observation, for the code below to work. 
% For the source I used an image size of 50 arcsec, whereas for the background I used 150 arcsec. 
% Each background was taken in the first and second quadrants of the chip/event image for 90501623002 and 60160371002, respectively. 
% Ensure that scale in ds9 is set to log to clearly view the chip size. They were all saved in physical coordinates.

% The following line of code was runs any necessary files in SAOImageDs9. Keep this in mind!
% ds9 file_name_here &

% The code below splits the data from FPMA and FPMB into spectra. They are run for each observation in the event_cl2 directory. These were run in the directory of dir_base below in ISIS.

define cleaning_and_extraction_script_II() {
dir_base = NGC_DATA; % ADJUST
dirs=["60160371002", "90501623002"];
variable i,j,ldirs=length(dirs), command;
pipeline=0;
spectra=1;
light=0;
gti_spectra=0;
Rmg_OGIP_Compliance=0;

if(spectra)
{
   _for i (0,ldirs-1,1)
   {
      % FPMA
      command="nuproducts indir=./"+dirs[i]+"/event_cl2/ outdir=./"+dirs[i]+"/event_cl2/"+
              " srcregionfile=./"+dirs[i]+"/event_cl2/fpma_src.reg"+
              " bkgregionfile=./"+dirs[i]+"/event_cl2/fpma_bkg.reg"+
              " stemout=nu"+dirs[i]+"_A"+
              " steminputs=nu"+dirs[i]+
              " bkgextract=yes binsize=10"+
              " instrument=FPMA clobber=yes > spectra_log_A_"+dirs[i]+".txt";

      () = system(command);

      % FPMB
      command="nuproducts indir=./"+dirs[i]+"/event_cl2/ outdir=./"+dirs[i]+"/event_cl2/"+
              " srcregionfile=./"+dirs[i]+"/event_cl2/fpmb_src.reg"+
              " bkgregionfile=./"+dirs[i]+"/event_cl2/fpmb_bkg.reg"+
              " stemout=nu"+dirs[i]+"_B"+
              " steminputs=nu"+dirs[i]+
              " bkgextract=yes binsize=10"+
              " instrument=FPMB clobber=yes > spectra_log_B_"+dirs[i]+".txt";

      () = system(command);
   }
}

() = chdir(dir_base);
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% cleaning_and_extraction_script_III

% The next steps are located in my other document, Data Testing, marked starting from Pt.2. Do those steps first before doing these.
% Pt.3: The following code was run before running isis, and was run in the directory described below:

% The code below extracts the light curves for the given intervals for each observation split into their focal plane modules.
% According to the NuSTAR documentation, PI values can be converted to energy values via the following equation, E = Channel_Number * 0.04 + 1.6.
% From previous work (counts_bin_splitting) we deduced that our increments are:
% A1: 5.50 and 9.10 keV (converted from 97 and 187 PI)
% B1: 5.46 and 9.02 keV (converted from 96 and 185 PI)
% A2: 5.54 and 9.14 keV (converted from 98 and 188 PI)
% B2: 5.54 and 9.06 keV (converted from 98 and 186 PI)
% So, for example, A01 will need three light curves; one from 3 - 5.50 keV (or 35 - 97 PI), 5.54 - 9.10 keV (or 98 - 187 PI), and 9.14 - 79 keV (188 - 1909 PI).
% It is also useful to note that it sometimes the PI values are referred to as "channel numbers", such as in the NuSTAR manual. 
% The values have been rounded to include the full, appropriate ranges (lower bounds have been rounded down, higher values rounded up). 
% There may be overlap in the data when analyzing, but these edge cases aren't particularly significant to the analysis and give more data to look at. 
% I had to run all of the following lines of code one by one.

define cleaning_and_extraction_script_III() {
dir_base = NGC_DATA; % ADJUST
dirs=["60160371002", "90501623002"];
variable i,j,ldirs=length(dirs), command;
pipeline=0;
spectra=0;
light=1;
gti_spectra=0;
Rmf_OGIP_Compliance=0; % instructed to add by mentor


% for nu60160371002 (A1 and B1)

% FPMA (channels 35 - 97)
command="nuproducts indir="+NGC_DATA+"/60160371002/event_cl2/ outdir="+NGC_DATA+"/60160371002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/60160371002/event_cl2/fpma_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/60160371002/event_cl2/fpma_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no"+
	" steminputs=nu60160371002"+
	" pilow=35 pihigh=97"+ % According to nuproducts manual, min pi is 35 and max is 1909 for 3 keV and 79 keV, respectively.
	" stemout=nu"+"_35_97_A01"+ 
	" binsize=10"+ 
	" instrument=FPMA clobber=yes > lc_35_97_log_A_"+".txt"; % ADJUST
        
() = system(command);
      
% channels 98 - 187
command="nuproducts indir="+NGC_DATA+"/60160371002/event_cl2/ outdir="+NGC_DATA+"/60160371002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/60160371002/event_cl2/fpma_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/60160371002/event_cl2/fpma_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no "+
	" steminputs=nu60160371002"+
	" pilow=98 pihigh=187"+
	" stemout=nu"+"_98_187_A01"+
	" binsize=10"+
	" instrument=FPMA clobber=yes > lc_98_187_log_A_"+".txt";
       
() = system(command);
        
% channels 188 - 1909        
command="nuproducts indir="+NGC_DATA+"/60160371002/event_cl2/ outdir="+NGC_DATA+"/60160371002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/60160371002/event_cl2/fpma_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/60160371002/event_cl2/fpma_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no "+
	" steminputs=nu60160371002"+
	" pilow=188 pihigh=1909"+  
	" stemout=nu"+"_188_1909_A01"+
	" binsize=10"+
	" instrument=FPMA clobber=yes > lc_188_1909_log_A_"+".txt";

() = system(command);
print(command);
      
% FPMB (channels 35 - 96)
command="nuproducts indir="+NGC_DATA+"/60160371002/event_cl2/ outdir="+NGC_DATA+"/60160371002/event_cl2/"+
	" srcregionfile="+NGC_DATA+"/60160371002/event_cl2/fpmb_src.reg"+
	" bkgregionfile="+NGC_DATA+"/60160371002/event_cl2/fpmb_bkg.reg"+
	" runmkarf=no runmkrmf=no "+
	" steminputs=nu60160371002"+
	" pilow=35 pihigh=96"+
	" stemout=nu"+"_35_96_B01"+
	" binsize=10"+
	" instrument=FPMB clobber=yes > lc_35_96_log_B_"+".txt";

() = system(command);

% channels 97 - 185
command="nuproducts indir="+NGC_DATA+"/60160371002/event_cl2/  outdir="+NGC_DATA+"/60160371002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/60160371002/event_cl2/fpmb_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/60160371002/event_cl2/fpmb_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no"+
	" steminputs=nu60160371002"+
	" pilow=97 pihigh=185"+
	" stemout=nu"+"_97_185_B01"+
	" binsize=10"+
	" instrument=FPMB clobber=yes > lc_97_185_log_B_"+".txt";

() = system(command);
        
% channels 186 - 1909
command="nuproducts indir="+NGC_DATA+"/60160371002/event_cl2/ outdir="+NGC_DATA+"/60160371002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/60160371002/event_cl2/fpmb_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/60160371002/event_cl2/fpmb_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no"+
	" steminputs=nu60160371002"+
	" pilow=186 pihigh=1909"+
	" stemout=nu"+"_186_1909_B01"+
 	" binsize=10"+
	" instrument=FPMB clobber=yes > lc_186_1909_log_B_"+".txt";

() = system(command);
print(command);

% for nu90501623002 (A2 and B2)

% FPMA (channels 35 - 98)
command="nuproducts indir="+NGC_DATA+"/90501623002/event_cl2/ outdir="+NGC_DATA+"/90501623002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/90501623002/event_cl2/fpma_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/90501623002/event_cl2/fpma_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no"+
 	" steminputs=nu90501623002"+
	" pilow=35 pihigh=98"+
	" stemout=nu"+"_35_98_A01"+
	" binsize=10"+
	" instrument=FPMA clobber=yes > lc_35_98_log_A_"+".txt";
        
() = system(command);
      
% channels 99 - 188
command="nuproducts indir="+NGC_DATA+"/90501623002/event_cl2/ outdir="+NGC_DATA+"/90501623002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/90501623002/event_cl2/fpma_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/90501623002/event_cl2/fpma_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no "+
	" steminputs=nu90501623002"+
	" pilow=99 pihigh=188"+
	" stemout=nu"+"_99_188_A01"+
	" binsize=10"+
	" instrument=FPMA clobber=yes > lc_99_188_log_A_"+".txt";
       
() = system(command);
        
% channels 189 - 1909        
command="nuproducts indir="+NGC_DATA+"/90501623002/event_cl2/ outdir="+NGC_DATA+"/90501623002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/90501623002/event_cl2/fpma_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/90501623002/event_cl2/fpma_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no "+
	" steminputs=nu90501623002"+
	" pilow=189 pihigh=1909"+
	" stemout=nu"+"_189_1909_A01"+
	" binsize=10"+
	" instrument=FPMA clobber=yes > lc_189_1909_log_A_"+".txt";

() = system(command);
print(command);
      
% FPMB (channels 35 - 98)
command="nuproducts indir="+NGC_DATA+"/90501623002/event_cl2/ outdir="+NGC_DATA+"/90501623002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/90501623002/event_cl2/fpmb_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/90501623002/event_cl2/fpmb_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no "+
	" steminputs=nu90501623002"+
	" pilow=35 pihigh=98"+
	" stemout=nu"+"_35_98_B01"+
	" binsize=10"+
	" instrument=FPMB clobber=yes > lc_35_98_log_B_"+".txt";

() = system(command);

% channels 99 - 186
command="nuproducts indir="+NGC_DATA+"/90501623002/event_cl2/  outdir="+NGC_DATA+"/90501623002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/90501623002/event_cl2/fpmb_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/90501623002/event_cl2/fpmb_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no"+
	" steminputs=nu90501623002"+
	" pilow=99 pihigh=186"+
	" stemout=nu"+"_99_186_B01"+
	" binsize=10"+
	" instrument=FPMB clobber=yes > lc_99_186_log_B_"+".txt";

() = system(command);
        
% channels 187 - 1909
command="nuproducts indir="+NGC_DATA+"/90501623002/event_cl2/ outdir="+NGC_DATA+"/90501623002/event_cl2/"+ % ADJUST
	" srcregionfile="+NGC_DATA+"/90501623002/event_cl2/fpmb_src.reg"+ % ADJUST
	" bkgregionfile="+NGC_DATA+"/90501623002/event_cl2/fpmb_bkg.reg"+ % ADJUST
	" runmkarf=no runmkrmf=no"+
	" steminputs=nu90501623002"+
	" pilow=187 pihigh=1909"+
	" stemout=nu"+"_187_1909_B01"+
	" binsize=10"+
	" instrument=FPMB clobber=yes > lc_187_1909_log_B_"+".txt";

() = system(command);
print(command);

% Yes, there are better ways to write this. Sue me.
% The code should generate 12 light curves.
% The next part is located in my other document, Data Testing, marked starting at Pt.4.
}
