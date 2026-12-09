module sseg(
    input logic enabled, rst_n, clk, 
    input logic [3:0] digit0, 
    input logic [3:0] digit1, 
    input logic [3:0] digit2, 
    input logic [3:0] digit3,
    output logic [3:0] sseg_an,
    output logic [6:0] sseg_ca
);

logic [3:0] digit_selected;

ring_counter u_ring_counter(
    .enabled,
    .rst_n,
    .clk,
    .value(sseg_an)
);
sseg_mux u_sseg_mux(
    .input0(digit0),
    .input1(digit1),
    .input2(digit2),
    .input3(digit3),
    .digit_selected,
    .sel(sseg_an)
);

hex2sseg u_hex2sseg(
    .dec(digit_selected),
    .result(sseg_ca)
);

endmodule