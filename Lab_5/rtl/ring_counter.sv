/* Copyright (C) 2025  AGH University of Krakow */

module ring_counter #(
    parameter int SIZE = 4,
    parameter logic HOT_BIT = 1'b0
) (
    input logic clk,
    input logic rst_n,
    input logic enabled,
    output logic [SIZE-1:0] value
);


/* Local variables and signals */

logic [3:0] value_nxt;
localparam logic [SIZE-1:0] RST_VALUE = {HOT_BIT,{SIZE-1{~HOT_BIT}}};
/* Module internal logic HOT_BIT ? {1'b0,{SIZE-1{1'b1}}}:{1'b1,{SIZE-1{1'b0}}}; */

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        value <= RST_VALUE;
    end else begin
        value <= value_nxt;
    end 
end

always_comb begin

    
    if (enabled) begin
        value_nxt = {value[0], value[SIZE-1:1]};
    end else begin
        value_nxt = value;
    end
end

endmodule
