#!/usr/bin/env python3
#
# fix_cdl.py --
#	Filter for foundry_install.py ("filter=custom/scripts/fix_cdl.py"):
#	Make the vendor CDL LVS ready (strip CDL annotations, dedup helper subcircuits, declare device parameters).
#
# foundry_install.py calls a filter as "<filter> <file> <file>".  The tool
# itself is one of the preparation scripts of the icsprout55-pdk sources
# (${ICS55_PDK_PATH}/scripts, exported by the Makefile).
#
import os
import subprocess
import sys

if len(sys.argv) != 3:
    print('Usage: fix_cdl.py <input> <output>')
    sys.exit(1)

src = os.environ.get('ICS55_PDK_PATH')
if not src:
    print('fix_cdl.py: ICS55_PDK_PATH is not set')
    sys.exit(1)

cmd = [sys.executable, os.path.join(src, 'scripts', 'cdl_convert.py'), sys.argv[1], sys.argv[2]]
sys.exit(subprocess.call(cmd))
