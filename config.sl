% The only file to edit when paths change.
% Or leave it alone and set these environment variables before starting ISIS.

variable NGC_DATA = getenv("NGC2992_DATA");
if (NGC_DATA == NULL) NGC_DATA = "/man1/gisaac/NGC_2992/Extracted_Data";

variable ISISSCRIPTS_DIR = getenv("ISISSCRIPTS_DIR");
if (ISISSCRIPTS_DIR == NULL) ISISSCRIPTS_DIR = "/man1/PACKAGES/isisscripts/share";

% This repository's own folder. Found automatically.
variable NGC_REPO = path_dirname(__FILE__);
