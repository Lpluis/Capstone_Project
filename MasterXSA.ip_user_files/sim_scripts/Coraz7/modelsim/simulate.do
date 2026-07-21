onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc"  -L xil_defaultlib -L xilinx_vip -L xpm -L axi_infrastructure_v1_1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L proc_sys_reset_v5_0_17 -L smartconnect_v1_0 -L axi_register_slice_v2_1_37 -L axi_lite_ipif_v3_1_0 -L interrupt_control_v3_2_0 -L axi_iic_v2_1_12 -L dist_mem_gen_v8_0_17 -L axi_quad_spi_v3_2_36 -L axi_gpio_v2_0_38 -L xlslice_v1_0_5 -L xlconcat_v2_1_7 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.Coraz7 xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {Coraz7.udo}

run 1000ns

quit -force
