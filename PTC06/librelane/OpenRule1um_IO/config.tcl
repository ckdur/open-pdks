set current_folder [file dirname [file normalize [info script]]]

# Pad IO sites
set ::env(PAD_SITE_NAME) "IOSite"
set ::env(PAD_CORNER_SITE_NAME) "IOCorner"

# Set IO pad information
set ::env(PAD_CELLS) [dict create]
set ::env(PAD_CORNER) ""
set ::env(PAD_FILLERS) ""

# Pad bondpad information (if needed)
# The bonds are actually inside of the IO
set ::env(PAD_BONDPAD_NAME) ""
set ::env(PAD_BONDPAD_WIDTH) "10"
set ::env(PAD_BONDPAD_HEIGHT) "10"
set ::env(PAD_BONDPAD_OFFSETS) [dict create]
#dict set ::env(PAD_BONDPAD_OFFSETS) "P65_1233_PBMUX" "10.0, 10.0"
#dict set ::env(PAD_BONDPAD_OFFSETS) "P65_1233_PWE" "10.0, 10.0"
#dict set ::env(PAD_BONDPAD_OFFSETS) "P65_1233_V*" "10.0, 10.0"
#dict set ::env(PAD_BONDPAD_OFFSETS) "P65_1233_PAR*" "10.0, 10.0"

# Pad io terminals
set ::env(PAD_PLACE_IO_TERMINALS) ""

# NOTE: These ones are excluded on purpose. It damages the VDD connectivity step
set ::env(EXCLUDED_PAD_PLACE_IO_TERMINALS) ""

# Sealring offset
# NOTE: Sealring is included in the IO as well
set ::env(PAD_EDGE_SPACING) "0"

# set ::env(KLAYOUT_SEALRING_SCRIPT) "/dev/null"
