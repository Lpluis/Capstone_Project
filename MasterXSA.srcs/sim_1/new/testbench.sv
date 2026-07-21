`timescale 1ns/1ps
include "params.vh";
import axi_vip_pkg::*;
import Coraz7_axi_vip_0_0_pkg::*;

// =============================================================
//  AXI VIP Master Testbench for CoraZ7 Wrapper
// =============================================================
module tb_Coraz7(complete, start); 

    output logic    [7:0]   start;
    input logic     [7:0]   complete;
    
    wire FCLK_CLK0;
    wire [0:0] peripheral_aresetn;
    

    Coraz7_wrapper DUT (.FCLK_CLK0(FCLK_CLK0),.peripheral_aresetn(peripheral_aresetn));

    SPI_J7 SPI_J(.complete(complete),.start(start));

    SPI_SHIELD SPI_S(.complete(complete),.start(start));   
    
    I2C_TB I2C (.complete(complete),.start(start));   
    
    PWM_TB PWM (.complete(complete),.start(start));   
    
    GPIO_TB SHIELD_SHIELD(.complete(complete),.start(start));   
    
    GPIO_Led GPIO_LED_TB(.complete(complete),.start(start));
    
    GPIO_Btn GPIO_BTN_TB(.complete(complete),.start(start));
    
    GPIO_PMODS GPIO_PMOD_TB(.complete(complete),.start(start));

//  initial begin
    
//    start = 8'h0;
    
    
//    end
    
    enum {reset, SPI_J7, SPI_Shield, I2C_s, PWM_s, GPIO_Shield, GPIO_LED, GPIO_BTN, GPIO_PMOD, done} state, nextstate; 
    
    
    always_comb begin
    
    case (state)
    
        reset: begin 
                start = 8'h00;
                nextstate = SPI_J7;
            end
        SPI_J7: begin 
                start = 8'h1;
                    if (complete == 8'h01) begin
                        nextstate = SPI_Shield;
                    end
            end
        
        SPI_Shield: begin 
            start = 8'h2;
                if (complete == 8'h02) begin
                    nextstate = I2C_s;
                end              
            end 
        default : nextstate = reset;
    endcase 
    
    
    end
    
    // sequential logic for state machine 
    always_ff @(posedge FCLK_CLK0) begin 
        if (~peripheral_aresetn)begin
            state <= reset; 
            end     
        else
            state <= nextstate;
    end
            
endmodule 
