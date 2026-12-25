#!/bin/bash
# Remakes the XMM-Newton pn and RGS products from the raw ODF files.
# Same commands and settings as docs/summer_2025_writeup.txt.
#
#   ./process_xmm.sh OBSID ODF_FOLDER OUTPUT_FOLDER
#   DRYRUN=1 ./process_xmm.sh ...      prints the commands without running them
#
# On tiberius, load the software first:  setxspec 34   then   setsas
# Writes only to OUTPUT_FOLDER, which must be empty or not exist yet.
set -eo pipefail
OBS=$1; ODF=$2; OUT=$3
[ -n "$OUT" ] || { sed -n '2,10p' "$0"; exit 1; }

case $OBS in   # circles from ds9: x,y,radius in physical units
  0840920301) SRC=26621.488,27898.503,600; BKG=28525.481,25802.506,1200; TAG=A ;;
  0840920201) SRC=26627.508,27922.506,600; BKG=28595.509,25730.505,1200; TAG=B ;;
  *) echo "No source and background circles recorded for $OBS"; exit 1 ;;
esac

run() { printf '+'; printf ' %q' "$@"; echo; [ -n "$DRYRUN" ] || "$@"; }

if [ -z "$DRYRUN" ]; then
  command -v evselect >/dev/null || { echo "SAS is not loaded. Run setxspec 34, then setsas."; exit 1; }
  [ -d "$ODF" ] || { echo "No such folder: $ODF"; exit 1; }
  if [ -d "$OUT" ] && [ -n "$(ls -A "$OUT")" ]; then echo "$OUT is not empty. Choose a new folder."; exit 1; fi
  mkdir -p "$OUT/pn" "$OUT/RGS"
  ODF=$(cd "$ODF" && pwd); OUT=$(cd "$OUT" && pwd)
  cd "$OUT"
fi

# Calibration index and observation summary
export SAS_ODF=$ODF SAS_ODFPATH=$ODF
run cifbuild
export SAS_CCF=$OUT/ccf.cif
run odfingest outdir="$OUT"
if [ -z "$DRYRUN" ]; then SAS_ODF=$(ls "$OUT"/*SUM.SAS); export SAS_ODF; fi

# pn event list
[ -n "$DRYRUN" ] || cd "$OUT/pn"
run epproc
EV=EPN_ImagingEvts.ds
[ -n "$DRYRUN" ] || EV=$(ls ./*EPN*ImagingEvts.ds)
run evselect table="$EV" filtertype=expression filteredset=f_events.fits \
  expression='(PATTERN <= 4)&&(PI in [200:15000])&&#XMMEA_EP&&(FLAG==0)'

# Light curves and spectra for source and background
for R in src bkg; do
  C=$SRC; [ $R = bkg ] && C=$BKG
  run evselect table=f_events.fits filtertype=expression expression="((X,Y) in CIRCLE($C))" \
    withrateset=Y rateset=$R.lc maketimecolumn=Y timebinsize=10 makeratecolumn=yes
  run evselect table=f_events.fits filtertype=expression expression="((X,Y) in CIRCLE($C))" \
    energycolumn=PI withspectrumset=yes withspecranges=yes spectrumset=${R}_spectra.fits \
    specchannelmin=0 specchannelmax=20479 spectralbinsize=5
  run backscale spectrumset=${R}_spectra.fits badpixlocation=f_events.fits
done
run rmfgen rmfset=src_spectra.rmf spectrumset=src_spectra.fits
run arfgen arfset=src_spectra.arf spectrumset=src_spectra.fits withrmfset=yes \
  rmfset=src_spectra.rmf withbadpixcorr=yes badpixlocation=f_events.fits

# Energy-band light curves.
# KNOWN PROBLEM, kept so the summer 2025 files can be reproduced: no source circle and
# no background, so these cover the whole detector. See docs/CODE_ISSUES.md, item 3.
for B in 400:1746 1747:3378 3379:10000; do
  run evselect table=f_events.fits rateset=${TAG}_${B/:/_}.lc maketimecolumn=yes \
    makeratecolumn=yes timebinsize=100 expression="(PI in [$B])"
done

# RGS spectra and responses
[ -n "$DRYRUN" ] || cd "$OUT/RGS"
run rgsproc
for N in 1 2; do
  S=P${OBS}R${N}SRSPEC1001.FIT
  [ -n "$DRYRUN" ] || S=$(ls P${OBS}R${N}S*SRSPEC1001.FIT)
  run rgsrmfgen spectrumset="$S" rmfset=r${N}_o1_rmf.fits emin=0.4 emax=2.5 rows=4000
done
echo "Finished $OBS"
