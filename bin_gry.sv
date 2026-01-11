module bin_gry #(parameter DATA_WIDTH = 8)(
    input [DATA_WIDTH-1:0] bin_in,
    output logic [DATA_WIDTH-1:0] gry_out
);

always_comb begin
    gry_out = bin_in ^ (bin_in >> 1);
end

endmodule : bin_gry