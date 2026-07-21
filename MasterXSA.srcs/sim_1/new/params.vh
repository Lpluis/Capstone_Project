/// PARAMETERS FILE FOR SIMULATION///


// Parameter declarations for important values for the master declaration //

  // -------------------------------
  // AXI parameter & data declarations
  // -------------------------------
  xil_axi_ulong      addr;
  xil_axi_len_t      len;
  xil_axi_size_t     size;
  xil_axi_burst_t    burst;
  xil_axi_lock_t     lock;
  xil_axi_cache_t    cache;
  xil_axi_prot_t     prot;
  xil_axi_region_t   region;
  xil_axi_qos_t      qos;
  xil_axi_data_beat  awuser;
  xil_axi_data_beat  wuser;
  xil_axi_data_beat  aruser;
  xil_axi_resp_t     write_resp;
  xil_axi_resp_t     read_resp;
  xil_axi_data_beat  ruser;


//
// MEMORY MAPPING
// Address Mapping PMOD JA 
`define  JA_BASE        32'h4000_0000
`define  JA_DATA        32'h0000
`define  JA_ENABLE      32'h0004

// Address Mapping PMOD JB
`define JB_BASE         32'h4010_1000
`define JB_DATA         32'h0000
`define JB_ENABLE       32'h0004


//Address Mapping GPIO_LED
`define LED_BASE        32'h4100_0000
`define LED_DATA        16'h0000

//Address Mapping GPIO_Button
`define BTN_BASE        32'h4120_0000
`define BTN_DATA        16'h0000

//Address Mapping GPIO SHIELD Pins
`define GPIO_BASE       32'h4200_0000
// GPIO 0 is [3:0]
`define GPIO0_DATA      16'h0000
`define GPIO0_ENABLE    16'h0004
//GPIO 1 is [12:0]
`define GPIO1_DATA      16'h0008
`define GPIO1_ENABLE    16'h000C


//Address Mapping I2C
`define I2C_BASE        32'h4300_0000
`define I2C_CONTROL     16'h0100
`define I2C_STATUS      16'h0104
`define I2C_WRITE       16'h0108
`define I2C_READ        16'h010C


//Address Mapping SPI
//J7 BLOCK 
`define SPI_J7_BASE     32'h4400_0000
`define SPIRST          32'h0040
`define SPICR           32'h0060
`define SPISR           32'h0064
`define SPITX           32'h0068
`define SPIRX           32'h006C
`define SPISSR          32'h0070
`define SPIINT          32'h0020

//SHIELD PINS 8-13
`define SPI_SHIELD      32'h4401_0000



//Address for MEM
`define MEM_BASE        32'h4500_0000


//PWM
//Address for PWM_L 
`define PWM_L_BASE      32'h4600_0000
`define PWM_ENABLE      32'h0000
`define PWM_PERIOD      32'h0018      // During ARM Code 0008 
//DUTY Registers
`define PWM_DUTY_0      32'h0040
`define PWM_DUTY_1      32'h0044
`define PWM_DUTY_2      32'h0048
`define PWM_DUTY_3      32'h004C

//Address for PWM_H
`define PWM_H_BASE      32'h4601_0000


           










