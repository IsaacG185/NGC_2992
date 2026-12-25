#!/bin/bash
# Run on tiberius. Copies the small files that cannot be recreated into this repository.
# Only reads the data folder. Writes to results/ and reproduce/provenance/.
D="${NGC2992_DATA:-/man1/gisaac/NGC_2992/Extracted_Data}"
REPO="$(cd "$(dirname "$0")/.." && pwd)"; P="$REPO/reproduce/provenance"
[ -d "$D" ] || { echo "Data folder not found: $D"; exit 1; }
mkdir -p "$P" "$REPO/results"

# Saved fits
for f in NuSTAR_modeling XMM_Modeling; do
  [ -d "$D/$f" ] && cp -a "$D/$f" "$REPO/results/" && echo "Saved fits: $f"
done
# ccf.cif records exactly which XMM calibration files were used
for o in 0840920301 0840920201; do
  [ -f "$D/$o/ODF/ccf.cif" ] && cp -p "$D/$o/ODF/ccf.cif" "$P/ccf_$o.cif" && echo "Calibration list: $o"
done
# Processing logs, if any were kept
( cd "$D" && find . -maxdepth 4 -name "*log*.txt" -size -20M -exec cp -p --parents -t "$P" {} + )
# List of every raw and processed file, to check a fresh copy against
R="$(dirname "$D")/Original_Data"
[ -d "$R" ] && ( cd "$R" && find . -type f -printf '%s %P\n' | sort -k2 ) > "$P/raw_file_list.txt"
( cd "$D" && find . -type f -printf '%s %P\n' | sort -k2 ) > "$P/processed_file_list.txt"
# Software installed on this machine
{ date; uname -sr; ls -d /man1/PACKAGES/heasoft* /man1/PACKAGES/xmmsas/xmmsas* /man1/PACKAGES/isis* 2>/dev/null
  echo; echo "Setup files available:"; ls /faculty/mnowak/.load_xspec_bash_* 2>/dev/null; } > "$P/software.txt"
du -sh "$P" "$REPO/results"
BIG=$(find "$P" "$REPO/results" -type f -size +90M)
[ -z "$BIG" ] && echo "SAVED OK" || { echo "Too big for GitHub:"; echo "$BIG"; }
