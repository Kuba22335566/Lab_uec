module sseg_mux(
    input  logic [3:0] input0,
    input  logic [3:0] input1,
    input  logic [3:0] input2,
    input  logic [3:0] input3,
    input  logic [3:0] sel,
    output logic [3:0] digit_selected


);

always_comb begin
    case (sel)
        4'b1110: digit_selected = input0;
        4'b1101: digit_selected = input1; 
        4'b1011: digit_selected = input2; 
        4'b0111: digit_selected = input3; 
        default: digit_selected = 4'bxxxx; 
    endcase
end


endmodule