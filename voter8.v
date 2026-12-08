// voter8.v
module voter8 (
    input  wire [7:0] a, b, c,
    output wire [7:0] y,
    output wire       err    // any copy disagrees
);
    assign y   = (a & b) | (b & c) | (a & c);
    assign err = |((a ^ b) | (b ^ c) | (a ^ c));
endmodule