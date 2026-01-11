interface fifo_intf #(
    parameter DATA_WIDTH = 8,
    parameter ADDR_DEPTH = 256
)(input clk_A,input clk_B,input rst_n);

    // Signals
    //logic clk_A, clk_B, rst_n;
    
    // Side A
    logic [DATA_WIDTH-1:0] data_A_in, data_A_out;
    logic wr_en_A, rd_en_A, full_A, empty_A;
    
    // Side B
    logic [DATA_WIDTH-1:0] data_B_in, data_B_out;
    logic wr_en_B, rd_en_B, full_B, empty_B;


clocking cb_drv @(posedge clk_A)
	#1 input #1 output;
	output data_A_in,wr_en_A,rd_en_A;
	input data_A_out,full_A,empty_A;
endclocking

clocking cb_mon @(posedge clk_B)
	#1 input #1 output;
	input data_A_in,wr_en_A,rd_en_A;
	input data_A_out,full_A,empty_A;
endclocking

clocking cb_drv_B @(posedge clk_B)
	#1 input #1 output;
	output data_B_in,wr_en_B,rd_en_B;
	input data_B_out,full_B,empty_B;
endclocking
	

clocking cb_mon_B @(posedge clk_A)
	#1 input #1 output;
	input data_B_in,wr_en_B,rd_en_B;
	input data_B_out,full_B,empty_B;
endclocking

modport driver_A (
    clocking cb_drv,
    input clk_A, rst_n
);

modport monitor_A (
    clocking cb_mon,
    input clk_A, rst_n
);

modport driver_B (
    clocking cb_drv_B,
    input clk_B, rst_n
);

modport monitor_B (
    clocking cb_mon_B,
    input clk_A, rst_n
);

endinterface : fifo_intf