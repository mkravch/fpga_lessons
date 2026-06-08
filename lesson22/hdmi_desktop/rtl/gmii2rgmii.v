module gmii2rgmii
	(
	
	    input clk_125_mhz_i,
        (* X_INTERFACE_INFO = "xilinx.com:interface:rgmii:1.0 rgmii RD" *)
        input [3:0] rgmii_data_rx_i,
        (* X_INTERFACE_INFO = "xilinx.com:interface:rgmii:1.0 rgmii RX_CTL" *)
        input rgmii_ctrl_rx_i,
        (* X_INTERFACE_INFO = "xilinx.com:interface:rgmii:1.0 rgmii RXC" *)
        input rgmii_clk_rx_i,
        
        (* X_INTERFACE_INFO = "xilinx.com:interface:gmii:1.0 gmii RXD" *)
        output [7:0] gmii_data_rx_o,
        (* X_INTERFACE_INFO = "xilinx.com:interface:gmii:1.0 gmii RX_DV" *)
        output gmii_en_rx_o,
        (* X_INTERFACE_INFO = "xilinx.com:interface:gmii:1.0 gmii RX_ER" *)
        output gmii_err_rx_o,
        (* X_INTERFACE_INFO = "xilinx.com:interface:gmii:1.0 gmii RX_CLK" *)
        output gmii_clk_rx_o,
        
        
        /*****************************/
        (* X_INTERFACE_INFO = "xilinx.com:interface:gmii:1.0 gmii TXD" *)
        input [7:0] gmii_data_tx_i,
        (* X_INTERFACE_INFO = "xilinx.com:interface:gmii:1.0 gmii TX_EN" *)
        input gmii_en_tx_i,
        (* X_INTERFACE_INFO = "xilinx.com:interface:gmii:1.0 gmii TX_ER" *)
        input gmii_err_tx_i,
        (* X_INTERFACE_INFO = "xilinx.com:interface:gmii:1.0 gmii TX_CLK" *)
        output gmii_clk_tx_o,
        
        (* X_INTERFACE_INFO = "xilinx.com:interface:rgmii:1.0 rgmii TD" *)
        output [3:0] rgmii_data_tx_o,
        (* X_INTERFACE_INFO = "xilinx.com:interface:rgmii:1.0 rgmii TX_CTL" *)
        output rgmii_ctrl_tx_o,
        (* X_INTERFACE_INFO = "xilinx.com:interface:rgmii:1.0 rgmii TXC" *)
        output rgmii_clk_o
        
        
	);


  wire bufr_clk;
  
//    conv_dbg m_conv_dbg
//    (
//        .clk(clk_125_mhz_i),
        
//        .probe0(gmii_data_rx_o), //8
//        .probe1(gmii_en_rx_o), //1
//        .probe2(gmii_err_rx_o), //1
        
//        .probe3(gmii_data_tx_i), //8
//        .probe4(gmii_en_tx_i), //1
//        .probe5(gmii_err_tx_i) //1
    
