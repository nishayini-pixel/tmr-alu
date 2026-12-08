// acc_tmr.v
module acc_tmr #(parameter VOTED_FB = 1) (
    input  wire       clk, rst, en,
    input  wire [2:0] op,
    input  wire [7:0] operand,
    output wire [7:0] y,
    output wire       err
);
    wire [7:0] a0, a1, a2, v;
    voter8 vt (.a(a0), .b(a1), .c(a2), .y(v), .err(err));
    assign y = v;

    (* DONT_TOUCH = "true" *) acc_core c0 (.clk(clk), .rst(rst), .en(en), .op(op),
        .operand(operand), .fb(VOTED_FB ? v : a0), .acc(a0));
    (* DONT_TOUCH = "true" *) acc_core c1 (.clk(clk), .rst(rst), .en(en), .op(op),
        .operand(operand), .fb(VOTED_FB ? v : a1), .acc(a1));
    (* DONT_TOUCH = "true" *) acc_core c2 (.clk(clk), .rst(rst), .en(en), .op(op),
        .operand(operand), .fb(VOTED_FB ? v : a2), .acc(a2));
endmodule