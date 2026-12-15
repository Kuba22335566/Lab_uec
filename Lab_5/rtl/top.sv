module top(
    input logic rst_n, clk, 
    input logic [3:0] digit0, 
    input logic [3:0] digit1, 
    input logic [3:0] digit2, 
    input logic [3:0] digit3,
    output logic [3:0] sseg_an,
    output logic [6:0] sseg_ca
);

logic [3:0] digit_selected;

sseg u_sseg(
    .enabled,
    .rst_n,
    .clk,
    .value(sseg_an)
);
counter u_counter(
    .input0(digit0),
    .input1(digit1),
    .input2(digit2),
    .input3(digit3),
    .digit_selected,
    .sel(sseg_an)
);

endmodule