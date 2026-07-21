include "params.vh";
import axi_vip_pkg::*;
import Coraz7_axi_vip_0_0_pkg::*;


module PWM_TB (complete, start);

    wire FCLK_CLK0;
    wire [0:0] peripheral_aresetn;
    

    Coraz7_wrapper DUT (
        .FCLK_CLK0(FCLK_CLK0),
        .peripheral_aresetn(peripheral_aresetn)
     );



    output logic    [7:0]   complete;
    input logic     [7:0]   start;


// -------------------------------
  // AXI VIP Master agent declaration
  // -------------------------------
  
  Coraz7_axi_vip_0_0_mst_t master_agent;
    


  // 32-bit packed data signals
  bit [7:0][31:0]   write_data;
  bit [1:0][31:0]   read_data_block;
  bit [31:0]        read_word;
  

  // =============================================================
  //  Stimulus Process
  // =============================================================

  initial begin
     
        wait (start == 8'h04);
        
        // Create and start AXI Master agent
        master_agent = new("master_agent", PWM_TB.DUT.Coraz7_i.axi_vip_0.inst.IF); // Make sure the module name matches
        master_agent.start_master();
        repeat (3) @(posedge FCLK_CLK0);
    
        // ---------------------------------------------------
        // AXI4 parameters for 32-bit single transaction
        // ---------------------------------------------------
        // Declaration of values not needed to change. 
        size   = XIL_AXI_SIZE_4BYTE;     // 4 bytes per beat
        burst  = XIL_AXI_BURST_TYPE_INCR;
        //XIL_AXI_BURST_TYPE_INCR	Incrementing burst	Address adds +4 each beat (for 32-bit)
        //XIL_AXI_BURST_TYPE_FIXED	Fixed burst	Address stays constant for all beats
        //XIL_AXI_BURST_TYPE_WRAP	Wrap burst	Wraps after certain size (rarely used)
        lock   = XIL_AXI_ALOCK_NOLOCK;
        cache  = 4'b0010;
        prot   = 3'b000;
        region = 4'b0000;
        qos    = 4'b0000;
        awuser = '0;
        wuser  = '0;
        aruser = '0;
    


        // =============================================================
        //  WRITE TRANSACTION PWM L AND H Testing
        // =============================================================

        addr   = (`PWM_L_BASE+`PWM_ENABLE);         
        len    = 0;                                 // burst length = 2 beat
        write_data[0]   =   32'h0000_0001;
        repeat (3) @(posedge FCLK_CLK0);            //Waiting 5 clock cycles (Testing still if its optimal)
    
        master_agent.AXI4_WRITE_BURST(
            .id(0),
            .addr(addr),
            .len(len),
            .size(size),
            .burst(burst),
            .lock(lock),
            .cache(cache),
             .prot(prot),
            .region(region),
            .qos(qos),
            .awuser(awuser),
            .wuser(wuser),
            .resp(write_resp),       
            .data({write_data})
        );
        //// ENABLE HIGH PWM ////
        addr = (`PWM_H_BASE + `PWM_ENABLE);
        len = 0;
        write_data[0] =     32'h0000_0001;
        repeat (3) @(posedge FCLK_CLK0);

        master_agent.AXI4_WRITE_BURST(
            .id(0),
            .addr(addr),
            .len(len),
            .size(size),
            .burst(burst),
            .lock(lock),
            .cache(cache),
            .prot(prot),
            .region(region),
            .qos(qos),
            .awuser(awuser),
            .wuser(wuser),
            .resp(write_resp),       
            .data({write_data})
        );

        repeat (5) @(posedge FCLK_CLK0);
        
        /// SET PERIOD TO 1000Hz ////
        addr = (`PWM_L_BASE+`PWM_PERIOD );
        len = 0;
        write_data[0] = 32'h0000_0002;                 // For simulation runing PWM at 25MHz 
        repeat (3) @(posedge FCLK_CLK0);

        master_agent.AXI4_WRITE_BURST(
            .id(0),
            .addr(addr),
            .len(len),
            .size(size),
            .burst(burst),
            .lock(lock),
            .cache(cache),
            .prot(prot),
            .region(region),
            .qos(qos),
            .awuser(awuser),
            .wuser(wuser),
            .resp(write_resp),       
            .data({write_data})
        );

        addr = (`PWM_H_BASE+`PWM_PERIOD );
        len = 0;
        write_data[0] = 32'h0000_0002;                  
        repeat (3) @(posedge FCLK_CLK0);

        master_agent.AXI4_WRITE_BURST(
            .id(0),
            .addr(addr),
            .len(len),
            .size(size),
            .burst(burst),
            .lock(lock),
            .cache(cache),
            .prot(prot),
            .region(region),
            .qos(qos),
            .awuser(awuser),
            .wuser(wuser),
            .resp(write_resp),       
            .data({write_data})
        );


        addr = (`PWM_L_BASE+`PWM_DUTY_0);
        len = 4;                                   // Makes the Write step through all the duty registers 
        write_data[0] = 16'h000C;                  // RANDOM DATA
        write_data[1] = 16'h0400;                  // RANDOM DATA
        write_data[2] = 16'h0800;                  // RANDOM DATA
        write_data[3] = 16'h0C00;                  // RANDOM DATA    
    
        repeat (5) @(posedge FCLK_CLK0);

        master_agent.AXI4_WRITE_BURST(
            .id(0),
            .addr(addr),
            .len(len),
            .size(size),
            .burst(burst),
            .lock(lock),
            .cache(cache),
            .prot(prot),
            .region(region),
            .qos(qos),
            .awuser(awuser),
            .wuser(wuser),
            .resp(write_resp),       
            .data({write_data})
        );

        repeat (5) @(posedge FCLK_CLK0);

        addr = (`PWM_H_BASE+`PWM_DUTY_0);
        len = 4;                                // Makes the Write step through all the duty registers 
        write_data[0] = 16'h000C;                  // RANDOM DATA
        write_data[1] = 16'h0400;                  // RANDOM DATA
        write_data[2] = 16'h0800;                  // RANDOM DATA
        write_data[3] = 16'h0C00;                  // RANDOM DATA    
    
        repeat (5) @(posedge FCLK_CLK0);

        master_agent.AXI4_WRITE_BURST(
            .id(0),
            .addr(addr),
            .len(len),
            .size(size),
            .burst(burst),
            .lock(lock),
            .cache(cache),
            .prot(prot),
            .region(region),
            .qos(qos),
            .awuser(awuser),
            .wuser(wuser),
            .resp(write_resp),       
            .data({write_data})
        );

        repeat (50) @(posedge FCLK_CLK0);


        addr = (`PWM_L_BASE+`PWM_DUTY_0);
        len = 4;                                // Makes the Write step through all the duty registers 
        write_data[0] = 16'h0000;                  // RANDOM DATA
        write_data[1] = 16'h0000;                  // RANDOM DATA
        write_data[2] = 16'h0000;                  // RANDOM DATA
        write_data[3] = 16'h0000;                  // RANDOM DATA    
    
        repeat (5) @(posedge FCLK_CLK0);

        master_agent.AXI4_WRITE_BURST(
            .id(0),
            .addr(addr),
            .len(len),
            .size(size),
            .burst(burst),
            .lock(lock),
            .cache(cache),
            .prot(prot),
            .region(region),
            .qos(qos),
            .awuser(awuser),
            .wuser(wuser),
            .resp(write_resp),       
            .data({write_data})
        );


        addr = (`PWM_H_BASE+`PWM_DUTY_0);
        len = 4;                                // Makes the Write step through all the duty registers 
        write_data[0] = 16'h0000;                  // RANDOM DATA
        write_data[1] = 16'h0000;                  // RANDOM DATA
        write_data[2] = 16'h0000;                  // RANDOM DATA
        write_data[3] = 16'h0000;                  // RANDOM DATA    
    
        repeat (5) @(posedge FCLK_CLK0);

        master_agent.AXI4_WRITE_BURST(
            .id(0),
            .addr(addr),
            .len(len),
            .size(size),
            .burst(burst),
            .lock(lock),
            .cache(cache),
            .prot(prot),
            .region(region),
            .qos(qos),
            .awuser(awuser),
            .wuser(wuser),
            .resp(write_resp),       
            .data({write_data})
        );

        complete = 8'h04;

    end    


endmodule


