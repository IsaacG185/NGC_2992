% Colour legend helper
% Split from project_code.isis. Loaded by ../ngc2992.sl


% Technical functions for project scripts.

define legend(){
	vmessage("NuSTAR ObID 90501623002 Data = Blue (Index 4)");
	vmessage("NuSTAR ObID 60160371002 Data = Orange (Index 8)");
	vmessage("XMM-Newton ObID 0840920301 = Purple (Index 12)");
	vmessage("XMM-Newton ObID 0840920201 = Green (Index 17)");
	vmessage("Background Data (for all observations) = Black (Index 16)");
	vmessage("Models (for all observations) = Red (Index 2)");
	vmessage("any errors with plotting colors, run pg_color");
}

vmessage(" project_code.isis loaded successfully");
vmessage(" gisaacNGC2992.sh loaded successfully.");
