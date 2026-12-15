module top(
    input logic rst_n, clk,
    input logic [3:0] digit0,
    input logic [3:0] digit1,
    input logic [3:0] digit2,
    input logic [3:0] digit3,
    output logic [3:0] sseg_an,
    output logic [6:0] sseg_ca
);

    logic overflow;

    sseg u_sseg(
        .rst_n,
        .clk,
        .enabled(overflow),
        .digit0,
        .digit1,
        .digit3,
        .digit2,
        .sseg_an,
        .sseg_ca
    );

    counter #(
        .WIDTH(18),
        .MAX_COUNT(250_000)
    ) u_counter(
        .enabled(1'b1),
        .clk,
        .rst_n,
        .overflow
    );

endmodule

