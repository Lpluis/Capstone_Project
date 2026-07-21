// Alex Nuez - PWM validation using 
// communication between PWM and GPIO to LED
// 10-14-2025

#include <stdint.h>
#include <xparameters.h>
#include <xil_io.h>
#include <xil_printf.h>


// Base Addresses of Peripherals
#define PWM_BASE            XPAR_PWM_0_BASEADDR  // base address of PWM
//#define LED_BASE            XPAR_LED_BASEADDR  // base address of LED
//#define BTNS_BASE           XPAR_BTN_BASEADDR // base address of BTN

#define PWM_CTRL_OFFSET    0x00    // enables/disables control register
#define PWM_DUTY_OFFSET    0x50    // period register (sets total cycle time)
#define PWM_PERIOD_OFFSET  0x08    // width register (sets ON time of PWM pulse)
#define PWM_STATUS         0x04    // Status Register 

//#define BTN_DATA   (*(uint32_t*)(BTNS_BASE + 0x0))  // Button values
//#define LED_DATA   (*(uint32_t*)(LED_BASE + 0x0))  // LED values

//#define LED0 {0b00000001, 0b00000010, 0b00000100, 0b00000101, 0b00000110, 0b00000111, 0b00000000};

int main() {
    xil_printf("Starting PWM LED dimming demo...\r\n");

    uint32_t pwm_period = 0x1000;
    uint32_t pwm_width = 0x0C00;
    uint32_t status = 0x00;

    //Xil_Out32(PWM_BASE + PWM_CTRL_OFFSET, 0);
    Xil_Out32(PWM_BASE + PWM_PERIOD_OFFSET, pwm_period);
    Xil_Out32(PWM_BASE + PWM_DUTY_OFFSET, pwm_width);
    Xil_Out32(PWM_BASE + PWM_CTRL_OFFSET, 11);

    status = Xil_In32(PWM_BASE + PWM_STATUS );

    xil_printf("Status Register 0x%08x\r\n", status);

    return 0;
}
 