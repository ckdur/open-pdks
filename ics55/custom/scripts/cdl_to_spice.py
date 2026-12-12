#!/usr/bin/env python3
#
# cdl_to_spice.py --
#	Filter for foundry_install.py ("filter=custom/scripts/cdl_to_spice.py"):
#	Convert a CDL netlist to an ngspice netlist.
#
# foundry_install.py calls a filter as "<filter> <file> <file>".  The tool
# itself is one of the preparation scripts of the icsprout55-pdk sources
# (${ICS55_PDK_PATH}/scripts, exported by the Makefile).
#
import os
import subprocess
import sys

if len(sys.argv) != 3:
    print('Usage: cdl_to_spice.py <input> <output>')
    sys.exit(1)

src = os.environ.get('ICS55_PDK_PATH')
if not src:
    print('cdl_to_spice.py: ICS55_PDK_PATH is not set')
    sys.exit(1)

cmd = [sys.executable, os.path.join(src, 'scripts', 'cdl_to_spice.py'), sys.argv[1], sys.argv[2]]
sys.exit(subprocess.call(cmd))
