transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/axi_infrastructure_v1_1_0
vlib riviera/axi_vip_v1_1_23
vlib riviera/processing_system7_vip_v1_0_25
vlib riviera/xil_defaultlib
vlib riviera/proc_sys_reset_v5_0_17
vlib riviera/smartconnect_v1_0
vlib riviera/axi_register_slice_v2_1_37
vlib riviera/axi_lite_ipif_v3_1_0
vlib riviera/interrupt_control_v3_2_0
vlib riviera/axi_iic_v2_1_12
vlib riviera/dist_mem_gen_v8_0_17
vlib riviera/axi_quad_spi_v3_2_36
vlib riviera/axi_gpio_v2_0_38
vlib riviera/xlslice_v1_0_5
vlib riviera/xlconcat_v2_1_7

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap axi_infrastructure_v1_1_0 riviera/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_23 riviera/axi_vip_v1_1_23
vmap processing_system7_vip_v1_0_25 riviera/processing_system7_vip_v1_0_25
vmap xil_defaultlib riviera/xil_defaultlib
vmap proc_sys_reset_v5_0_17 riviera/proc_sys_reset_v5_0_17
vmap smartconnect_v1_0 riviera/smartconnect_v1_0
vmap axi_register_slice_v2_1_37 riviera/axi_register_slice_v2_1_37
vmap axi_lite_ipif_v3_1_0 riviera/axi_lite_ipif_v3_1_0
vmap interrupt_control_v3_2_0 riviera/interrupt_control_v3_2_0
vmap axi_iic_v2_1_12 riviera/axi_iic_v2_1_12
vmap dist_mem_gen_v8_0_17 riviera/dist_mem_gen_v8_0_17
vmap axi_quad_spi_v3_2_36 riviera/axi_quad_spi_v3_2_36
vmap axi_gpio_v2_0_38 riviera/axi_gpio_v2_0_38
vmap xlslice_v1_0_5 riviera/xlslice_v1_0_5
vmap xlconcat_v2_1_7 riviera/xlconcat_v2_1_7

vlog -work xilinx_vip  -incr "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0  -incr -v2k5 "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_23  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/4d28/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_25  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_processing_system7_0_0/sim/Coraz7_processing_system7_0_0.v" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/sim/bd_a985.v" \

