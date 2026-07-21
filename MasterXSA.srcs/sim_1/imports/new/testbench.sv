`timescale 1ns/1ps
include "params.vh";
import axi_vip_pkg::*;
import Coraz7_axi_vip_0_0_pkg::*;

// =============================================================
//  AXI VIP Master Testbench for CoraZ7 Wrapper
// =============================================================
module tb_Coraz7(); 

    logic       [7:0]   start;
    logic       [7:0]   complete;
    
    wire FCLK_CLK0;
    wire [0:0] peripheral_aresetn;
    

    Coraz7_wrapper DUT (.FCLK_CLK0(FCLK_CLK0),.peripheral_aresetn(peripheral_aresetn));

    SPI_J7 SPI_J(complete,start);

    SPI_SHIELD SPI_S(complete,start);   
    
    I2C_TB I2C (complete,start);   
    
    PWM_TB PWM (complete,start);   
    
    GPIO_TB SHIELD_SHIELD(complete,start);   
    
    GPIO_Led GPIO_LED_TB(complete,start);
    
    GPIO_Btn GPIO_BTN_TB(complete,start);
    
    GPIO_PMODS GPIO_PMOD_TB(complete,start);
    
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
            start = 8'h02;
                if (complete == 8'h02) begin
                    nextstate = I2C_s;
                end              
            end 
            
        I2C_s: begin 
            start = 8'h03;
                if (complete == 8'h03) begin
                    nextstate = PWM_s;
                end              
            end
                
        PWM_s: begin 
            start = 8'h04;
                if (complete == 8'h04) begin
                    nextstate = GPIO_Shield;
                end              
            end         

        GPIO_Shield: begin 
            start = 8'h05;
                if (complete == 8'h05) begin
                    nextstate = GPIO_LED;
                end              
            end 

        GPIO_LED: begin 
            start = 8'h06;
                if (complete == 8'h06) begin
                    nextstate = GPIO_BTN;
                end              
            end

        GPIO_BTN: begin 
            start = 8'h07;
                if (complete == 8'h07) begin
                    nextstate = GPIO_PMOD;
                end              
            end

        GPIO_PMOD: begin 
            start = 8'h08;
                if (complete == 8'h08) begin
                    nextstate = done;
                end              
            end                       

        done: begin 
            start = 8'hzz;
                if (complete == 8'h08) begin
                    $display("Simulation is Complete");  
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
