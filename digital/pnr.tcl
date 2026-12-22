set P $::env(PDK)
set SC $P/libs.ref/sg13g2_stdcell
define_corners typ slow fast
read_liberty -corner typ  $SC/lib/sg13g2_stdcell_typ_1p20V_25C.lib
read_liberty -corner slow $SC/lib/sg13g2_stdcell_slow_1p08V_125C.lib
read_liberty -corner fast $SC/lib/sg13g2_stdcell_fast_1p32V_m40C.lib
read_lef $SC/lef/sg13g2_tech.lef
read_lef $SC/lef/sg13g2_stdcell.lef
read_verilog out/synth.v
link_design capsense_digital
read_sdc constraints.sdc
initialize_floorplan -die_area {0 0 62.4 49.14} -core_area {2.88 3.78 59.52 45.36} -site CoreSite
make_tracks Metal1 -x_offset 0 -x_pitch 0.48 -y_offset 0 -y_pitch 0.42
make_tracks Metal2 -x_offset 0 -x_pitch 0.48 -y_offset 0 -y_pitch 0.42
make_tracks Metal3 -x_offset 0 -x_pitch 0.48 -y_offset 0 -y_pitch 0.42
make_tracks Metal4 -x_offset 0 -x_pitch 0.48 -y_offset 0 -y_pitch 0.42
make_tracks Metal5 -x_offset 0 -x_pitch 0.48 -y_offset 0 -y_pitch 0.42
make_tracks TopMetal1 -x_offset 1.64 -x_pitch 3.28 -y_offset 1.64 -y_pitch 3.28
make_tracks TopMetal2 -x_offset 2 -x_pitch 4 -y_offset 2 -y_pitch 4
add_global_connection -net VDD -pin_pattern {^VDD$} -power
add_global_connection -net VSS -pin_pattern {^VSS$} -ground
global_connect
set_voltage_domain -name CORE -power VDD -ground VSS
define_pdn_grid -name grid -voltage_domains CORE -pins {Metal4}
add_pdn_stripe -grid grid -layer Metal1 -width 0.44 -pitch 7.56 -offset 0 -followpins
add_pdn_stripe -grid grid -layer Metal4 -width 2.0 -pitch 24.0 -offset 8.0 -spacing 2.0 -extend_to_boundary
add_pdn_connect -grid grid -layers {Metal1 Metal4}
pdngen
set_wire_rc -signal -layer Metal2
set_wire_rc -clock -layer Metal3
# inputs on the bottom edge, outputs on the top edge (they face the level shifters)
set_io_pin_constraint -region bottom:* -pin_names {clk_1mhz rst_n sample_valid trim_in[0] trim_in[1] trim_in[2] trim_in[3] trim_in[4] trim_in[5] trim_in[6] trim_in[7]}
set_io_pin_constraint -region top:* -pin_names {phi1 phi1b phit phitb phi2 phi2b cm_sample cm_sampleb trim[0] trim[1] trim[2] trim[3] trim[4] trim[5] trim[6] trim[7] trimb[0] trimb[1] trimb[2] trimb[3] trimb[4] trimb[5] trimb[6] trimb[7]}
place_pins -hor_layers Metal3 -ver_layers Metal2 -min_distance_in_tracks -min_distance 4
global_placement -density 0.70
estimate_parasitics -placement
repair_design
detailed_placement
clock_tree_synthesis -root_buf sg13g2_buf_4 -buf_list {sg13g2_buf_2 sg13g2_buf_4} -sink_clustering_enable
set_propagated_clock [all_clocks]
detailed_placement
estimate_parasitics -placement
repair_timing -hold -hold_margin 0.1
detailed_placement
check_placement -verbose
filler_placement {sg13g2_decap_8 sg13g2_decap_4 sg13g2_fill_2 sg13g2_fill_1}
global_connect
set_global_routing_layer_adjustment Metal2-Metal4 0.3
set_routing_layers -signal Metal2-Metal4 -clock Metal2-Metal4
global_route -verbose
detailed_route -output_drc reports/route_drc.rpt -bottom_routing_layer Metal2 -top_routing_layer Metal4 -verbose 1 -droute_end_iter 40
estimate_parasitics -global_routing
foreach c {typ slow fast} { puts "== corner $c"
 report_worst_slack -max; report_worst_slack -min
 report_checks -corner $c -path_delay max -format end; report_checks -corner $c -path_delay min -format end }
report_tns; report_check_types -max_slew -max_cap -violators
report_design_area
report_power -corner typ
write_def out/capsense_digital.def
write_verilog out/capsense_digital.pnl.v -include_pwr_gnd
write_verilog out/capsense_digital.nl.v
write_abstract_lef out/capsense_digital.lef
write_db out/capsense_digital.odb
exit