vcom -work proc_sys_reset_v5_0_17 -93  -incr \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_1/sim/bd_a985_psr_aclk_0.vhd" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/0848/hdl/sc_switchboard_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_2/sim/bd_a985_arinsw_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_3/sim/bd_a985_rinsw_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_4/sim/bd_a985_awinsw_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_5/sim/bd_a985_winsw_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_6/sim/bd_a985_binsw_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_7/sim/bd_a985_aroutsw_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_8/sim/bd_a985_routsw_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_9/sim/bd_a985_awoutsw_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_10/sim/bd_a985_woutsw_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_11/sim/bd_a985_boutsw_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/sc_node_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_12/sim/bd_a985_arni_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_13/sim/bd_a985_rni_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_14/sim/bd_a985_awni_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_15/sim/bd_a985_wni_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_16/sim/bd_a985_bni_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/3d9a/hdl/sc_mmu_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_17/sim/bd_a985_s00mmu_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/7785/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_18/sim/bd_a985_s00tr_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/3051/hdl/sc_si_converter_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_19/sim/bd_a985_s00sic_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/852f/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_20/sim/bd_a985_s00a2s_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_21/sim/bd_a985_sarn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_22/sim/bd_a985_srn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_23/sim/bd_a985_sawn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_24/sim/bd_a985_swn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_25/sim/bd_a985_sbn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_26/sim/bd_a985_s01mmu_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_27/sim/bd_a985_s01tr_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_28/sim/bd_a985_s01sic_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_29/sim/bd_a985_s01a2s_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_30/sim/bd_a985_sarn_1.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_31/sim/bd_a985_srn_1.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_32/sim/bd_a985_sawn_1.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_33/sim/bd_a985_swn_1.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_34/sim/bd_a985_sbn_1.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/fca9/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_35/sim/bd_a985_m00s2a_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_36/sim/bd_a985_m00arn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_37/sim/bd_a985_m00rn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_38/sim/bd_a985_m00awn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_39/sim/bd_a985_m00wn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_40/sim/bd_a985_m00bn_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/c7d2/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_41/sim/bd_a985_m00e_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_42/sim/bd_a985_m01s2a_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_43/sim/bd_a985_m01arn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_44/sim/bd_a985_m01rn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_45/sim/bd_a985_m01awn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_46/sim/bd_a985_m01wn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_47/sim/bd_a985_m01bn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_48/sim/bd_a985_m01e_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_49/sim/bd_a985_m02s2a_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_50/sim/bd_a985_m02arn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_51/sim/bd_a985_m02rn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_52/sim/bd_a985_m02awn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_53/sim/bd_a985_m02wn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_54/sim/bd_a985_m02bn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_55/sim/bd_a985_m02e_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_56/sim/bd_a985_m03s2a_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_57/sim/bd_a985_m03arn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_58/sim/bd_a985_m03rn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_59/sim/bd_a985_m03awn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_60/sim/bd_a985_m03wn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_61/sim/bd_a985_m03bn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_62/sim/bd_a985_m03e_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_63/sim/bd_a985_m04s2a_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_64/sim/bd_a985_m04arn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_65/sim/bd_a985_m04rn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_66/sim/bd_a985_m04awn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_67/sim/bd_a985_m04wn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_68/sim/bd_a985_m04bn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_69/sim/bd_a985_m04e_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_70/sim/bd_a985_m05s2a_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_71/sim/bd_a985_m05arn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_72/sim/bd_a985_m05rn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_73/sim/bd_a985_m05awn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_74/sim/bd_a985_m05wn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_75/sim/bd_a985_m05bn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_76/sim/bd_a985_m05e_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_77/sim/bd_a985_m06s2a_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_78/sim/bd_a985_m06arn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_79/sim/bd_a985_m06rn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_80/sim/bd_a985_m06awn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_81/sim/bd_a985_m06wn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_82/sim/bd_a985_m06bn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_83/sim/bd_a985_m06e_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_84/sim/bd_a985_m07s2a_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_85/sim/bd_a985_m07arn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_86/sim/bd_a985_m07rn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_87/sim/bd_a985_m07awn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_88/sim/bd_a985_m07wn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_89/sim/bd_a985_m07bn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_90/sim/bd_a985_m07e_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_91/sim/bd_a985_m08s2a_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_92/sim/bd_a985_m08arn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_93/sim/bd_a985_m08rn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_94/sim/bd_a985_m08awn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_95/sim/bd_a985_m08wn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_96/sim/bd_a985_m08bn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_97/sim/bd_a985_m08e_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_98/sim/bd_a985_m09s2a_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_99/sim/bd_a985_m09arn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_100/sim/bd_a985_m09rn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_101/sim/bd_a985_m09awn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_102/sim/bd_a985_m09wn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_103/sim/bd_a985_m09bn_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/bd_0/ip/ip_104/sim/bd_a985_m09e_0.sv" \

vcom -work smartconnect_v1_0 -93  -incr \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/21d5/hdl/sc_ultralite_v1_0_rfs.vhd" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/21d5/hdl/sc_ultralite_v1_0_rfs.sv" \

vlog -work axi_register_slice_v2_1_37  -incr -v2k5 "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/8c55/hdl/axi_register_slice_v2_1_rfs.v" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_smartconnect_0_0/sim/Coraz7_smartconnect_0_0.sv" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/Coraz7/ip/Coraz7_proc_sys_reset_0_0/sim/Coraz7_proc_sys_reset_0_0.vhd" \

vcom -work axi_lite_ipif_v3_1_0 -93  -incr \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/de33/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work interrupt_control_v3_2_0 -93  -incr \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/e2ca/hdl/interrupt_control_v3_2_rfs.vhd" \

vcom -work axi_iic_v2_1_12 -93  -incr \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/85cf/hdl/axi_iic_v2_1_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/Coraz7/ip/Coraz7_axi_iic_0_0/sim/Coraz7_axi_iic_0_0.vhd" \

