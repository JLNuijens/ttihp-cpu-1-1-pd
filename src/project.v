/*
 * Copyright (c) 2026 Axiom 1 Technology, LLC
 * SPDX-License-Identifier: Apache-2.0
 *
 * ONE CPU 1.1 — potential-difference version.
 * The clock pin is on the template. It is not in the computation.
 * The positive pins minus the negative pins is the result.
 * Nothing is stored.
 */
`default_nettype none

module tt_um_jlnuijens_one11_pd (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
  // Template pins. Not used by the computation.
  wire _unused = &{clk, rst_n, 1'b0};

  wire [7:0] pos = uio_in;
  wire [7:0] neg = ui_in;

  function automatic [8:0] wsum;
    input [7:0] b;
    integer i;
    begin
      wsum = 9'd0;
      for (i = 0; i < 8; i = i + 1)
        if (b[i]) wsum = wsum + (9'd1 << i);
    end
  endfunction

  wire [8:0] pos_w = wsum(pos);
  wire [8:0] neg_w = wsum(neg);
  // Full difference is -255 to +255. The pin carries the low 8 bits.
  wire signed [9:0] diff = $signed({1'b0, pos_w}) - $signed({1'b0, neg_w});

  // 32 bases. Base k returns the positive byte plus k. Combinational.
  wire [7:0] base_b [0:31];
  genvar k;
  generate
    for (k = 0; k < 32; k = k + 1) begin : bases
      assign base_b[k] = pos + k[7:0];
    end
  endgenerate

  wire [7:0] base_mix =
      base_b[0]  ^ base_b[1]  ^ base_b[2]  ^ base_b[3]  ^
      base_b[4]  ^ base_b[5]  ^ base_b[6]  ^ base_b[7]  ^
      base_b[8]  ^ base_b[9]  ^ base_b[10] ^ base_b[11] ^
      base_b[12] ^ base_b[13] ^ base_b[14] ^ base_b[15] ^
      base_b[16] ^ base_b[17] ^ base_b[18] ^ base_b[19] ^
      base_b[20] ^ base_b[21] ^ base_b[22] ^ base_b[23] ^
      base_b[24] ^ base_b[25] ^ base_b[26] ^ base_b[27] ^
      base_b[28] ^ base_b[29] ^ base_b[30] ^ base_b[31];

  assign uo_out  = ena ? diff[7:0] : 8'd0;
  // The positive rail stays an input. The base mix is not driven onto the pins.
  assign uio_out = ena ? base_mix : 8'd0;
  assign uio_oe  = 8'h00;
endmodule

`default_nettype wire
