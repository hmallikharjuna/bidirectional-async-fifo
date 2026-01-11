module dualflop_synchronizer #(parameter DATA_WIDTH = 8)(
    input clk,
    input rst_n,
    input  [DATA_WIDTH-1:0] a_in,
    output logic [DATA_WIDTH-1:0] d_out
);

wire [DATA_WIDTH-1:0] y_out;

d_ff #(.DATA_WIDTH(DATA_WIDTH)) dut (
    .clk(clk),
    .rst_n(rst_n),
    .a_in(a_in),
    .d_out(y_out)
);

d_ff #(.DATA_WIDTH(DATA_WIDTH)) uut (
    .clk(clk),
    .rst_n(rst_n),
    .a_in(y_out),
    .d_out(d_out)
);

endmodule : dualflop_synchronizer