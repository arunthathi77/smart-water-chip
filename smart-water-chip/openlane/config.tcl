# OpenLane Configuration for Smart Water Chip

# Design Name
set ::env(DESIGN_NAME) "smart_water_chip"

# Source Files
set ::env(VERILOG_FILES) "\
    $::env(DESIGN_DIR)/../../src/top_module.vhdl \
    $::env(DESIGN_DIR)/../../src/uart_tx.vhdl"

# Clock Constraints
set ::env(CLOCK_PORT) "clk"
set ::env(CLOCK_PERIOD) "20.0" ;# 50 MHz

# Die Area (microns): {x1 y1 x2 y2}
set ::env(DIE_AREA) "0 0 2000 2000"

# Core Area (microns)
set ::env(CORE_AREA) "50 50 1950 1950"

# Placement density
set ::env(PL_TARGET_DENSITY) 0.65
