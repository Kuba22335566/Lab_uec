module hex2sseg(
    input  logic [3:0] dec,
    output logic [6:0] result
);

always_comb begin
    case (dec)
        4'h0: result = 7'b1000000;
        4'h1: result = 7'b1111001;
        4'h2: result = 7'b0100100;
        4'h3: result = 7'b0110000;
        4'h4: result = 7'b0011001;
        4'h5: result = 7'b0010010;
        4'h6: result = 7'b0000010;
        4'h7: result = 7'b1111000;
        4'h8: result = 7'b0000001;
        4'h9: result = 7'b0000000;
        4'ha: result = 7'b0001000;
        4'hb: result = 7'b0000011;
        4'hc: result = 7'b1000110;
        4'hd: result = 7'b0001001;
        4'he: result = 7'b0000110;
        4'hf: result = 7'b0001110;

        default: result = 7'bxxxxxxx;
    endcase
end

endmodule