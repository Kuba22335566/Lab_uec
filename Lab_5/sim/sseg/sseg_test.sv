module sseg_test();

    logic [3:0] sseg_an;
    logic [6:0] sseg_ca;
    logic enabled;
    logic rst_n;
    logic clk;
    logic [3:0] digit0;
    logic [3:0] digit1;
    logic [3:0] digit2;
    logic [3:0] digit3;
    logic [6:0] expected_val;
    sseg u_sseg(
        .clk,
        .digit0,
        .digit1,
        .digit2,
        .digit3,
        .enabled,
        .rst_n,
        .sseg_an,
        .sseg_ca
    );

    initial begin
        clk = 1'b0;
    
        forever begin
            clk = #5ns ~clk;
        end
    end

    initial begin
        enabled =1'b1;
        rst_n   =1'b0;
        @(negedge clk);
        rst_n   =1'b1;
        digit0  =4'b0001;
        digit1  =4'b0010;
        digit2  =4'b0100;
        digit3  =4'b1000;
        for(int i=0;i<8;i++)begin
            @(negedge clk);
        end
        $finish;
    end



endmodule