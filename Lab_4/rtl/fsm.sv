/* Copyright (C) 2025 AGH University of Krakow */

module fsm #(
    parameter logic [5:0] MAX_COUNT = 6'h6,
    parameter logic [5:0] DURATION  = 6'h4
) (
    input logic clk,
    input logic rst_n,
    output logic done,
    input logic trigger,
    output logic led,
    input logic en
);


/* User defined types and constants */

typedef enum logic [2:0] {
    IDLE,
    ACTIVE,
    DONE
} state_t;


/* Local variables and signals */

state_t state, state_nxt;
logic [5:0] counter, counter_nxt;


/* Module internal logic */

/* State Sequencer Logic */
always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        state <= IDLE;
        counter <= 6'b0;
    end else begin
        state <= state_nxt;
        counter <= counter_nxt;
    end
end

/* Next State Decode Logic */
always_comb begin
    state_nxt = state;
    counter_nxt = counter;

    case (state)
        IDLE: begin
            if (trigger) begin
                state_nxt = ACTIVE;
            end
        end
        ACTIVE: begin
            if (counter == MAX_COUNT) begin
                state_nxt = DONE;
                counter_nxt = 6'b0;
            end else begin
                counter_nxt = counter + 1;
            end
        end
        DONE: begin
            if (counter == DURATION-1) begin
                state_nxt = IDLE;
                counter_nxt = 6'b0;
            end else begin
                counter_nxt = counter + 1;
            end
        end
    endcase
end

/* Output Decode Logic */
always_comb begin
    done = 1'b0;
    led = 1'b0;

    case (state)
        IDLE: ;
        ACTIVE: ;
        DONE: begin
            if (counter < 5) begin
                done = 1'b1;
            end

            if((en == 1'b1)&&(counter%8<4)) begin
                led = 1'b1;
            end 
                
        end
    endcase
end

endmodule
