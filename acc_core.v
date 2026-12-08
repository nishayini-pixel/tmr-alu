// acc_core.v
module acc_core (
    input  wire       clk, rst, en,
    input  wire [2:0] op,
    input  wire [7:0] operand,
    input  wire [7:0] fb,       // value the ALU operates on
    output reg  [7:0] acc
);
    reg [7:0] nxt;
    always @* begin
        case (op)
            3'd0: nxt = fb + operand;
            3'd1: nxt = fb - operand;
            3'd2: nxt = fb & operand;
            3'd3: nxt = fb | operand;
            3'd4: nxt = fb ^ operand;
            3'd5: nxt = fb << 1;
            3'd6: nxt = fb >> 1;
            default: nxt = operand;   // load
        endcase
    end
    always @(posedge clk)
        if (rst)     acc <= 8'h00;
        else if (en) acc <= nxt;
endmodule