#include "xparameters.h"
#include "xil_io.h"
#include "xil_printf.h"

// Base address of your AXI Quad SPI (adjust to match Vivado Address Editor / xparameters.h)
#define SPI_BASE   XPAR_XSPI_0_BASEADDR   // <- replace with XPAR_XSPI_0_BASEADDR if needed

// Register offsets
#define SPIRST     0x40   // Reset Register
#define SPICR      0x60   // Control register
#define SPISR      0x64   // Status register
#define SPITX      0x68   // Transmit register
#define SPIRX      0x6C   // Reviece register
#define SPISSR     0x70   // Slave select register
#define SPIINT     0x20   // Interupt

// Control register bits
#define CONFIG 0x7E

#define RXFIFO_RESET     (1 << 6)
#define TXFIFO_RESET     (1 << 5)
#define CPHA             (1 << 4)
#define CPOL             (1 << 3)
#define MASTER_MODE      (1 << 2)
#define SPE              (1 << 1)
#define MANUAL_SS        (1 << 7)
#define RESET            (0x0000000A)
#define TX_FULL    (1 << 3)
#define RX_EMPTY   (1 << 0)

int SPI_RESET (){
    //xil_printf("\r\n--- AXI Quad SPI Register Check ---\r\n");

    // Read registers immediately after reset/power-up
    //u32 rst_reset = Xil_In32(SPI_BASE + SPIRST);
    //u32 cr_reset = Xil_In32(SPI_BASE + SPICR);
    //u32 sr_reset = Xil_In32(SPI_BASE + SPISR);
    //u32 tx_reset = Xil_In32(SPI_BASE + SPITX);

    //xil_printf("Reset state:\r\n");
    //xil_printf(" SPIRST = 0x%08X\r\n", rst_reset);
    //xil_printf(" SPICR = 0x%08X\r\n", cr_reset);
    //xil_printf(" SPISR = 0x%08X\r\n", sr_reset);
    //xil_printf(" SPITX = 0x%08X\r\n", tx_reset);
    

    // Now configure the control register:
    // Master mode, manual slave select, system enable, CPOL=0, CPHA=0
    u32 ctrl_val = CONFIG;
    Xil_Out32(SPI_BASE + SPIRST, RESET);
    Xil_Out32(SPI_BASE + SPICR, ctrl_val);
 
    // Read back configured values
    //u32 cr_cfg = Xil_In32(SPI_BASE + SPICR);
    //u32 sr_cfg = Xil_In32(SPI_BASE + SPISR);
    //u32 rst_cfg = Xil_In32(SPI_BASE + SPIRST);
    
    //xil_printf("\r\nConfigured state:\r\n");
    //xil_printf(" SPICR = 0x%08X\r\n", cr_cfg);
    //xil_printf(" SPISR = 0x%08X\r\n", sr_cfg);
    //xil_printf(" SPIRST = 0x%08X\r\n", rst_cfg);
    // Also show Slave Select reg (all deasserted by default = all ones)
    //u32 ssr = Xil_In32(SPI_BASE + SPISSR);
    //xil_printf(" SPISSR = 0x%08X\r\n", ssr);

    //xil_printf("\r\n--- Done ---\r\n");

    return 0;
}


void spi_write_byte(uint8_t data) {
    // 1. Assert chip select (active-low)
    Xil_Out32(SPI_BASE + SPISSR, ~0x1U);

    // 2. Wait until TX FIFO not full
    while (Xil_In32(SPI_BASE + SPISR) & TX_FULL);

    // 3. Write the byte to TX FIFO
    Xil_Out32(SPI_BASE + SPIRX, data);

    // 4. Wait until RX FIFO has something (one byte always comes back)
    while (Xil_In32(SPI_BASE + SPISR) & RX_EMPTY);

    // 5. Read and discard RX data if you don’t need it
    (void)Xil_In32(SPI_BASE + SPIRX);

    // 6. Deassert chip select
    Xil_Out32(SPI_BASE + SPISSR, 0xFFFFFFFF);
}

void spi_write_buffer(const uint8_t *buf, unsigned len) {
    // Assert SS0
    Xil_Out32(SPI_BASE + SPISSR, ~0x1U);

    for (unsigned i = 0; i < len; i++) {
        while (Xil_In32(SPI_BASE + SPISR) & TX_FULL);
        Xil_Out32(SPI_BASE + SPIRX, buf[i]);
        while (Xil_In32(SPI_BASE + SPISR) & RX_EMPTY);
        (void)Xil_In32(SPI_BASE + SPIRX); // discard readback
    }

    // Deassert SS0
    Xil_Out32(SPI_BASE + SPISSR, 0xFFFFFFFF);
}

uint8_t spi_read_byte(uint8_t cmd) {
    uint8_t value;

    // Assert CS0
    Xil_Out32(SPI_BASE + SPISSR, ~0x1U);

    // Send command
    while (Xil_In32(SPI_BASE + SPISR) & TX_FULL);
    Xil_Out32(SPI_BASE + SPITX, cmd);
    while (Xil_In32(SPI_BASE + SPISR) & RX_EMPTY);
    (void)Xil_In32(SPI_BASE + SPITX); // throw away the echo

    // Send dummy byte, capture response
    while (Xil_In32(SPI_BASE + SPISR) & TX_FULL);
    Xil_Out32(SPI_BASE + SPITX, 0x00);
    while (Xil_In32(SPI_BASE + SPISR) & RX_EMPTY);
    value = (uint8_t)Xil_In32(SPI_BASE + SPITX);

    // Deassert CS0
    Xil_Out32(SPI_BASE + SPISSR, 0xFFFFFFFF);

    return value;
}

static uint8_t spi_transfer(uint8_t data) {
    uint8_t rx;

    // Assert SS0 (bit0 low = active)
    Xil_Out32(SPI_BASE + SPISSR, ~0x1U);

    // Wait until TX FIFO not full
    while (Xil_In32(SPI_BASE + SPISR) & TX_FULL);

    // Write data
    Xil_Out32(SPI_BASE + SPITX, data);

    // Wait until RX FIFO has data
    while (Xil_In32(SPI_BASE + SPISR) & RX_EMPTY);

    // Read received byte
    rx = (uint8_t)Xil_In32(SPI_BASE + SPIRX);

    // Deassert SS0
    Xil_Out32(SPI_BASE + SPISSR, 0xFFFFFFFF);

    return rx;
}


int main(void) {

    SPI_RESET();
    


    uint8_t tx[3] = {0xAA, 0xAA, 0xAA};
    uint8_t rx[3] = {0};

    xil_printf("BEFORE SEND RX: %02X %02X %02X\r\n", rx[0], rx[1], rx[2]);

    for (int i = 0; i < 3; i++) {
         rx[i] = spi_transfer(tx[i]);
    }

    xil_printf("\r\nTX: %02X %02X %02X\r\n", tx[0], tx[1], tx[2]);
    xil_printf("RX: %02X %02X %02X\r\n", rx[0], rx[1], rx[2]);

    xil_printf("\r\n--- Done ---\r\n");

    return 0;
}