module tb_top();

   logic clk_tb = 0;
   parameter PERIOD = 5;

   initial begin
      clk_tb = 1'b0;
      #(PERIOD/2);
      forever
         #(PERIOD/2) clk_tb = ~clk_tb;
   end


top m_top
(
    .clk(clk_tb),
    .TMDS_DATA_p(),
    .TMDS_DATA_n(),
    .TMDS_CLK_p(),
    .TMDS_CLK_n()
);






endmodule