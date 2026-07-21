include "params.vh";
import axi_vip_pkg::*;
import Coraz7_axi_vip_0_0_pkg::*;


module GPIO_Btn (complete, start);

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
  bit [3:0][31:0]       write_data;
  bit [3:0][31:0]       read_data_block;
  bit [3:0][31:0]       read_word;
  

  // =============================================================
  //  Stimulus Process
  // =============================================================

  initial begin
     
        wait (start == 8'h07);
        // Create and start AXI Master agent
        master_agent = new("master_agent", GPIO_Btn.DUT.Coraz7_i.axi_vip_0.inst.IF); // Make sure the module name matches
        master_agent.start_master();
        repeat (5) @(posedge FCLK_CLK0);
    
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
        //  READ TRANSACTION GPIO_BTN
        // =============================================================

        addr   = (`BTN_BASE+`BTN_DATA);             // READ BUTTON DATA (NO INFORMATION EXPECTED
        len    = 0;                                 
        
        master_agent.AXI4_READ_BURST(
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
            .aruser(aruser),
            .resp(read_resp),        
            .ruser(ruser),           
            .data({read_data_block})
        );

        repeat (10) @(posedge FCLK_CLK0);


        complete = 8'h07;
    end    




endmodule
