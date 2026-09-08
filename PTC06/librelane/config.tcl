# icsprout55/libs.tech/librelane/config.tcl

set ::env(PROCESS) 1000 ; # Chunky boi
set ::env(DEF_UNITS_PER_MICRON) 1000

# Only one standard cell library
set ::env(STD_CELL_LIBRARY) "OpenRule1um_StdCell"

# TODO: Assigning a name, but this really doesn't exist
set ::env(PAD_CELL_LIBRARY) "OpenRule1um_IO"

# Power/ground pins
set ::env(VDD_NET) "VDD"
set ::env(GND_NET) "VSS"
set ::env(VDD_PIN) "VDD"
set ::env(GND_PIN) "VSS"

# Technology LEF.
set ::env(TECH_LEFS) [list \
    "nom_*" "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/tech.lef" \
]

# Timing corners (IPVT). Corner names match the bring-up configuration exactly.
set ::env(DEFAULT_CORNER) "TT_5p0v_27c"
set ::env(TIMING_VIOLATION_CORNERS) "*"
set ::env(STA_CORNERS) [list \
    "TT_5p0v_27c" \
    "TT_3p8v_125c" \
    "TT_6p2v_m40c" \
]

# Routing layers
set ::env(RT_MIN_LAYER) "ML1"
set ::env(RT_MAX_LAYER) "ML3"

# IO pin layers (tech.yml: metal_layers.hor-layer/ver-layer)
set ::env(IO_PIN_H_LAYER) "ML3"
set ::env(IO_PIN_V_LAYER) "ML2"

# Global routing layer adjustments, one value per routing layer in the tech
set ::env(GRT_LAYER_ADJUSTMENTS) [list 0 0 0]

# Primary GDSII stream-out tool.
set ::env(PRIMARY_GDSII_STREAMOUT_TOOL) "klayout"

