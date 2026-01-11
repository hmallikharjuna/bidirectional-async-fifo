module d_ff  #(parameter DATA_WIDTH =8 )(
	input clk,    // Clock
	input rst_n,  // Asynchronous reset active low 
	input [DATA_WIDTH-1:0] a_in,
    output logic  [DATA_WIDTH-1:0] d_out
	
);

always @(posedge clk or negedge rst_n) begin 
	if(~rst_n) begin
		 d_out <= 0;
	end else begin
		 d_out <= a_in ;
	end
end
endmodule : d_ff

//DATAWIDTH FOR ADDR