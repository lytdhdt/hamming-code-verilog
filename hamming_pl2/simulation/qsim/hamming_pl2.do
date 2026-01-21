onerror {quit -f}
vlib work
vlog -work work hamming_pl2.vo
vlog -work work hamming_pl2.vt
vsim -novopt -c -t 1ps -L cycloneive_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.hamming_top_vlg_vec_tst
vcd file -direction hamming_pl2.msim.vcd
vcd add -internal hamming_top_vlg_vec_tst/*
vcd add -internal hamming_top_vlg_vec_tst/i1/*
add wave /*
run -all
