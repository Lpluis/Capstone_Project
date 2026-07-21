// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
//
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
//
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
//
// DO NOT MODIFY THIS FILE.

// MODULE VLNV: amd.com:blockdesign:Coraz7:1.0

`timescale 1ps / 1ps

`include "vivado_interfaces.svh"

module Coraz7_sv (
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_cas_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_cke,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_ck_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_ck_p,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_cs_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_reset_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_odt,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_ras_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_we_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [2:0] DDR_ba,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [14:0] DDR_addr,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [3:0] DDR_dm,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [31:0] DDR_dq,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [3:0] DDR_dqs_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [3:0] DDR_dqs_p,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [53:0] FIXED_IO_mio,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire FIXED_IO_ddr_vrn,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire FIXED_IO_ddr_vrp,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire FIXED_IO_ps_srstb,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire FIXED_IO_ps_clk,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire FIXED_IO_ps_porb,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [1:0] btns_2bits_tri_i,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire shield_i2c_scl_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_i2c_scl_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_i2c_scl_t,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire shield_i2c_sda_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_i2c_sda_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_i2c_sda_t,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire shield_spi_io0_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_spi_io0_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_spi_io0_t,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire shield_spi_io1_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_spi_io1_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_spi_io1_t,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire shield_spi_sck_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_spi_sck_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_spi_sck_t,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] shield_spi_ss_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] shield_spi_ss_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire shield_spi_ss_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] rgb_leds_tri_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [11:0] shield_h_tri_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [11:0] shield_h_tri_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [11:0] shield_h_tri_t,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [3:0] shield_l_tri_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] shield_l_tri_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] shield_l_tri_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin1_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire ja_pin7_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin2_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire ja_pin8_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin3_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire ja_pin9_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin10_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin4_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire ja_pin3_i,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire ja_pin4_i,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire ja_pin1_i,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire ja_pin2_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin10_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin8_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin9_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin4_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin9_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire ja_pin10_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin7_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin1_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin2_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin7_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin3_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire ja_pin8_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin1_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire jb_pin7_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin2_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire jb_pin8_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin3_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire jb_pin9_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin10_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin4_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire jb_pin3_i,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire jb_pin4_i,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire jb_pin1_i,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire jb_pin2_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin10_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin8_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin9_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin4_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin9_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire jb_pin10_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin7_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin1_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin2_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin7_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin3_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire jb_pin8_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [2:0] ss_o_0,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire sck_o_0,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire io1_i_0,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire io0_o_0,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] pwm_l,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] pwm_h,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire FCLK_CLK0,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] peripheral_aresetn
);

  Coraz7 inst (
    .DDR_cas_n(DDR_cas_n),
    .DDR_cke(DDR_cke),
    .DDR_ck_n(DDR_ck_n),
    .DDR_ck_p(DDR_ck_p),
    .DDR_cs_n(DDR_cs_n),
    .DDR_reset_n(DDR_reset_n),
    .DDR_odt(DDR_odt),
    .DDR_ras_n(DDR_ras_n),
    .DDR_we_n(DDR_we_n),
    .DDR_ba(DDR_ba),
    .DDR_addr(DDR_addr),
    .DDR_dm(DDR_dm),
    .DDR_dq(DDR_dq),
    .DDR_dqs_n(DDR_dqs_n),
    .DDR_dqs_p(DDR_dqs_p),
    .FIXED_IO_mio(FIXED_IO_mio),
    .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn),
    .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
    .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),
    .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
    .FIXED_IO_ps_porb(FIXED_IO_ps_porb),
    .btns_2bits_tri_i(btns_2bits_tri_i),
    .shield_i2c_scl_i(shield_i2c_scl_i),
    .shield_i2c_scl_o(shield_i2c_scl_o),
    .shield_i2c_scl_t(shield_i2c_scl_t),
    .shield_i2c_sda_i(shield_i2c_sda_i),
    .shield_i2c_sda_o(shield_i2c_sda_o),
    .shield_i2c_sda_t(shield_i2c_sda_t),
    .shield_spi_io0_i(shield_spi_io0_i),
    .shield_spi_io0_o(shield_spi_io0_o),
    .shield_spi_io0_t(shield_spi_io0_t),
    .shield_spi_io1_i(shield_spi_io1_i),
    .shield_spi_io1_o(shield_spi_io1_o),
    .shield_spi_io1_t(shield_spi_io1_t),
    .shield_spi_sck_i(shield_spi_sck_i),
    .shield_spi_sck_o(shield_spi_sck_o),
    .shield_spi_sck_t(shield_spi_sck_t),
    .shield_spi_ss_i(shield_spi_ss_i),
    .shield_spi_ss_o(shield_spi_ss_o),
    .shield_spi_ss_t(shield_spi_ss_t),
    .rgb_leds_tri_o(rgb_leds_tri_o),
    .shield_h_tri_i(shield_h_tri_i),
    .shield_h_tri_o(shield_h_tri_o),
    .shield_h_tri_t(shield_h_tri_t),
    .shield_l_tri_i(shield_l_tri_i),
    .shield_l_tri_o(shield_l_tri_o),
    .shield_l_tri_t(shield_l_tri_t),
    .ja_pin1_o(ja_pin1_o),
    .ja_pin7_i(ja_pin7_i),
    .ja_pin2_o(ja_pin2_o),
    .ja_pin8_i(ja_pin8_i),
    .ja_pin3_o(ja_pin3_o),
    .ja_pin9_i(ja_pin9_i),
    .ja_pin10_o(ja_pin10_o),
    .ja_pin4_o(ja_pin4_o),
    .ja_pin3_i(ja_pin3_i),
    .ja_pin4_i(ja_pin4_i),
    .ja_pin1_i(ja_pin1_i),
    .ja_pin2_i(ja_pin2_i),
    .ja_pin10_t(ja_pin10_t),
    .ja_pin8_t(ja_pin8_t),
    .ja_pin9_t(ja_pin9_t),
    .ja_pin4_t(ja_pin4_t),
    .ja_pin9_o(ja_pin9_o),
    .ja_pin10_i(ja_pin10_i),
    .ja_pin7_t(ja_pin7_t),
    .ja_pin1_t(ja_pin1_t),
    .ja_pin2_t(ja_pin2_t),
    .ja_pin7_o(ja_pin7_o),
    .ja_pin3_t(ja_pin3_t),
    .ja_pin8_o(ja_pin8_o),
    .jb_pin1_o(jb_pin1_o),
    .jb_pin7_i(jb_pin7_i),
    .jb_pin2_o(jb_pin2_o),
    .jb_pin8_i(jb_pin8_i),
    .jb_pin3_o(jb_pin3_o),
    .jb_pin9_i(jb_pin9_i),
    .jb_pin10_o(jb_pin10_o),
    .jb_pin4_o(jb_pin4_o),
    .jb_pin3_i(jb_pin3_i),
    .jb_pin4_i(jb_pin4_i),
    .jb_pin1_i(jb_pin1_i),
    .jb_pin2_i(jb_pin2_i),
    .jb_pin10_t(jb_pin10_t),
    .jb_pin8_t(jb_pin8_t),
    .jb_pin9_t(jb_pin9_t),
    .jb_pin4_t(jb_pin4_t),
    .jb_pin9_o(jb_pin9_o),
    .jb_pin10_i(jb_pin10_i),
    .jb_pin7_t(jb_pin7_t),
    .jb_pin1_t(jb_pin1_t),
    .jb_pin2_t(jb_pin2_t),
    .jb_pin7_o(jb_pin7_o),
    .jb_pin3_t(jb_pin3_t),
    .jb_pin8_o(jb_pin8_o),
    .ss_o_0(ss_o_0),
    .sck_o_0(sck_o_0),
    .io1_i_0(io1_i_0),
    .io0_o_0(io0_o_0),
    .pwm_l(pwm_l),
    .pwm_h(pwm_h),
    .FCLK_CLK0(FCLK_CLK0),
    .peripheral_aresetn(peripheral_aresetn)
  );

endmodule
