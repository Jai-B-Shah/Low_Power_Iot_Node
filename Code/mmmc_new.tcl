set init_mmmc_version 2

create_library_set -name max_timing \
   -timing [list ./lib/timing/slow_vdd1v0_basicCells_hvt.lib \
   ./lib/timing/slow_vdd1v2_basicCells_hvt.lib \
   ./lib/timing/slow_vdd1v0_basicCells.lib \
   ./lib/timing/slow_vdd1v0_basicCells_lvt.lib \
   ./lib/timing/slow_vdd1v2_basicCells.lib \
   ./lib/timing/slow_vdd1v2_basicCells_lvt.lib]

create_library_set -name min_timing \
   -timing [list ./lib/timing/fast_vdd1v0_basicCells_hvt.lib \
   ./lib/timing/fast_vdd1v2_basicCells_hvt.lib \
   ./lib/timing/fast_vdd1v0_basicCells.lib \
   ./lib/timing/fast_vdd1v0_basicCells_lvt.lib \
   ./lib/timing/fast_vdd1v2_basicCells.lib \
   ./lib/timing/fast_vdd1v2_basicCells_lvt.lib]

create_timing_condition -name tc_min \
   -library_set min_timing

create_timing_condition -name tc_max \
   -library_set max_timing

create_rc_corner -name rccorners \
   -cap_table ./lib/captable/cln28hpl_1p10m+alrdl_5x2yu2yz_typical.capTbl \
   -qrc_tech ./lib/qrc/gpdk045.tch

create_delay_corner -name max_delay \
   -late_timing_condition tc_max \
   -rc_corner rccorners

create_delay_corner -name min_delay \
   -early_timing_condition tc_min \
   -rc_corner rccorners

create_constraint_mode -name sdc_cons \
   -sdc_files [list ./no_upf_sdc.sdc]

create_analysis_view -name wc \
   -constraint_mode sdc_cons \
   -delay_corner max_delay

create_analysis_view -name bc \
   -constraint_mode sdc_cons \
   -delay_corner min_delay

set_analysis_view -setup wc -hold bc