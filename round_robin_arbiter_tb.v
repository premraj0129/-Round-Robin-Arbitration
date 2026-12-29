`timescale 1ns/1ps

module round_robin_arbiter_tb;

reg clk;
reg reset;
reg [3:0] req;
wire [3:0] grant;

round_robin_arbiter uut (
    .clk(clk),
    .reset(reset),
    .req(req),
    .grant(grant)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("round_robin_waveform.vcd");
    $dumpvars(0, round_robin_arbiter_tb);

    clk = 1'b0;
    reset = 1'b1;
    req = 4'b0000;

    #12;
    reset = 1'b0;
    req = 4'b1111;

    repeat (8) begin
        @(posedge clk);
        #1;
        $display("time=%0t req=%b grant=%b priority_ptr=%0d",
                 $time, req, grant, uut.priority_ptr);
    end

    #5;
    $finish;
end

endmodule
