module bidirectional_fifo #(
    parameter DATA_WIDTH = 8,
    parameter ADDR_DEPTH = 256
)(
    // Side A
    input  clk_A,
    input  [DATA_WIDTH-1:0] data_A_in,
    output [DATA_WIDTH-1:0] data_A_out,
    input  wr_en_A, rd_en_A,
    output full_A, empty_A,
    
    // Side B
    input  clk_B,
    input  [DATA_WIDTH-1:0] data_B_in,
    output [DATA_WIDTH-1:0] data_B_out,
    input  wr_en_B, rd_en_B,
    output full_B, empty_B,
    
    input  rst_n
);

// A→B FIFO (write from A, read from B)
async_fifo #(.DATA_WIDTH(DATA_WIDTH), .ADDR_DEPTH(ADDR_DEPTH)) fifo_A_to_B (
    .clk_A(clk_A),
    .clk_B(clk_B),
    .rst_n(rst_n),
    .wdata(data_A_in),
    .wr_en(wr_en_A),
    .rd_en(rd_en_B),
    .rdata(data_B_out),
    .full(full_A),
    .empty(empty_B)
);

// B→A FIFO (write from B, read from A)
async_fifo #(.DATA_WIDTH(DATA_WIDTH), .ADDR_DEPTH(ADDR_DEPTH)) fifo_B_to_A (
    .clk_A(clk_B),
    .clk_B(clk_A),
    .rst_n(rst_n),
    .wdata(data_B_in),
    .wr_en(wr_en_B),
    .rd_en(rd_en_A),
    .rdata(data_A_out),
    .full(full_B),
    .empty(empty_A)
);

endmodule