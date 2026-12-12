#!/usr/bin/env python3
#
# fix_lef_implants.py --
#	Filter for foundry_install.py ("filter=custom/scripts/fix_lef_implants.py"):
#	Remove the implant geometry of the VNW / VPW pins of the 9-track LEF (Magic cannot read it) and rename the BENC pins MET1 / MET2 to M1 / M2.
#
# foundry_install.py calls a filter as "<filter> <file> <file>".  The tool
# itself is one of the preparation scripts of the icsprout55-pdk sources
# (${ICS55_PDK_PATH}/scripts, exported by the Makefile).
#
import os
import subprocess
import sys

if len(sys.argv) != 3:
    print('Usage: fix_lef_implants.py <input> <output>')
    sys.exit(1)

src = os.environ.get('ICS55_PDK_PATH')
if not src:
    print('fix_lef_implants.py: ICS55_PDK_PATH is not set')
    sys.exit(1)

cmd = [sys.executable, os.path.join(src, 'scripts', 'lef_implants.py'), sys.argv[1], sys.argv[2]]
sys.exit(subprocess.call(cmd))