vlog -work dist_mem_gen_v8_0_17  -incr -v2k5 "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ca90/simulation/dist_mem_gen_v8_0.v" \

vcom -work axi_quad_spi_v3_2_36 -93  -incr \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f3b3/hdl/axi_quad_spi_v3_2_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/Coraz7/ip/Coraz7_axi_quad_spi_0_0/sim/Coraz7_axi_quad_spi_0_0.vhd" \

vcom -work axi_gpio_v2_0_38 -93  -incr \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/6ccd/hdl/axi_gpio_v2_0_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/Coraz7/ip/Coraz7_axi_gpio_0_0/sim/Coraz7_axi_gpio_0_0.vhd" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ipshared/1f26/hdl/PWM_AXI.sv" \
"../../../bd/Coraz7/ipshared/1f26/hdl/PWM_v2_0.sv" \
"../../../bd/Coraz7/ip/Coraz7_PWM_0_1/sim/Coraz7_PWM_0_1.sv" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/Coraz7/ip/Coraz7_axi_gpio_0_1/sim/Coraz7_axi_gpio_0_1.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/src/PmodGPIO_pmod_bridge_0_0/src/pmod_concat.v" \
"../../../bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/src/PmodGPIO_pmod_bridge_0_0/sim/PmodGPIO_pmod_bridge_0_0.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/src/PmodGPIO_axi_gpio_0_0/sim/PmodGPIO_axi_gpio_0_0.vhd" \

vlog -work xlslice_v1_0_5  -incr -v2k5 "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/src/PmodGPIO_xlslice_0_0/hdl/xlslice_v1_0_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/src/PmodGPIO_xlslice_0_0/sim/PmodGPIO_xlslice_0_0.v" \
"../../../bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/src/PmodGPIO_xlslice_0_1/sim/PmodGPIO_xlslice_0_1.v" \
"../../../bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/src/PmodGPIO_xlslice_0_2/sim/PmodGPIO_xlslice_0_2.v" \
"../../../bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/src/PmodGPIO_xlslice_t_0_0/sim/PmodGPIO_xlslice_t_0_0.v" \

vlog -work xlconcat_v2_1_7  -incr -v2k5 "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/src/PmodGPIO_xlconcat_0_0/hdl/xlconcat_v2_1_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/src/PmodGPIO_xlconcat_0_0/sim/PmodGPIO_xlconcat_0_0.v" \
"../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/deb6/src/PmodGPIO.v" \
"../../../bd/Coraz7/ip/Coraz7_PmodGPIO_0_0/sim/Coraz7_PmodGPIO_0_0.v" \
"../../../bd/Coraz7/ip/Coraz7_PmodGPIO_0_1/sim/Coraz7_PmodGPIO_0_1.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/Coraz7/ip/Coraz7_axi_gpio_0_2/sim/Coraz7_axi_gpio_0_2.vhd" \
"../../../bd/Coraz7/ip/Coraz7_axi_quad_spi_0_1/sim/Coraz7_axi_quad_spi_0_1.vhd" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/ip/Coraz7_PWM_0_2/sim/Coraz7_PWM_0_2.sv" \
"../../../bd/Coraz7/ip/Coraz7_axi_vip_0_0/sim/Coraz7_axi_vip_0_0_pkg.sv" \
"../../../bd/Coraz7/ip/Coraz7_axi_vip_0_0/sim/Coraz7_axi_vip_0_0.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/ec67/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/df05/hdl" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MasterXSA.gen/sources_1/bd/Coraz7/ipshared/00fe/hdl/verilog" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l axi_infrastructure_v1_1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 -l xil_defaultlib -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_register_slice_v2_1_37 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_iic_v2_1_12 -l dist_mem_gen_v8_0_17 -l axi_quad_spi_v3_2_36 -l axi_gpio_v2_0_38 -l xlslice_v1_0_5 -l xlconcat_v2_1_7 \
"../../../bd/Coraz7/sim/Coraz7.v" \

vlog -work xil_defaultlib \
"glbl.v"

