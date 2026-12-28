# Run from the repository root. Optional arguments are testbench plusargs.
if {[runStatus] ne "nodesign"} {quit -sim}
set lib [file join [file normalize $env(TEMP)] lrsa_work_[pid]]
if {![file exists $lib]} {vlib $lib}
vlog -sv -work $lib -f filelist.f
set opts {}
for {set i 1} {[info exists $i]} {incr i} {lappend opts [set $i]}
eval vsim -t 1ns -onfinish stop -voptargs=+acc -lib $lib tb_lrsa $opts
if {![batch_mode]} {
    add wave sim:/tb_lrsa/clk sim:/tb_lrsa/rst sim:/tb_lrsa/width sim:/tb_lrsa/flow sim:/tb_lrsa/done
    add wave sim:/tb_lrsa/dut/os_complete sim:/tb_lrsa/dut/store_complete
    add wave -radix decimal sim:/tb_lrsa/dut/wire_to_array_a0 sim:/tb_lrsa/dut/wire_to_array_b0 sim:/tb_lrsa/dut/wire_to_buffer_b12
}
run -all
if {![batch_mode]} {wave zoom full}


