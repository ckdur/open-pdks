#!/usr/bin/env python3
#
# lvs_netlist_plain.py --
#	Filter for foundry_install.py ("filter=custom/scripts/lvs_netlist_plain.py"):
#	netgen reference netlist of the generated libraries (no well pins to tie).
#
import os
import subprocess
import sys

if len(sys.argv) != 3:
    print('Usage: lvs_netlist_plain.py <input> <output>')
    sys.exit(1)

src = os.environ.get('ICS55_PDK_PATH')
if not src:
    print('lvs_netlist_plain.py: ICS55_PDK_PATH is not set')
    sys.exit(1)

sys.exit(subprocess.call([sys.executable, os.path.join(src, 'scripts', 'lvs_netlist.py'), sys.argv[1], sys.argv[2]]))
