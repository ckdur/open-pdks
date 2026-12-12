#!/usr/bin/env python3
#
# lvs_netlist.py --
#	Filter for foundry_install.py ("filter=custom/scripts/lvs_netlist.py"):
#	Netgen reference netlist: inline the parametrised helper subcircuits, drop CDL device stubs, tie the 9-track well pins to the rails.
#
# foundry_install.py calls a filter as "<filter> <file> <file>".  The tool
# itself is one of the preparation scripts of the icsprout55-pdk sources
# (${ICS55_PDK_PATH}/scripts, exported by the Makefile).
#
import os
import subprocess
import sys

if len(sys.argv) != 3:
    print('Usage: lvs_netlist.py <input> <output>')
    sys.exit(1)

src = os.environ.get('ICS55_PDK_PATH')
if not src:
    print('lvs_netlist.py: ICS55_PDK_PATH is not set')
    sys.exit(1)

cmd = [sys.executable, os.path.join(src, 'scripts', 'lvs_netlist.py'), sys.argv[1], sys.argv[2], '--tie-pins', 'VNW=VDD,VPW=VSS']
sys.exit(subprocess.call(cmd))
