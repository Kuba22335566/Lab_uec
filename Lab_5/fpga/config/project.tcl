# Vivado project configuration file

set project_name sseg_basys3
set top_module top_basys3
set target xc7a35tcpg236-1

set xdc_files {
    constraints/top_basys3.xdc
}

set sv_files {
    ../rtl/top.sv 
    ../rtl/sseg.sv 
    ../rtl/sseg_mux.sv 
    ../rtl/hex2sseg.sv 
    ../rtl/ring_counter.sv 
    ../rtl/counter.sv
    rtl/top_basys3.sv
}