//    );

  BUFR #(
      .BUFR_DIVIDE("BYPASS"),   // Values: "BYPASS, 1, 2, 3, 4, 5, 6, 7, 8" 
      .SIM_DEVICE("7SERIES")  // Must be set to "7SERIES" 
   )
   BUFR_inst (
      .O(bufr_clk),     // 1-bit output: Clock output port
      .CE(1),   // 1-bit input: Active high, clock enable (Divided modes only)
      .CLR(0), // 1-bit input: Active high, asynchronous clear (Divided modes only)
      .I(rgmii_clk_rx_i)      // 1-bit input: Clock buffer input driven by an IBUF, MMCM or local interconnect
   );
	

   wire [4:0] iddr_input;
   wire [4:0] iddr_output [1:0];
   
   assign iddr_input = {rgmii_ctrl_rx_i,rgmii_data_rx_i};

   genvar ddr_num;
   for (ddr_num=0;ddr_num<5;ddr_num=ddr_num+1)
       IDDR #(
           .DDR_CLK_EDGE("OPPOSITE_EDGE"), // "OPPOSITE_EDGE", "SAME_EDGE" 
                                           //    or "SAME_EDGE_PIPELINED" 
           .INIT_Q1(1'b0), // Initial value of Q1: 1'b0 or 1'b1
           .INIT_Q2(1'b0), // Initial value of Q2: 1'b0 or 1'b1
           .SRTYPE("SYNC") // Set/Reset type: "SYNC" or "ASYNC" 
        ) IDDR_inst (
           .Q1(iddr_output[0][ddr_num]), // 1-bit output for positive edge of clock 
           .Q2(iddr_output[1][ddr_num]), // 1-bit output for negative edge of clock
           .C(bufr_clk),   // 1-bit clock input
           .CE(1), // 1-bit clock enable input
           .D(iddr_input[ddr_num]),   // 1-bit DDR data input
           .R(0),   // 1-bit reset
           .S(0)    // 1-bit set
        );


        reg [7:0] gmii_data_rx;
        reg gmii_en_rx;
        reg gmii_err_rx;

    always @ (posedge bufr_clk)
    begin
    
        
        gmii_data_rx <= {iddr_output[1][3:0],iddr_output[0][3:0]};
        gmii_en_rx <= iddr_output[0][4];
        gmii_err_rx <= iddr_output[1][4] ^ iddr_output[0][4];
        
    
    end
    
    reg [3:0] cnt_rst = 0;
    reg rstn = 0;
    
    always @ (posedge clk_125_mhz_i)
    begin
    
        if (cnt_rst < 10)
            begin
                rstn <= 0;
                cnt_rst <= cnt_rst + 1;
            
            end
        else
            begin
            
                rstn <= 1;
            
            end
    
    end
    
    axis_cross_clk_fifo m_axis_cross_clk_fifo_rx (
      .m_aclk(clk_125_mhz_i),                // input wire m_aclk
      .s_aclk(bufr_clk),                // input wire s_aclk
      
      .s_aresetn(rstn),          // input wire s_aresetn
      .s_axis_tvalid(gmii_en_rx),  // input wire s_axis_tvalid
      .s_axis_tready(),  // output wire s_axis_tready
      .s_axis_tdata(gmii_data_rx),    // input wire [7 : 0] s_axis_tdata
      .s_axis_tuser(gmii_err_rx),    // input wire [0 : 0] s_axis_tuser
      
      .m_axis_tvalid(gmii_en_rx_o),  // output wire m_axis_tvalid
      .m_axis_tready(1),  // input wire m_axis_tready
      .m_axis_tdata(gmii_data_rx_o),    // output wire [7 : 0] m_axis_tdata
      .m_axis_tuser(gmii_err_rx_o)    // output wire [0 : 0] m_axis_tuser
    );

    
    
    /****************************************************************************/


        wire [7:0] gmii_data_tx;
        wire gmii_en_tx;
        wire gmii_err_tx;

    axis_cross_clk_fifo m_axis_cross_clk_fifo_tx (
      .m_aclk(clk_125_mhz_i),                // input wire m_aclk
      .s_aclk(bufr_clk),                // input wire s_aclk
      
      .s_aresetn(rstn),          // input wire s_aresetn
      .s_axis_tvalid(gmii_en_tx_i),  // input wire s_axis_tvalid
      .s_axis_tready(),  // output wire s_axis_tready
      .s_axis_tdata(gmii_data_tx_i),    // input wire [7 : 0] s_axis_tdata
      .s_axis_tuser(gmii_err_tx_i),    // input wire [0 : 0] s_axis_tuser
      
      .m_axis_tvalid(gmii_en_tx),  // output wire m_axis_tvalid
      .m_axis_tready(1),  // input wire m_axis_tready
      .m_axis_tdata(gmii_data_tx),    // output wire [7 : 0] m_axis_tdata
      .m_axis_tuser(gmii_err_tx)    // output wire [0 : 0] m_axis_tuser
    );

   
   wire [4:0] oddr_input [1:0];
   wire [4:0] oddr_output;

   
   assign oddr_input[0] = {gmii_en_tx,gmii_data_tx[3:0]};
   assign oddr_input[1] = {gmii_en_tx^gmii_err_tx,gmii_data_tx[7:4]};
   
    
   for (ddr_num=0;ddr_num<5;ddr_num=ddr_num+1) 
   ODDR #(
       .DDR_CLK_EDGE("SAME_EDGE"), // "OPPOSITE_EDGE" or "SAME_EDGE" 
       .INIT(1'b0),    // Initial value of Q: 1'b0 or 1'b1
       .SRTYPE("SYNC") // Set/Reset type: "SYNC" or "ASYNC" 
    ) ODDR_inst (
       .Q(oddr_output[ddr_num]),   // 1-bit DDR output
       .C(bufr_clk),   // 1-bit clock input
       .CE(1), // 1-bit clock enable input
       .D1(oddr_input[0][ddr_num]), // 1-bit data input (positive edge)
       .D2(oddr_input[1][ddr_num]), // 1-bit data input (negative edge)
       .R(0),   // 1-bit reset
       .S(0)    // 1-bit set
    );


    assign rgmii_data_tx_o = oddr_output[3:0];
    assign rgmii_ctrl_tx_o = oddr_output[4];
    assign rgmii_clk_o = bufr_clk;


    assign gmii_clk_rx_o = clk_125_mhz_i;
    assign gmii_clk_tx_o = clk_125_mhz_i;

endmodule