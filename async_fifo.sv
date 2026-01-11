module async_fifo  #(parameter DATA_WIDTH = 8, ADDR_DEPTH = 256)(
	input clk_A,    // Clock
	input clk_B,
	input rst_n,  // Asynchronous reset active low
	input [DATA_WIDTH-1:0] wdata,
	input wr_en,
	input rd_en,
	output reg [DATA_WIDTH-1:0] rdata,
	output full,
	output empty
);

localparam PTR_WIDTH = $clog2(ADDR_DEPTH);

reg [DATA_WIDTH-1:0] fifo [0:ADDR_DEPTH-1];

logic [PTR_WIDTH:0] rd_ptr;
logic [PTR_WIDTH:0] wr_ptr;

// Write logic
always @(posedge clk_A or negedge rst_n) begin 
	if (!rst_n) begin
		wr_ptr <= '0;
	end
	else if (wr_en && !full) begin
		fifo[wr_ptr[PTR_WIDTH-1:0]] <= wdata;
		wr_ptr <= wr_ptr + 1;
	end
end

// Read logic
always @(posedge clk_B or negedge rst_n) begin 
	if (!rst_n) begin
		rd_ptr <= '0;
	end
	else if (rd_en && !empty) begin
		rdata <= fifo[rd_ptr[PTR_WIDTH-1:0]];
		rd_ptr <= rd_ptr + 1;
	end
end

logic [PTR_WIDTH:0] rd_ptr_gry;
logic [PTR_WIDTH:0] wr_ptr_gry;
logic [PTR_WIDTH:0] rd_ptr_gry_reg;
logic [PTR_WIDTH:0] wr_ptr_gry_reg;
logic [PTR_WIDTH:0] rd_ptr_sync;
logic [PTR_WIDTH:0] wr_ptr_sync;

// Binary to Gray conversion (combinational)
bin_gry #(.DATA_WIDTH(PTR_WIDTH+1)) dut (
	.bin_in(rd_ptr),
	.gry_out(rd_ptr_gry)
);

bin_gry #(.DATA_WIDTH(PTR_WIDTH+1)) uut (
	.bin_in(wr_ptr),
	.gry_out(wr_ptr_gry)
);

// Register Gray code in write domain
always @(posedge clk_A or negedge rst_n) begin
	if (!rst_n)
		wr_ptr_gry_reg <= '0;
	else
		wr_ptr_gry_reg <= wr_ptr_gry;
end

// Register Gray code in read domain
always @(posedge clk_B or negedge rst_n) begin
	if (!rst_n)
		rd_ptr_gry_reg <= '0;
	else
		rd_ptr_gry_reg <= rd_ptr_gry;
end

// Sync rd_ptr_gry_reg to write clock domain (for full)
dualflop_synchronizer #(.DATA_WIDTH(PTR_WIDTH+1)) dut1 (
	.clk(clk_A),    // Write Clock
	.rst_n(rst_n),
	.a_in(rd_ptr_gry_reg),
	.d_out(rd_ptr_sync)
);

// Sync wr_ptr_gry_reg to read clock domain (for empty)
dualflop_synchronizer #(.DATA_WIDTH(PTR_WIDTH+1)) uut1 (
	.clk(clk_B),    // Read Clock
	.rst_n(rst_n),
	.a_in(wr_ptr_gry_reg),
	.d_out(wr_ptr_sync)
);

// Empty: all Gray code bits match (in read domain)
assign empty = (rd_ptr_gry_reg == wr_ptr_sync);

// Full: MSB and MSB-1 inverted, rest same (in write domain)
assign full = (wr_ptr_gry_reg[PTR_WIDTH]     != rd_ptr_sync[PTR_WIDTH])   &&
              (wr_ptr_gry_reg[PTR_WIDTH-1]   != rd_ptr_sync[PTR_WIDTH-1]) &&
              (wr_ptr_gry_reg[PTR_WIDTH-2:0] == rd_ptr_sync[PTR_WIDTH-2:0]);

endmodule : async_fifo
