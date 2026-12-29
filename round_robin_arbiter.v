// 4-request round-robin arbiter
// grant[0] maps to requester 0. Reset gives requester 0 first priority.

module round_robin_arbiter (
    input wire clk,
    input wire reset,
    input wire [3:0] req,
    output reg [3:0] grant
);

reg [1:0] priority_ptr;

always @(*) begin
    grant = 4'b0000;
    case (priority_ptr)
        2'd0: begin
            if      (req[0]) grant = 4'b0001;
            else if (req[1]) grant = 4'b0010;
            else if (req[2]) grant = 4'b0100;
            else if (req[3]) grant = 4'b1000;
        end
        2'd1: begin
            if      (req[1]) grant = 4'b0010;
            else if (req[2]) grant = 4'b0100;
            else if (req[3]) grant = 4'b1000;
            else if (req[0]) grant = 4'b0001;
        end
        2'd2: begin
            if      (req[2]) grant = 4'b0100;
            else if (req[3]) grant = 4'b1000;
            else if (req[0]) grant = 4'b0001;
            else if (req[1]) grant = 4'b0010;
        end
        2'd3: begin
            if      (req[3]) grant = 4'b1000;
            else if (req[0]) grant = 4'b0001;
            else if (req[1]) grant = 4'b0010;
            else if (req[2]) grant = 4'b0100;
        end
        default: grant = 4'b0000;
    endcase
end

always @(posedge clk or posedge reset) begin
    if (reset)
        priority_ptr <= 2'd0;
    else begin
        case (grant)
            4'b0001: priority_ptr <= 2'd1;
            4'b0010: priority_ptr <= 2'd2;
            4'b0100: priority_ptr <= 2'd3;
            4'b1000: priority_ptr <= 2'd0;
            default: priority_ptr <= priority_ptr;
        endcase
    end
end

endmodule
