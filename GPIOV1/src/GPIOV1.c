//Luis Leon  GPIO TESTING
//10/13/25
//D1 HDL 




#include <xparameters.h>
#include <xil_io.h>
#include <xil_printf.h>
#include "xil_types.h"
#include "xstatus.h"




#define         JA      XPAR_JA_BASEADDR // defines base address for PMOD JA

#define         JA_DATA     0x0000 // Data Out or IN
#define         JA_EN       0x0004 //  Direction 0 output 1 input
#define         DIR         0xF0   // sets JA PIN 0-3 Input 6-9 Input
#define         Out         0xFF 
void JA_START(){

    xil_printf("---PMOD A Initialization---\n\r");
    uint32_t read = 0x00;
    uint32_t write = 0x00;
    read = Xil_In32(JA+JA_EN);
    xil_printf("JA Value: 0x%08x\r\n", read);
    write = (read & DIR);
    Xil_Out32(JA + JA_EN, write);
    read = Xil_In32(JA + JA_EN);
    xil_printf("JA Direction: 0x%08x\r\n", read);

    xil_printf("---Setup Done---\n\r");
    
}

void JA_OUTPUT(){

    xil_printf("---PMOD A Data---\n\r");
    uint32_t read = 0x00;
    uint32_t write = 0x00;
    read = Xil_In32(JA+JA_DATA);
    xil_printf("JA DATA: 0x%08x\r\n", read);
    write = (read | Out);
    Xil_Out32(JA + JA_DATA, write);
    read = Xil_In32(JA + JA_DATA);
    xil_printf("JA Direction: 0x%08x\r\n", read);

    xil_printf("---OUTPUT ---\n\r");



}

//MAIN


int main(){

    JA_START();
    JA_OUTPUT();
    while(1){
        Xil_Out32(JA + JA_DATA, 0xAA );

    }
    return 0;
   
}




