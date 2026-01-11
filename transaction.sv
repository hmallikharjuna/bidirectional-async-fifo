class transaction #(
    parameter DATA_WIDTH = 8,
    parameter ADDR_DEPTH = 256
);
	// Side A
    rand logic [DATA_WIDTH-1:0] data_A_in; 
    logic [DATA_WIDTH-1:0] data_A_out;
    logic wr_en_A, rd_en_A, full_A, empty_A;
    
    // Side B
     rand logic [DATA_WIDTH-1:0] data_B_in; 
     logic [DATA_WIDTH-1:0]  data_B_out;
    logic wr_en_B, rd_en_B, full_B, empty_B;

  
endclass : transaction