#!/bin/bash
# Run on tiberius. Read-only: reports which data files the code expects are present.
#   ./check_data.sh                 checks the default folder
#   ./check_data.sh --list          also lists everything in that folder, to send to Claude
D="${NGC2992_DATA:-/man1/gisaac/NGC_2992/Extracted_Data}"
HERE="$(cd "$(dirname "$0")" && pwd)"
ok=0; bad=0
while read -r f; do
  if [ -e "$D/$f" ]; then ok=$((ok+1)); else bad=$((bad+1)); echo "MISSING  $f"; fi
done < <(sed 's/^[[:space:]]*%.*//' "$HERE"/code/*.sl |
         grep -oE 'NGC_DATA\+"/[^" ]+\.(pha|lc|fits|FIT|ds|rmf|arf|reg)' | sed 's/^NGC_DATA+"\///' | sort -u)
echo "$ok found, $bad missing, in $D"
if [ "$1" = "--list" ]; then
  find "$D" -type f -printf '%TY-%Tm-%Td %12s  %P\n' | sort -k3 > data_listing.txt
  echo "Full listing written to data_listing.txt"
fi
