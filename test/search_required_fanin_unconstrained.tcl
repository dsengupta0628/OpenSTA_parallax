# Arrivals at nand0/ZN change in the same update that disconnects its
# only endpoint. The fanin requireds of nand0/ZN must be updated
# (slacks INF, same as a full update).
read_liberty ../examples/nangate45_typ.lib.gz
read_verilog search_required_fanin_unconstrained.v
link_design search_required_fanin_unconstrained
create_clock -name clk -period 1 [get_ports clk]
set_propagated_clock [all_clocks]
set_input_delay 0 -clock clk [get_ports in1]

proc report_pin_slacks {} {
  foreach pin {nand0/ZN nand0/A1 ff_in0/Q} {
    set p [get_pins $pin]
    puts "$pin [get_property $p slack_max] [get_property $p slack_min]"
  }
}

report_pin_slacks
# nand0/ZN keeps its tag group.
replace_cell buf_b BUF_X1
disconnect_pin n_out ff_out/D
report_pin_slacks

connect_pin n_out ff_out/D
report_pin_slacks
# nand0/ZN gets a new tag group.
disconnect_pin n_b nand0/A2
connect_pin in1 nand0/A2
disconnect_pin n_out ff_out/D
report_pin_slacks
