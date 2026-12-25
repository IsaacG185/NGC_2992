#!/bin/bash
# Remakes the NuSTAR products from the raw files.
# Same commands and settings as code/01_nustar_extraction.sl.
#
#   ./process_nustar.sh OBSID RAW_FOLDER OUTPUT_FOLDER
#   DRYRUN=1 ./process_nustar.sh ...   prints the commands without running them
#
# On tiberius, load the software first:
#   source /faculty/mnowak/.load_xspec_bash_34
#   export CALDB=/man1/CALDB
# Uses the region files saved in data/extracted. OUTPUT_FOLDER must be empty or new.
set -eo pipefail
OBS=$1; RAW=$2; OUT=$3
[ -n "$OUT" ] || { sed -n '2,12p' "$0"; exit 1; }
REG="$(cd "$(dirname "$0")/.." && pwd)/data/extracted/$OBS/event_cl2"

case $OBS in   # PI channel bands: each holds about a third of the counts
  60160371002) BA="35:97 98:187 188:1909"; BB="35:96 97:185 186:1909" ;;
  90501623002) BA="35:98 99:188 189:1909"; BB="35:98 99:186 187:1909" ;;
  *) echo "No energy bands recorded for $OBS"; exit 1 ;;
esac

run() { printf '+'; printf ' %q' "$@"; echo; [ -n "$DRYRUN" ] || "$@"; }

if [ -z "$DRYRUN" ]; then
  command -v nupipeline >/dev/null || { echo "HEASoft is not loaded. See the top of this script."; exit 1; }
  [ -n "$CALDB" ] || { echo "CALDB is not set. See the top of this script."; exit 1; }
  [ -d "$RAW" ] || { echo "No such folder: $RAW"; exit 1; }
  for f in fpma_src fpma_bkg fpmb_src fpmb_bkg; do [ -f "$REG/$f.reg" ] || { echo "Missing $REG/$f.reg"; exit 1; }; done
  if [ -d "$OUT" ] && [ -n "$(ls -A "$OUT")" ]; then echo "$OUT is not empty. Choose a new folder."; exit 1; fi
  mkdir -p "$OUT"; RAW=$(cd "$RAW" && pwd); OUT=$(cd "$OUT" && pwd); cd "$OUT"
fi

run nupipeline indir="$RAW" steminputs=nu$OBS outdir="$OUT/event_cl2" clobber=yes
for M in A B; do
  m=${M,,}
  COMMON=(indir="$OUT/event_cl2" outdir="$OUT/event_cl2" srcregionfile="$REG/fpm${m}_src.reg"
          bkgregionfile="$REG/fpm${m}_bkg.reg" steminputs=nu$OBS binsize=10 instrument=FPM$M clobber=yes)
  run nuproducts "${COMMON[@]}" stemout=nu${OBS}_$M bkgextract=yes
  BANDS=$BA; [ $M = B ] && BANDS=$BB
  for b in $BANDS; do
    run nuproducts "${COMMON[@]}" runmkarf=no runmkrmf=no pilow=${b%:*} pihigh=${b#*:} stemout=nu_${b/:/_}_${M}01
  done
done
echo "Finished $OBS"
