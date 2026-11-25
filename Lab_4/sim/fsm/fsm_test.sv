/* Copyright (C) 2025  AGH University of Krakow */

module fsm_test;


/* Local variables and signals */

localparam logic [5:0] MAX_COUNT = 6'hC;
localparam logic [5:0] DURATION = 6'h28;

logic clk, rst_n;

logic trigger, done, led, en;


/* Submodules placement */

fsm #(
    .MAX_COUNT(MAX_COUNT),
    .DURATION(DURATION)
) dut (
    .clk,
    .rst_n,
    .done,
    .trigger,
    .led,
    .en
);


/* Tasks and functions definitions */

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task test_non_triggered_fsm();
    for (int i = 0; i < 3; ++i) begin
        assert (!done) else begin
            $error("done: exp: %b, rcv: %b", 1'b0, done);
        end
        @(negedge clk);
    end
endtask

task test_triggered_fsm();
    @(negedge clk);
    trigger = 1'b1;

    fork
        begin
            @(negedge clk);
            trigger = 1'b0;
        end
        begin
            for (int i = 0; i < MAX_COUNT; ++i) begin
                @(negedge clk);
                assert (!done) else begin
                    $error("done: exp: %b, rcv: %b", 1'b0, done);
                end
                assert (!led) else begin
                    $error("led: exp: %b, rcv: %b", 1'b0, led);
                end
            end

            for (int i = 0; i < DURATION; ++i) begin
                @(negedge clk);
                assert (done) else begin
                    $error("done: exp: %b, rcv: %b", 1'b1, done);
                end
                if(i%8<4) begin
                    assert (led&en) else begin
                        $error("led: exp: %b, rcv: %b", 1'b1&en, led);
                    end
                end else begin
                    assert (!led) else begin
                        $error("led: exp: %b, rcv: %b", 1'b0, led);
                    end
                end
            end
            
            for (int i = 0; i < 3; ++i) begin
                @(negedge clk);
                assert (!done) else begin
                    $error("done: exp: %b, rcv: %b", 1'b0, done);
                end
                assert (!led) else begin
                    $error("led: exp: %b, rcv: %b", 1'b0, led);
                end
            end
            
        end
    join
endtask


/* Clock generation */

initial begin
    clk = 1'b0;

    forever begin
        clk = #5ns ~clk;
    end
end


/* Test */

initial begin
    trigger = 1'b0;
    en = 1'b0;

    reset();

    test_non_triggered_fsm();
    test_triggered_fsm();

    en = 1'b1;
    test_triggered_fsm();

    $finish();
end

endmodule
