//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
//Date        : Tue Jul 21 14:05:04 2026
//Host        : LuisDesktop running 64-bit major release  (build 9200)
//Command     : generate_target Coraz7_wrapper.bd
//Design      : Coraz7_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module Coraz7_wrapper
   (DDR_addr,
    DDR_ba,
    DDR_cas_n,
    DDR_ck_n,
    DDR_ck_p,
    DDR_cke,
    DDR_cs_n,
    DDR_dm,
    DDR_dq,
    DDR_dqs_n,
    DDR_dqs_p,
    DDR_odt,
    DDR_ras_n,
    DDR_reset_n,
    DDR_we_n,
    FCLK_CLK0,
    FIXED_IO_ddr_vrn,
    FIXED_IO_ddr_vrp,
    FIXED_IO_mio,
    FIXED_IO_ps_clk,
    FIXED_IO_ps_porb,
    FIXED_IO_ps_srstb,
    btns_2bits_tri_i,
    io0_o_0,
    io1_i_0,
    ja_pin10_io,
    ja_pin1_io,
    ja_pin2_io,
    ja_pin3_io,
    ja_pin4_io,
    ja_pin7_io,
    ja_pin8_io,
    ja_pin9_io,
    jb_pin10_io,
    jb_pin1_io,
    jb_pin2_io,
    jb_pin3_io,
    jb_pin4_io,
    jb_pin7_io,
    jb_pin8_io,
    jb_pin9_io,
    peripheral_aresetn,
    pwm_h,
    pwm_l,
    rgb_leds_tri_o,
    sck_o_0,
    shield_h_tri_io,
    shield_i2c_scl_io,
    shield_i2c_sda_io,
    shield_l_tri_io,
    shield_spi_io0_io,
    shield_spi_io1_io,
    shield_spi_sck_io,
    shield_spi_ss_io,
    ss_o_0);
  inout [14:0]DDR_addr;
  inout [2:0]DDR_ba;
  inout DDR_cas_n;
  inout DDR_ck_n;
  inout DDR_ck_p;
  inout DDR_cke;
  inout DDR_cs_n;
  inout [3:0]DDR_dm;
  inout [31:0]DDR_dq;
  inout [3:0]DDR_dqs_n;
  inout [3:0]DDR_dqs_p;
  inout DDR_odt;
  inout DDR_ras_n;
  inout DDR_reset_n;
  inout DDR_we_n;
  output FCLK_CLK0;
  inout FIXED_IO_ddr_vrn;
  inout FIXED_IO_ddr_vrp;
  inout [53:0]FIXED_IO_mio;
  inout FIXED_IO_ps_clk;
  inout FIXED_IO_ps_porb;
  inout FIXED_IO_ps_srstb;
  input [1:0]btns_2bits_tri_i;
  output io0_o_0;
  input io1_i_0;
  inout ja_pin10_io;
  inout ja_pin1_io;
  inout ja_pin2_io;
  inout ja_pin3_io;
  inout ja_pin4_io;
  inout ja_pin7_io;
  inout ja_pin8_io;
  inout ja_pin9_io;
  inout jb_pin10_io;
  inout jb_pin1_io;
  inout jb_pin2_io;
  inout jb_pin3_io;
  inout jb_pin4_io;
  inout jb_pin7_io;
  inout jb_pin8_io;
  inout jb_pin9_io;
  output [0:0]peripheral_aresetn;
  output [3:0]pwm_h;
  output [3:0]pwm_l;
  output [5:0]rgb_leds_tri_o;
  output sck_o_0;
  inout [11:0]shield_h_tri_io;
  inout shield_i2c_scl_io;
  inout shield_i2c_sda_io;
  inout [3:0]shield_l_tri_io;
  inout shield_spi_io0_io;
  inout shield_spi_io1_io;
  inout shield_spi_sck_io;
  inout [0:0]shield_spi_ss_io;
  output [2:0]ss_o_0;

  wire [14:0]DDR_addr;
  wire [2:0]DDR_ba;
  wire DDR_cas_n;
  wire DDR_ck_n;
  wire DDR_ck_p;
  wire DDR_cke;
  wire DDR_cs_n;
  wire [3:0]DDR_dm;
  wire [31:0]DDR_dq;
  wire [3:0]DDR_dqs_n;
  wire [3:0]DDR_dqs_p;
  wire DDR_odt;
  wire DDR_ras_n;
  wire DDR_reset_n;
  wire DDR_we_n;
  wire FCLK_CLK0;
  wire FIXED_IO_ddr_vrn;
  wire FIXED_IO_ddr_vrp;
  wire [53:0]FIXED_IO_mio;
  wire FIXED_IO_ps_clk;
  wire FIXED_IO_ps_porb;
  wire FIXED_IO_ps_srstb;
  wire [1:0]btns_2bits_tri_i;
  wire io0_o_0;
  wire io1_i_0;
  wire ja_pin10_i;
  wire ja_pin10_io;
  wire ja_pin10_o;
  wire ja_pin10_t;
  wire ja_pin1_i;
  wire ja_pin1_io;
  wire ja_pin1_o;
  wire ja_pin1_t;
  wire ja_pin2_i;
  wire ja_pin2_io;
  wire ja_pin2_o;
  wire ja_pin2_t;
  wire ja_pin3_i;
  wire ja_pin3_io;
  wire ja_pin3_o;
  wire ja_pin3_t;
  wire ja_pin4_i;
  wire ja_pin4_io;
  wire ja_pin4_o;
  wire ja_pin4_t;
  wire ja_pin7_i;
  wire ja_pin7_io;
  wire ja_pin7_o;
  wire ja_pin7_t;
  wire ja_pin8_i;
  wire ja_pin8_io;
  wire ja_pin8_o;
  wire ja_pin8_t;
  wire ja_pin9_i;
  wire ja_pin9_io;
  wire ja_pin9_o;
  wire ja_pin9_t;
  wire jb_pin10_i;
  wire jb_pin10_io;
  wire jb_pin10_o;
  wire jb_pin10_t;
  wire jb_pin1_i;
  wire jb_pin1_io;
  wire jb_pin1_o;
  wire jb_pin1_t;
  wire jb_pin2_i;
  wire jb_pin2_io;
  wire jb_pin2_o;
  wire jb_pin2_t;
  wire jb_pin3_i;
  wire jb_pin3_io;
  wire jb_pin3_o;
  wire jb_pin3_t;
  wire jb_pin4_i;
  wire jb_pin4_io;
  wire jb_pin4_o;
  wire jb_pin4_t;
  wire jb_pin7_i;
  wire jb_pin7_io;
  wire jb_pin7_o;
  wire jb_pin7_t;
  wire jb_pin8_i;
  wire jb_pin8_io;
  wire jb_pin8_o;
  wire jb_pin8_t;
  wire jb_pin9_i;
  wire jb_pin9_io;
  wire jb_pin9_o;
  wire jb_pin9_t;
  wire [0:0]peripheral_aresetn;
  wire [3:0]pwm_h;
  wire [3:0]pwm_l;
  wire [5:0]rgb_leds_tri_o;
  wire sck_o_0;
  wire [0:0]shield_h_tri_i_0;
  wire [1:1]shield_h_tri_i_1;
  wire [10:10]shield_h_tri_i_10;
  wire [11:11]shield_h_tri_i_11;
  wire [2:2]shield_h_tri_i_2;
  wire [3:3]shield_h_tri_i_3;
  wire [4:4]shield_h_tri_i_4;
  wire [5:5]shield_h_tri_i_5;
  wire [6:6]shield_h_tri_i_6;
  wire [7:7]shield_h_tri_i_7;
  wire [8:8]shield_h_tri_i_8;
  wire [9:9]shield_h_tri_i_9;
  wire [0:0]shield_h_tri_io_0;
  wire [1:1]shield_h_tri_io_1;
  wire [10:10]shield_h_tri_io_10;
  wire [11:11]shield_h_tri_io_11;
  wire [2:2]shield_h_tri_io_2;
  wire [3:3]shield_h_tri_io_3;
  wire [4:4]shield_h_tri_io_4;
  wire [5:5]shield_h_tri_io_5;
  wire [6:6]shield_h_tri_io_6;
  wire [7:7]shield_h_tri_io_7;
  wire [8:8]shield_h_tri_io_8;
  wire [9:9]shield_h_tri_io_9;
  wire [0:0]shield_h_tri_o_0;
  wire [1:1]shield_h_tri_o_1;
  wire [10:10]shield_h_tri_o_10;
  wire [11:11]shield_h_tri_o_11;
  wire [2:2]shield_h_tri_o_2;
  wire [3:3]shield_h_tri_o_3;
  wire [4:4]shield_h_tri_o_4;
  wire [5:5]shield_h_tri_o_5;
  wire [6:6]shield_h_tri_o_6;
  wire [7:7]shield_h_tri_o_7;
  wire [8:8]shield_h_tri_o_8;
  wire [9:9]shield_h_tri_o_9;
  wire [0:0]shield_h_tri_t_0;
  wire [1:1]shield_h_tri_t_1;
  wire [10:10]shield_h_tri_t_10;
  wire [11:11]shield_h_tri_t_11;
  wire [2:2]shield_h_tri_t_2;
  wire [3:3]shield_h_tri_t_3;
  wire [4:4]shield_h_tri_t_4;
  wire [5:5]shield_h_tri_t_5;
  wire [6:6]shield_h_tri_t_6;
  wire [7:7]shield_h_tri_t_7;
  wire [8:8]shield_h_tri_t_8;
  wire [9:9]shield_h_tri_t_9;
  wire shield_i2c_scl_i;
  wire shield_i2c_scl_io;
  wire shield_i2c_scl_o;
  wire shield_i2c_scl_t;
  wire shield_i2c_sda_i;
  wire shield_i2c_sda_io;
  wire shield_i2c_sda_o;
  wire shield_i2c_sda_t;
  wire [0:0]shield_l_tri_i_0;
  wire [1:1]shield_l_tri_i_1;
  wire [2:2]shield_l_tri_i_2;
  wire [3:3]shield_l_tri_i_3;
  wire [0:0]shield_l_tri_io_0;
  wire [1:1]shield_l_tri_io_1;
  wire [2:2]shield_l_tri_io_2;
  wire [3:3]shield_l_tri_io_3;
  wire [0:0]shield_l_tri_o_0;
  wire [1:1]shield_l_tri_o_1;
  wire [2:2]shield_l_tri_o_2;
  wire [3:3]shield_l_tri_o_3;
  wire [0:0]shield_l_tri_t_0;
  wire [1:1]shield_l_tri_t_1;
  wire [2:2]shield_l_tri_t_2;
  wire [3:3]shield_l_tri_t_3;
  wire shield_spi_io0_i;
  wire shield_spi_io0_io;
  wire shield_spi_io0_o;
  wire shield_spi_io0_t;
  wire shield_spi_io1_i;
  wire shield_spi_io1_io;
  wire shield_spi_io1_o;
  wire shield_spi_io1_t;
  wire shield_spi_sck_i;
  wire shield_spi_sck_io;
  wire shield_spi_sck_o;
  wire shield_spi_sck_t;
  wire [0:0]shield_spi_ss_i_0;
  wire [0:0]shield_spi_ss_io_0;
  wire [0:0]shield_spi_ss_o_0;
  wire shield_spi_ss_t;
  wire [2:0]ss_o_0;

  Coraz7 Coraz7_i
       (.DDR_addr(DDR_addr),
        .DDR_ba(DDR_ba),
        .DDR_cas_n(DDR_cas_n),
        .DDR_ck_n(DDR_ck_n),
        .DDR_ck_p(DDR_ck_p),
        .DDR_cke(DDR_cke),
        .DDR_cs_n(DDR_cs_n),
        .DDR_dm(DDR_dm),
        .DDR_dq(DDR_dq),
        .DDR_dqs_n(DDR_dqs_n),
        .DDR_dqs_p(DDR_dqs_p),
        .DDR_odt(DDR_odt),
        .DDR_ras_n(DDR_ras_n),
        .DDR_reset_n(DDR_reset_n),
        .DDR_we_n(DDR_we_n),
        .FCLK_CLK0(FCLK_CLK0),
        .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn),
        .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
        .FIXED_IO_mio(FIXED_IO_mio),
        .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
        .FIXED_IO_ps_porb(FIXED_IO_ps_porb),
        .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),
        .btns_2bits_tri_i(btns_2bits_tri_i),
        .io0_o_0(io0_o_0),
        .io1_i_0(io1_i_0),
        .ja_pin10_i(ja_pin10_i),
        .ja_pin10_o(ja_pin10_o),
        .ja_pin10_t(ja_pin10_t),
        .ja_pin1_i(ja_pin1_i),
        .ja_pin1_o(ja_pin1_o),
        .ja_pin1_t(ja_pin1_t),
        .ja_pin2_i(ja_pin2_i),
        .ja_pin2_o(ja_pin2_o),
        .ja_pin2_t(ja_pin2_t),
        .ja_pin3_i(ja_pin3_i),
        .ja_pin3_o(ja_pin3_o),
        .ja_pin3_t(ja_pin3_t),
        .ja_pin4_i(ja_pin4_i),
        .ja_pin4_o(ja_pin4_o),
        .ja_pin4_t(ja_pin4_t),
        .ja_pin7_i(ja_pin7_i),
        .ja_pin7_o(ja_pin7_o),
        .ja_pin7_t(ja_pin7_t),
        .ja_pin8_i(ja_pin8_i),
        .ja_pin8_o(ja_pin8_o),
        .ja_pin8_t(ja_pin8_t),
        .ja_pin9_i(ja_pin9_i),
        .ja_pin9_o(ja_pin9_o),
        .ja_pin9_t(ja_pin9_t),
        .jb_pin10_i(jb_pin10_i),
        .jb_pin10_o(jb_pin10_o),
        .jb_pin10_t(jb_pin10_t),
        .jb_pin1_i(jb_pin1_i),
        .jb_pin1_o(jb_pin1_o),
        .jb_pin1_t(jb_pin1_t),
        .jb_pin2_i(jb_pin2_i),
        .jb_pin2_o(jb_pin2_o),
        .jb_pin2_t(jb_pin2_t),
        .jb_pin3_i(jb_pin3_i),
        .jb_pin3_o(jb_pin3_o),
        .jb_pin3_t(jb_pin3_t),
        .jb_pin4_i(jb_pin4_i),
        .jb_pin4_o(jb_pin4_o),
        .jb_pin4_t(jb_pin4_t),
        .jb_pin7_i(jb_pin7_i),
        .jb_pin7_o(jb_pin7_o),
        .jb_pin7_t(jb_pin7_t),
        .jb_pin8_i(jb_pin8_i),
        .jb_pin8_o(jb_pin8_o),
        .jb_pin8_t(jb_pin8_t),
        .jb_pin9_i(jb_pin9_i),
        .jb_pin9_o(jb_pin9_o),
        .jb_pin9_t(jb_pin9_t),
        .peripheral_aresetn(peripheral_aresetn),
        .pwm_h(pwm_h),
        .pwm_l(pwm_l),
        .rgb_leds_tri_o(rgb_leds_tri_o),
        .sck_o_0(sck_o_0),
        .shield_h_tri_i({shield_h_tri_i_11,shield_h_tri_i_10,shield_h_tri_i_9,shield_h_tri_i_8,shield_h_tri_i_7,shield_h_tri_i_6,shield_h_tri_i_5,shield_h_tri_i_4,shield_h_tri_i_3,shield_h_tri_i_2,shield_h_tri_i_1,shield_h_tri_i_0}),
        .shield_h_tri_o({shield_h_tri_o_11,shield_h_tri_o_10,shield_h_tri_o_9,shield_h_tri_o_8,shield_h_tri_o_7,shield_h_tri_o_6,shield_h_tri_o_5,shield_h_tri_o_4,shield_h_tri_o_3,shield_h_tri_o_2,shield_h_tri_o_1,shield_h_tri_o_0}),
        .shield_h_tri_t({shield_h_tri_t_11,shield_h_tri_t_10,shield_h_tri_t_9,shield_h_tri_t_8,shield_h_tri_t_7,shield_h_tri_t_6,shield_h_tri_t_5,shield_h_tri_t_4,shield_h_tri_t_3,shield_h_tri_t_2,shield_h_tri_t_1,shield_h_tri_t_0}),
        .shield_i2c_scl_i(shield_i2c_scl_i),
        .shield_i2c_scl_o(shield_i2c_scl_o),
        .shield_i2c_scl_t(shield_i2c_scl_t),
        .shield_i2c_sda_i(shield_i2c_sda_i),
        .shield_i2c_sda_o(shield_i2c_sda_o),
        .shield_i2c_sda_t(shield_i2c_sda_t),
        .shield_l_tri_i({shield_l_tri_i_3,shield_l_tri_i_2,shield_l_tri_i_1,shield_l_tri_i_0}),
        .shield_l_tri_o({shield_l_tri_o_3,shield_l_tri_o_2,shield_l_tri_o_1,shield_l_tri_o_0}),
        .shield_l_tri_t({shield_l_tri_t_3,shield_l_tri_t_2,shield_l_tri_t_1,shield_l_tri_t_0}),
        .shield_spi_io0_i(shield_spi_io0_i),
        .shield_spi_io0_o(shield_spi_io0_o),
        .shield_spi_io0_t(shield_spi_io0_t),
        .shield_spi_io1_i(shield_spi_io1_i),
        .shield_spi_io1_o(shield_spi_io1_o),
        .shield_spi_io1_t(shield_spi_io1_t),
        .shield_spi_sck_i(shield_spi_sck_i),
        .shield_spi_sck_o(shield_spi_sck_o),
        .shield_spi_sck_t(shield_spi_sck_t),
        .shield_spi_ss_i(shield_spi_ss_i_0),
        .shield_spi_ss_o(shield_spi_ss_o_0),
        .shield_spi_ss_t(shield_spi_ss_t),
        .ss_o_0(ss_o_0));
  IOBUF ja_pin10_iobuf
       (.I(ja_pin10_o),
        .IO(ja_pin10_io),
        .O(ja_pin10_i),
        .T(ja_pin10_t));
  IOBUF ja_pin1_iobuf
       (.I(ja_pin1_o),
        .IO(ja_pin1_io),
        .O(ja_pin1_i),
        .T(ja_pin1_t));
  IOBUF ja_pin2_iobuf
       (.I(ja_pin2_o),
        .IO(ja_pin2_io),
        .O(ja_pin2_i),
        .T(ja_pin2_t));
  IOBUF ja_pin3_iobuf
       (.I(ja_pin3_o),
        .IO(ja_pin3_io),
        .O(ja_pin3_i),
        .T(ja_pin3_t));
  IOBUF ja_pin4_iobuf
       (.I(ja_pin4_o),
        .IO(ja_pin4_io),
        .O(ja_pin4_i),
        .T(ja_pin4_t));
  IOBUF ja_pin7_iobuf
       (.I(ja_pin7_o),
        .IO(ja_pin7_io),
        .O(ja_pin7_i),
        .T(ja_pin7_t));
  IOBUF ja_pin8_iobuf
       (.I(ja_pin8_o),
        .IO(ja_pin8_io),
        .O(ja_pin8_i),
        .T(ja_pin8_t));
  IOBUF ja_pin9_iobuf
       (.I(ja_pin9_o),
        .IO(ja_pin9_io),
        .O(ja_pin9_i),
        .T(ja_pin9_t));
  IOBUF jb_pin10_iobuf
       (.I(jb_pin10_o),
        .IO(jb_pin10_io),
        .O(jb_pin10_i),
        .T(jb_pin10_t));
  IOBUF jb_pin1_iobuf
       (.I(jb_pin1_o),
        .IO(jb_pin1_io),
        .O(jb_pin1_i),
        .T(jb_pin1_t));
  IOBUF jb_pin2_iobuf
       (.I(jb_pin2_o),
        .IO(jb_pin2_io),
        .O(jb_pin2_i),
        .T(jb_pin2_t));
  IOBUF jb_pin3_iobuf
       (.I(jb_pin3_o),
        .IO(jb_pin3_io),
        .O(jb_pin3_i),
        .T(jb_pin3_t));
  IOBUF jb_pin4_iobuf
       (.I(jb_pin4_o),
        .IO(jb_pin4_io),
        .O(jb_pin4_i),
        .T(jb_pin4_t));
  IOBUF jb_pin7_iobuf
       (.I(jb_pin7_o),
        .IO(jb_pin7_io),
        .O(jb_pin7_i),
        .T(jb_pin7_t));
  IOBUF jb_pin8_iobuf
       (.I(jb_pin8_o),
        .IO(jb_pin8_io),
        .O(jb_pin8_i),
        .T(jb_pin8_t));
  IOBUF jb_pin9_iobuf
       (.I(jb_pin9_o),
        .IO(jb_pin9_io),
        .O(jb_pin9_i),
        .T(jb_pin9_t));
  IOBUF shield_h_tri_iobuf_0
       (.I(shield_h_tri_o_0),
        .IO(shield_h_tri_io[0]),
        .O(shield_h_tri_i_0),
        .T(shield_h_tri_t_0));
  IOBUF shield_h_tri_iobuf_1
       (.I(shield_h_tri_o_1),
        .IO(shield_h_tri_io[1]),
        .O(shield_h_tri_i_1),
        .T(shield_h_tri_t_1));
  IOBUF shield_h_tri_iobuf_10
       (.I(shield_h_tri_o_10),
        .IO(shield_h_tri_io[10]),
        .O(shield_h_tri_i_10),
        .T(shield_h_tri_t_10));
  IOBUF shield_h_tri_iobuf_11
       (.I(shield_h_tri_o_11),
        .IO(shield_h_tri_io[11]),
        .O(shield_h_tri_i_11),
        .T(shield_h_tri_t_11));
  IOBUF shield_h_tri_iobuf_2
       (.I(shield_h_tri_o_2),
        .IO(shield_h_tri_io[2]),
        .O(shield_h_tri_i_2),
        .T(shield_h_tri_t_2));
  IOBUF shield_h_tri_iobuf_3
       (.I(shield_h_tri_o_3),
        .IO(shield_h_tri_io[3]),
        .O(shield_h_tri_i_3),
        .T(shield_h_tri_t_3));
  IOBUF shield_h_tri_iobuf_4
       (.I(shield_h_tri_o_4),
        .IO(shield_h_tri_io[4]),
        .O(shield_h_tri_i_4),
        .T(shield_h_tri_t_4));
  IOBUF shield_h_tri_iobuf_5
       (.I(shield_h_tri_o_5),
        .IO(shield_h_tri_io[5]),
        .O(shield_h_tri_i_5),
        .T(shield_h_tri_t_5));
  IOBUF shield_h_tri_iobuf_6
       (.I(shield_h_tri_o_6),
        .IO(shield_h_tri_io[6]),
        .O(shield_h_tri_i_6),
        .T(shield_h_tri_t_6));
  IOBUF shield_h_tri_iobuf_7
       (.I(shield_h_tri_o_7),
        .IO(shield_h_tri_io[7]),
        .O(shield_h_tri_i_7),
        .T(shield_h_tri_t_7));
  IOBUF shield_h_tri_iobuf_8
       (.I(shield_h_tri_o_8),
        .IO(shield_h_tri_io[8]),
        .O(shield_h_tri_i_8),
        .T(shield_h_tri_t_8));
  IOBUF shield_h_tri_iobuf_9
       (.I(shield_h_tri_o_9),
        .IO(shield_h_tri_io[9]),
        .O(shield_h_tri_i_9),
        .T(shield_h_tri_t_9));
  IOBUF shield_i2c_scl_iobuf
       (.I(shield_i2c_scl_o),
        .IO(shield_i2c_scl_io),
        .O(shield_i2c_scl_i),
        .T(shield_i2c_scl_t));
  IOBUF shield_i2c_sda_iobuf
       (.I(shield_i2c_sda_o),
        .IO(shield_i2c_sda_io),
        .O(shield_i2c_sda_i),
        .T(shield_i2c_sda_t));
  IOBUF shield_l_tri_iobuf_0
       (.I(shield_l_tri_o_0),
        .IO(shield_l_tri_io[0]),
        .O(shield_l_tri_i_0),
        .T(shield_l_tri_t_0));
  IOBUF shield_l_tri_iobuf_1
       (.I(shield_l_tri_o_1),
        .IO(shield_l_tri_io[1]),
        .O(shield_l_tri_i_1),
        .T(shield_l_tri_t_1));
  IOBUF shield_l_tri_iobuf_2
       (.I(shield_l_tri_o_2),
        .IO(shield_l_tri_io[2]),
        .O(shield_l_tri_i_2),
        .T(shield_l_tri_t_2));
  IOBUF shield_l_tri_iobuf_3
       (.I(shield_l_tri_o_3),
        .IO(shield_l_tri_io[3]),
        .O(shield_l_tri_i_3),
        .T(shield_l_tri_t_3));
  IOBUF shield_spi_io0_iobuf
       (.I(shield_spi_io0_o),
        .IO(shield_spi_io0_io),
        .O(shield_spi_io0_i),
        .T(shield_spi_io0_t));
  IOBUF shield_spi_io1_iobuf
       (.I(shield_spi_io1_o),
        .IO(shield_spi_io1_io),
        .O(shield_spi_io1_i),
        .T(shield_spi_io1_t));
  IOBUF shield_spi_sck_iobuf
       (.I(shield_spi_sck_o),
        .IO(shield_spi_sck_io),
        .O(shield_spi_sck_i),
        .T(shield_spi_sck_t));
  IOBUF shield_spi_ss_iobuf_0
       (.I(shield_spi_ss_o_0),
        .IO(shield_spi_ss_io[0]),
        .O(shield_spi_ss_i_0),
        .T(shield_spi_ss_t));
endmodule