# ----------------------------------------------------------------------------
# Signoff tool collateral NOT shipped with this PDK.
# ... but we will do our best!
# ----------------------------------------------------------------------------
## magic setup
set ::env(MAGICRC) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/magic/PTC06.magicrc"
set ::env(MAGIC_TECH) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/magic/PTC06.tech"
set ::env(MAGIC_PDK_SETUP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/magic/PTC06.tcl"

# Klayout setup
set ::env(KLAYOUT_TECH) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/tech/tech.lyt"
set ::env(KLAYOUT_PROPERTIES) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/tech/OpenRule1um.lyp"
set ::env(KLAYOUT_DEF_LAYER_MAP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/layermap"
set ::env(KLAYOUT_DRC_RUNSET) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/tech/drc/drc.lydrc"
set ::env(KLAYOUT_DRC_OPTIONS) [dict create densityRules 0 ]
set ::env(KLAYOUT_LVS_SCRIPT) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/tech/lvs/lvs.lylvs"
set ::env(KLAYOUT_LVS_OPTIONS) [dict create run_mode deep ]

set ::env(NETGEN_SETUP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/netgen/PTC06.tcl"
    
# TODO: This RCX file is a fairy. Doesn't exist. Replace it with the actual one.
set ::env(RCX_RULESETS) [list \
    "nom_*" "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/$::env(STD_CELL_LIBRARY)/rcx.rules" \
]

set scl_dir "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(STD_CELL_LIBRARY)"
set io_dir "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(PAD_CELL_LIBRARY)"

# SCL-specific power/ground pins
set ::env(SCL_POWER_PINS) [list "VDD"]
set ::env(SCL_GROUND_PINS) [list "VSS"]

# --- Views ------------------------------------------------------------------
# The bring-up configuration used the "_ecos" cell LEF with the plain
# (non-ecos) tech LEF; keep that proven combination.

# Standard cells
set ::env(CELL_LEFS) [list "$scl_dir/lef/$::env(STD_CELL_LIBRARY).lef"]
set ::env(CELL_GDS) [list "$scl_dir/gds/$::env(STD_CELL_LIBRARY).gds"]
set ::env(CELL_VERILOG_MODELS) [list "$scl_dir/verilog/$::env(STD_CELL_LIBRARY).v"]
set ::env(CELL_SPICE_MODELS) [list "$scl_dir/spice/$::env(STD_CELL_LIBRARY).sp"]
set ::env(CELL_CDLS) [list "$scl_dir/cdl/$::env(STD_CELL_LIBRARY).cdl"]

set ::env(PAD_LEFS) "$io_dir/lef/$::env(PAD_CELL_LIBRARY).lef"
set ::env(PAD_GDS) "$io_dir/gds/$::env(PAD_CELL_LIBRARY).gds"
set ::env(PAD_VERILOG_MODELS) "$io_dir/verilog/$::env(PAD_CELL_LIBRARY).v"
set ::env(PAD_SPICE_MODELS) "$io_dir/cdl/$::env(PAD_CELL_LIBRARY).cdl"
set ::env(PAD_CDLS) "$io_dir/cdl/$::env(PAD_CELL_LIBRARY).cdl"

# --- Timing libraries (tech.yml: sta.libs) ------------------------------------
# Exactly one entry must match DEFAULT_CORNER (TT_5p0v_27c).
# Also, we only include one lib file for the standard cells.
# TODO: Add the IO lib files whenever they are ready
set ::env(LIB) [dict create]
dict set ::env(LIB) "TT_5p0v_27c" "\
    $scl_dir/liberty/$::env(STD_CELL_LIBRARY)_TT_5p0v_27c.lib\
"
dict set ::env(LIB) "TT_3p8v_125c" "\
    $scl_dir/liberty/$::env(STD_CELL_LIBRARY)_TT_3p8v_125c.lib\
"
dict set ::env(LIB) "TT_6p2v_m40c" "\
    $scl_dir/liberty/$::env(STD_CELL_LIBRARY)_TT_6p2v_m40c.lib\
"

# --- Excluded cells ------------------------------------------------------------
# No exclusions. /dev/null satisfies the required-Path check and reads empty.
set ::env(SYNTH_EXCLUDED_CELL_FILE) "/dev/null"
set ::env(PNR_EXCLUDED_CELL_FILE) "/dev/null"

# --- Tracks -----------------------------------------------------------------------
# Explicit track grid (pitch/offset from the tech LEF), copied from the
# bring-up configuration.
set ::env(FP_TRACKS_INFO) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/$::env(STD_CELL_LIBRARY)/tracks.info"

# directions (MET4 VERTICAL, MET5 HORIZONTAL).
set ::env(PDN_MULTILAYER) 1
set ::env(PDN_RAIL_LAYER) "ML1"
set ::env(PDN_RAIL_OFFSET) 0.0

set ::env(PDN_VERTICAL_LAYER) "ML2"
set ::env(PDN_HORIZONTAL_LAYER) "ML3"

set ::env(PDN_VWIDTH) 4.0
set ::env(PDN_VSPACING) 1.0
set ::env(PDN_VPITCH) 16
set ::env(PDN_VOFFSET) 1.0

set ::env(PDN_HWIDTH) 4.0
set ::env(PDN_HSPACING) 1.0
set ::env(PDN_HPITCH) 16
set ::env(PDN_HOFFSET) 1.0

# PDN core ring (disabled; parameters kept from the bring-up configuration).
set ::env(PDN_CORE_RING) 0
set ::env(PDN_CORE_RING_VWIDTH) 4.0
set ::env(PDN_CORE_RING_HWIDTH) 4.0
set ::env(PDN_CORE_RING_VSPACING) 1
set ::env(PDN_CORE_RING_HSPACING) 1
set ::env(PDN_CORE_RING_VOFFSET) 10
set ::env(PDN_CORE_RING_HOFFSET) 10

# PDN Macro blockages list
set ::env(MACRO_BLOCKAGES_LAYER) "ML1 ML2 ML3"

# TODO: LAYERS_RC and VIAS_R are not defined!
