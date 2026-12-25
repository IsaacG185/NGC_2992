#!/bin/bash
# Replaces gisaacNGC2992.sh. Run on tiberius:  ./start_isis.sh
source /faculty/mnowak/.load_xspec_bash_34          # Dr. Nowak's HEASoft/ISIS setup
export CALDB=/man1/CALDB
export CALDBINIT=/man1/CALDB/software/tools/caldbinit.sh
echo " CALDB: $CALDB"
isis -g "$(cd "$(dirname "$0")" && pwd)/ngc2992.sl"
