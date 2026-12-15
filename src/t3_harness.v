module n_shift1b_Bbhv_1
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg shift;
  reg n4684;
  assign o = shift; //(module output)
  /*# generated.vhdl:876:16 */
  always @*
    shift = n4684; // (isignal)
  initial
    shift = 1'b0;
  /*# generated.vhdl:882:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4684 <= 1'b0;
    else
      n4684 <= i;
endmodule

module serialmemorymasterif_Brtl
  (input  clk,
   input  rst,
   output [7:0] doe,
   output [7:0] dmo,
   input  [7:0] dmi,
   input  [1:0] cmd,
   input  [15:0] addr,
   output [23:0] dso);
  wire [3:0] s;
  wire [3:0] sn;
  wire [15:0] a;
  wire [15:0] aff;
  wire [23:0] so;
  wire [23:0] soff;
  wire n4567;
  wire n4569;
  wire [3:0] n4570;
  wire n4573;
  wire n4575;
  wire n4577;
  wire n4579;
  wire n4581;
  wire n4583;
  wire n4585;
  wire n4587;
  wire [3:0] n4588;
  wire n4591;
  wire [8:0] n4592;
  reg [3:0] n4600;
  wire n4605;
  wire n4606;
  wire n4607;
  wire n4608;
  wire n4609;
  wire n4610;
  wire n4611;
  wire n4612;
  wire n4613;
  wire [7:0] n4614;
  wire n4615;
  wire n4616;
  wire n4617;
  wire n4618;
  wire n4619;
  wire n4620;
  wire n4621;
  wire n4622;
  wire [7:0] n4623;
  wire n4625;
  wire [7:0] n4626;
  wire n4628;
  wire [7:0] n4629;
  wire n4631;
  wire n4633;
  wire n4635;
  wire n4637;
  wire [15:0] n4638;
  wire [23:0] n4639;
  wire n4641;
  wire n4643;
  wire [8:0] n4644;
  reg [7:0] n4648;
  reg [7:0] n4651;
  reg [23:0] n4654;
  reg [15:0] n4656;
  wire [7:0] n4658;
  reg [7:0] n4659;
  wire [7:0] n4661;
  reg [7:0] n4662;
  wire [7:0] n4664;
  reg [7:0] n4665;
  wire [23:0] n4672;
  reg [3:0] n4673;
  reg [15:0] n4674;
  reg [23:0] n4675;
  assign doe = n4648; //(module output)
  assign dmo = n4651; //(module output)
  assign dso = n4654; //(module output)
  /*# generated.vhdl:2798:16 */
  assign s = n4673; // (signal)
  /*# generated.vhdl:2798:19 */
  assign sn = n4600; // (signal)
  /*# generated.vhdl:2804:16 */
  assign a = n4656; // (signal)
  /*# generated.vhdl:2804:19 */
  assign aff = n4674; // (signal)
  /*# generated.vhdl:2805:16 */
  assign so = n4672; // (signal)
  /*# generated.vhdl:2805:20 */
  assign soff = n4675; // (signal)
  /*# generated.vhdl:2826:17 */
  assign n4567 = s == 4'b0000;
  /*# generated.vhdl:2827:46 */
  assign n4569 = cmd[1]; // extract
  /*# generated.vhdl:2827:38 */
  assign n4570 = n4569 ? 4'b0010 : 4'b0001;
  /*# generated.vhdl:2827:17 */
  assign n4573 = s == 4'b0001;
  /*# generated.vhdl:2828:17 */
  assign n4575 = s == 4'b0010;
  /*# generated.vhdl:2829:17 */
  assign n4577 = s == 4'b0011;
  /*# generated.vhdl:2830:17 */
  assign n4579 = s == 4'b0100;
  /*# generated.vhdl:2831:17 */
  assign n4581 = s == 4'b0101;
  /*# generated.vhdl:2832:17 */
  assign n4583 = s == 4'b0110;
  /*# generated.vhdl:2833:17 */
  assign n4585 = s == 4'b0111;
  /*# generated.vhdl:2834:47 */
  assign n4587 = cmd[0]; // extract
  /*# generated.vhdl:2834:39 */
  assign n4588 = n4587 ? 4'b0000 : 4'b1000;
  /*# generated.vhdl:2834:17 */
  assign n4591 = s == 4'b1000;
  /*# generated.vhdl:2825:13 */
  assign n4592 = {n4591, n4585, n4583, n4581, n4579, n4577, n4575, n4573, n4567};
  /*# generated.vhdl:2825:13 */
  always @*
    case (n4592)
      9'b100000000: n4600 = n4588;
      9'b010000000: n4600 = 4'b1000;
      9'b001000000: n4600 = 4'b0111;
      9'b000100000: n4600 = 4'b0110;
      9'b000010000: n4600 = 4'b0101;
      9'b000001000: n4600 = 4'b0100;
      9'b000000100: n4600 = 4'b0011;
      9'b000000010: n4600 = n4570;
      9'b000000001: n4600 = 4'b0001;
      default: n4600 = s;
    endcase
  /*# generated.vhdl:2852:17 */
  assign n4605 = s == 4'b0000;
  /*# generated.vhdl:2855:42 */
  assign n4606 = cmd[1]; // extract
  /*# generated.vhdl:2855:42 */
  assign n4607 = cmd[1]; // extract
  /*# generated.vhdl:2855:42 */
  assign n4608 = cmd[1]; // extract
  /*# generated.vhdl:2855:42 */
  assign n4609 = cmd[1]; // extract
  /*# generated.vhdl:2855:42 */
  assign n4610 = cmd[1]; // extract
  /*# generated.vhdl:2855:42 */
  assign n4611 = cmd[1]; // extract
  /*# generated.vhdl:2855:42 */
  assign n4612 = cmd[1]; // extract
  /*# generated.vhdl:2855:42 */
  assign n4613 = cmd[1]; // extract
  /*# generated.vhdl:2855:28 */
  assign n4614 = {n4606, n4607, n4608, n4609, n4610, n4611, n4612, n4613};
  /*# generated.vhdl:2856:42 */
  assign n4615 = cmd[1]; // extract
  /*# generated.vhdl:2856:42 */
  assign n4616 = cmd[1]; // extract
  /*# generated.vhdl:2856:42 */
  assign n4617 = cmd[1]; // extract
  /*# generated.vhdl:2856:42 */
  assign n4618 = cmd[1]; // extract
  /*# generated.vhdl:2856:42 */
  assign n4619 = cmd[1]; // extract
  /*# generated.vhdl:2856:42 */
  assign n4620 = cmd[1]; // extract
  /*# generated.vhdl:2856:42 */
  assign n4621 = cmd[1]; // extract
  /*# generated.vhdl:2856:42 */
  assign n4622 = cmd[1]; // extract
  /*# generated.vhdl:2856:28 */
  assign n4623 = {n4615, n4616, n4617, n4618, n4619, n4620, n4621, n4622};
  /*# generated.vhdl:2854:17 */
  assign n4625 = s == 4'b0001;
  /*# generated.vhdl:2863:37 */
  assign n4626 = aff[7:0]; // extract
  /*# generated.vhdl:2859:17 */
  assign n4628 = s == 4'b0010;
  /*# generated.vhdl:2868:37 */
  assign n4629 = aff[15:8]; // extract
  /*# generated.vhdl:2864:17 */
  assign n4631 = s == 4'b0011;
  /*# generated.vhdl:2869:17 */
  assign n4633 = s == 4'b0100;
  /*# generated.vhdl:2870:17 */
  assign n4635 = s == 4'b0101;
  /*# generated.vhdl:2872:17 */
  assign n4637 = s == 4'b0110;
  /*# generated.vhdl:2876:38 */
  assign n4638 = soff[15:0]; // extract
  /*# generated.vhdl:2876:32 */
  assign n4639 = {dmi, n4638};
  /*# generated.vhdl:2874:17 */
  assign n4641 = s == 4'b0111;
  /*# generated.vhdl:2877:17 */
  assign n4643 = s == 4'b1000;
  /*# generated.vhdl:2851:13 */
  assign n4644 = {n4643, n4641, n4637, n4635, n4633, n4631, n4628, n4625, n4605};
  /*# generated.vhdl:2851:13 */
  always @*
    case (n4644)
      9'b100000000: n4648 = 8'b00000000;
      9'b010000000: n4648 = 8'b00000000;
      9'b001000000: n4648 = 8'b00000000;
      9'b000100000: n4648 = 8'b00000000;
      9'b000010000: n4648 = 8'b00000000;
      9'b000001000: n4648 = 8'b11111111;
      9'b000000100: n4648 = 8'b11111111;
      9'b000000010: n4648 = n4614;
      9'b000000001: n4648 = 8'b00000000;
      default: n4648 = 8'b00000000;
    endcase
  /*# generated.vhdl:2851:13 */
  always @*
    case (n4644)
      9'b100000000: n4651 = 8'b00000000;
      9'b010000000: n4651 = 8'b00000000;
      9'b001000000: n4651 = 8'b00000000;
      9'b000100000: n4651 = 8'b00000000;
      9'b000010000: n4651 = 8'b00000000;
      9'b000001000: n4651 = n4629;
      9'b000000100: n4651 = n4626;
      9'b000000010: n4651 = n4623;
      9'b000000001: n4651 = 8'b00000000;
      default: n4651 = 8'b00000000;
    endcase
  /*# generated.vhdl:2851:13 */
  always @*
    case (n4644)
      9'b100000000: n4654 = soff;
      9'b010000000: n4654 = n4639;
      9'b001000000: n4654 = 24'b000000000000000000000000;
      9'b000100000: n4654 = 24'b000000000000000000000000;
      9'b000010000: n4654 = 24'b000000000000000000000000;
      9'b000001000: n4654 = 24'b000000000000000000000000;
      9'b000000100: n4654 = 24'b000000000000000000000000;
      9'b000000010: n4654 = 24'b000000000000000000000000;
      9'b000000001: n4654 = 24'b000000000000000000000000;
      default: n4654 = 24'b000000000000000000000000;
    endcase
  /*# generated.vhdl:2851:13 */
  always @*
    case (n4644)
      9'b100000000: n4656 = aff;
      9'b010000000: n4656 = aff;
      9'b001000000: n4656 = aff;
      9'b000100000: n4656 = aff;
      9'b000010000: n4656 = aff;
      9'b000001000: n4656 = aff;
      9'b000000100: n4656 = aff;
      9'b000000010: n4656 = addr;
      9'b000000001: n4656 = aff;
      default: n4656 = aff;
    endcase
  /*# generated.vhdl:2805:16 */
  assign n4658 = soff[7:0]; // extract
  /*# generated.vhdl:2851:13 */
  always @*
    case (n4644)
      9'b100000000: n4659 = n4658;
      9'b010000000: n4659 = n4658;
      9'b001000000: n4659 = n4658;
      9'b000100000: n4659 = dmi;
      9'b000010000: n4659 = n4658;
      9'b000001000: n4659 = n4658;
      9'b000000100: n4659 = n4658;
      9'b000000010: n4659 = n4658;
      9'b000000001: n4659 = 8'b00000000;
      default: n4659 = n4658;
    endcase
  /*# generated.vhdl:2805:16 */
  assign n4661 = soff[15:8]; // extract
  /*# generated.vhdl:2851:13 */
  always @*
    case (n4644)
      9'b100000000: n4662 = n4661;
      9'b010000000: n4662 = n4661;
      9'b001000000: n4662 = dmi;
      9'b000100000: n4662 = n4661;
      9'b000010000: n4662 = n4661;
      9'b000001000: n4662 = n4661;
      9'b000000100: n4662 = n4661;
      9'b000000010: n4662 = n4661;
      9'b000000001: n4662 = 8'b00000000;
      default: n4662 = n4661;
    endcase
  /*# generated.vhdl:2805:16 */
  assign n4664 = soff[23:16]; // extract
  /*# generated.vhdl:2851:13 */
  always @*
    case (n4644)
      9'b100000000: n4665 = n4664;
      9'b010000000: n4665 = dmi;
      9'b001000000: n4665 = n4664;
      9'b000100000: n4665 = n4664;
      9'b000010000: n4665 = n4664;
      9'b000001000: n4665 = n4664;
      9'b000000100: n4665 = n4664;
      9'b000000010: n4665 = n4664;
      9'b000000001: n4665 = 8'b00000000;
      default: n4665 = n4664;
    endcase
  /*# generated.vhdl:2805:16 */
  assign n4672 = {n4665, n4662, n4659};
  /*# generated.vhdl:2815:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4673 <= 4'b0000;
    else
      n4673 <= sn;
  /*# generated.vhdl:2815:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4674 <= 16'b0000000000000000;
    else
      n4674 <= a;
  /*# generated.vhdl:2815:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4675 <= 24'b000000000000000000000000;
    else
      n4675 <= so;
endmodule

module edge_Bbehavioral_444d4678962b430a220e65fc651441febdde9a5b
  (input  clk,
   input  i,
   output o);
  reg prev;
  wire n4543;
  wire n4544;
  reg n4548;
  reg n4549;
  assign o = n4548; //(module output)
  /*# generated.vhdl:578:16 */
  always @*
    prev = n4549; // (isignal)
  initial
    prev = 1'b0;
  /*# generated.vhdl:605:27 */
  assign n4543 = ~i;
  /*# generated.vhdl:605:34 */
  assign n4544 = n4543 & prev;
  /*# generated.vhdl:603:17 */
  always @(posedge clk)
    n4548 <= n4544;
  initial
    n4548 = 1'b0;
  /*# generated.vhdl:603:17 */
  always @(posedge clk)
    n4549 <= i;
  initial
    n4549 = 1'b0;
endmodule

module addressresolutionengine_Brtl
  (input  clk,
   input  rst,
   input  en,
   output [7:0] addr,
   input  [7:0] din,
   input  [1:0] i_d,
   input  [7:0] i_p,
   output [7:0] o_p);
  wire [2:0] s;
  wire [2:0] sn;
  wire [2:0] cd;
  wire [2:0] cdn;
  wire [7:0] op;
  wire [7:0] opn;
  wire [2:0] n4476;
  wire n4479;
  wire n4482;
  wire [2:0] n4483;
  wire n4486;
  wire [1:0] n4489;
  wire [2:0] n4490;
  wire n4491;
  wire [2:0] n4492;
  wire n4495;
  wire n4497;
  wire n4499;
  wire [2:0] n4500;
  wire n4503;
  wire [4:0] n4504;
  reg [2:0] n4507;
  wire n4511;
  wire [2:0] n4513;
  wire n4515;
  wire [2:0] n4517;
  wire n4519;
  wire n4521;
  wire n4523;
  wire [4:0] n4524;
  reg [7:0] n4527;
  reg [2:0] n4530;
  reg [7:0] n4532;
  reg [2:0] n4534;
  reg [2:0] n4535;
  reg [7:0] n4536;
  assign addr = n4527; //(module output)
  assign o_p = op; //(module output)
  /*# generated.vhdl:2304:12 */
  assign s = n4534; // (signal)
  /*# generated.vhdl:2304:15 */
  assign sn = n4507; // (signal)
  /*# generated.vhdl:2306:12 */
  assign cd = n4535; // (signal)
  /*# generated.vhdl:2306:16 */
  assign cdn = n4530; // (signal)
  /*# generated.vhdl:2307:12 */
  assign op = n4536; // (signal)
  /*# generated.vhdl:2307:16 */
  assign opn = n4532; // (signal)
  /*# generated.vhdl:2327:35 */
  assign n4476 = en ? 3'b001 : 3'b000;
  /*# generated.vhdl:2327:13 */
  assign n4479 = s == 3'b000;
  /*# generated.vhdl:2328:44 */
  assign n4482 = $unsigned(i_d) > $unsigned(2'b01);
  /*# generated.vhdl:2328:35 */
  assign n4483 = n4482 ? 3'b010 : 3'b011;
  /*# generated.vhdl:2328:13 */
  assign n4486 = s == 3'b001;
  /*# generated.vhdl:2329:49 */
  assign n4489 = i_d - 2'b01;
  /*# generated.vhdl:2329:44 */
  assign n4490 = {1'b0, n4489};  // uext
  /*# generated.vhdl:2329:44 */
  assign n4491 = cd == n4490;
  /*# generated.vhdl:2329:36 */
  assign n4492 = n4491 ? 3'b011 : 3'b010;
  /*# generated.vhdl:2329:13 */
  assign n4495 = s == 3'b010;
  /*# generated.vhdl:2330:13 */
  assign n4497 = s == 3'b011;
  /*# generated.vhdl:2331:43 */
  assign n4499 = ~en;
  /*# generated.vhdl:2331:35 */
  assign n4500 = n4499 ? 3'b000 : 3'b100;
  /*# generated.vhdl:2331:13 */
  assign n4503 = s == 3'b100;
  /*# generated.vhdl:2326:9 */
  assign n4504 = {n4503, n4497, n4495, n4486, n4479};
  /*# generated.vhdl:2326:9 */
  always @*
    case (n4504)
      5'b10000: n4507 = n4500;
      5'b01000: n4507 = 3'b100;
      5'b00100: n4507 = n4492;
      5'b00010: n4507 = n4483;
      5'b00001: n4507 = n4476;
      default: n4507 = 3'bX;
    endcase
  /*# generated.vhdl:2342:13 */
  assign n4511 = s == 3'b000;
  /*# generated.vhdl:2346:27 */
  assign n4513 = cd + 3'b001;
  /*# generated.vhdl:2343:13 */
  assign n4515 = s == 3'b001;
  /*# generated.vhdl:2350:27 */
  assign n4517 = cd + 3'b001;
  /*# generated.vhdl:2347:13 */
  assign n4519 = s == 3'b010;
  /*# generated.vhdl:2351:13 */
  assign n4521 = s == 3'b011;
  /*# generated.vhdl:2357:13 */
  assign n4523 = s == 3'b100;
  /*# generated.vhdl:2341:9 */
  assign n4524 = {n4523, n4521, n4519, n4515, n4511};
  /*# generated.vhdl:2341:9 */
  always @*
    case (n4524)
      5'b10000: n4527 = 8'b00000000;
      5'b01000: n4527 = din;
      5'b00100: n4527 = din;
      5'b00010: n4527 = i_p;
      5'b00001: n4527 = 8'b00000000;
      default: n4527 = 8'bX;
    endcase
  /*# generated.vhdl:2341:9 */
  always @*
    case (n4524)
      5'b10000: n4530 = cd;
      5'b01000: n4530 = cd;
      5'b00100: n4530 = n4517;
      5'b00010: n4530 = n4513;
      5'b00001: n4530 = cd;
      default: n4530 = 3'bX;
    endcase
  /*# generated.vhdl:2341:9 */
  always @*
    case (n4524)
      5'b10000: n4532 = op;
      5'b01000: n4532 = din;
      5'b00100: n4532 = op;
      5'b00010: n4532 = op;
      5'b00001: n4532 = op;
      default: n4532 = 8'bX;
    endcase
  /*# generated.vhdl:2316:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4534 <= 3'b000;
    else
      n4534 <= sn;
  /*# generated.vhdl:2316:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4535 <= 3'b000;
    else
      n4535 <= cdn;
  /*# generated.vhdl:2316:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4536 <= 8'b00000000;
    else
      n4536 <= opn;
endmodule

module phasedupdateguardif_Brtl
  (input  clk,
   input  rst,
   input  phase_allow,
   input  trq,
   output o);
  wire [1:0] s;
  wire [1:0] sn;
  wire req;
  wire reqff;
  wire n4426;
  wire [1:0] n4428;
  wire n4431;
  wire [1:0] n4433;
  wire n4436;
  wire n4438;
  wire [3:0] n4439;
  reg [1:0] n4442;
  wire n4446;
  wire n4448;
  wire n4450;
  wire n4451;
  wire n4453;
  wire [3:0] n4454;
  reg n4456;
  reg [1:0] n4458;
  reg n4459;
  assign o = reqff; //(module output)
  /*# generated.vhdl:1945:16 */
  assign s = n4458; // (signal)
  /*# generated.vhdl:1945:19 */
  assign sn = n4442; // (signal)
  /*# generated.vhdl:1948:16 */
  assign req = n4456; // (signal)
  /*# generated.vhdl:1948:21 */
  assign reqff = n4459; // (signal)
  /*# generated.vhdl:1967:17 */
  assign n4426 = s == 2'b00;
  /*# generated.vhdl:1968:39 */
  assign n4428 = trq ? 2'b10 : 2'b01;
  /*# generated.vhdl:1968:17 */
  assign n4431 = s == 2'b01;
  /*# generated.vhdl:1969:39 */
  assign n4433 = phase_allow ? 2'b11 : 2'b10;
  /*# generated.vhdl:1969:17 */
  assign n4436 = s == 2'b10;
  /*# generated.vhdl:1970:17 */
  assign n4438 = s == 2'b11;
  /*# generated.vhdl:1966:13 */
  assign n4439 = {n4438, n4436, n4431, n4426};
  /*# generated.vhdl:1966:13 */
  always @*
    case (n4439)
      4'b1000: n4442 = 2'b01;
      4'b0100: n4442 = n4433;
      4'b0010: n4442 = n4428;
      4'b0001: n4442 = 2'b01;
      default: n4442 = s;
    endcase
  /*# generated.vhdl:1980:17 */
  assign n4446 = s == 2'b00;
  /*# generated.vhdl:1982:17 */
  assign n4448 = s == 2'b01;
  /*# generated.vhdl:1983:17 */
  assign n4450 = s == 2'b10;
  /*# generated.vhdl:1985:28 */
  assign n4451 = ~reqff;
  /*# generated.vhdl:1984:17 */
  assign n4453 = s == 2'b11;
  /*# generated.vhdl:1979:13 */
  assign n4454 = {n4453, n4450, n4448, n4446};
  /*# generated.vhdl:1979:13 */
  always @*
    case (n4454)
      4'b1000: n4456 = n4451;
      4'b0100: n4456 = reqff;
      4'b0010: n4456 = reqff;
      4'b0001: n4456 = 1'b0;
      default: n4456 = reqff;
    endcase
  /*# generated.vhdl:1957:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4458 <= 2'b00;
    else
      n4458 <= sn;
  /*# generated.vhdl:1957:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4459 <= 1'b0;
    else
      n4459 <= req;
endmodule

module sramcrossoverif_Brtl
  (input  sel,
   input  taw,
   input  [7:0] taa,
   input  [7:0] tai,
   output [7:0] tao,
   input  tbw,
   input  [7:0] tba,
   input  [7:0] tbi,
   output [7:0] tbo,
   output saw,
   output [7:0] saa,
   output [7:0] sai,
   input  [7:0] sao,
   output sbw,
   output [7:0] sba,
   output [7:0] sbi,
   input  [7:0] sbo);
  wire [7:0] n4405;
  wire [7:0] n4406;
  wire n4407;
  wire [7:0] n4408;
  wire [7:0] n4409;
  wire n4410;
  wire [7:0] n4411;
  wire [7:0] n4412;
  assign tao = n4405; //(module output)
  assign tbo = n4406; //(module output)
  assign saw = n4407; //(module output)
  assign saa = n4408; //(module output)
  assign sai = n4409; //(module output)
  assign sbw = n4410; //(module output)
  assign sba = n4411; //(module output)
  assign sbi = n4412; //(module output)
  /*# generated.vhdl:2737:9 */
  assign n4405 = sel ? sbo : sao;
  /*# generated.vhdl:2737:9 */
  assign n4406 = sel ? sao : sbo;
  /*# generated.vhdl:2737:9 */
  assign n4407 = sel ? tbw : taw;
  /*# generated.vhdl:2737:9 */
  assign n4408 = sel ? tba : taa;
  /*# generated.vhdl:2737:9 */
  assign n4409 = sel ? tbi : tai;
  /*# generated.vhdl:2737:9 */
  assign n4410 = sel ? taw : tbw;
  /*# generated.vhdl:2737:9 */
  assign n4411 = sel ? taa : tba;
  /*# generated.vhdl:2737:9 */
  assign n4412 = sel ? tai : tbi;
endmodule

module srammergeif_Brtl
  (input  clk,
   input  rst,
   input  t_w,
   input  [7:0] t_a,
   input  [7:0] t_i,
   output [7:0] t_o,
   output s0w,
   output [6:0] s0a,
   output [7:0] s0i,
   input  [7:0] s0o,
   output s1w,
   output [6:0] s1a,
   output [7:0] s1i,
   input  [7:0] s1o);
  wire sel;
  wire seld;
  wire n4379;
  wire [6:0] n4380;
  wire [6:0] n4381;
  wire n4383;
  wire [6:0] n4385;
  wire [7:0] n4387;
  wire n4389;
  wire [6:0] n4391;
  wire [7:0] n4393;
  wire [7:0] n4394;
  assign t_o = n4394; //(module output)
  assign s0w = n4383; //(module output)
  assign s0a = n4385; //(module output)
  assign s0i = n4387; //(module output)
  assign s1w = n4389; //(module output)
  assign s1a = n4391; //(module output)
  assign s1i = n4393; //(module output)
  /*# generated.vhdl:2582:12 */
  assign sel = n4379; // (signal)
  /*# generated.vhdl:2584:5 */
  n_shift1b_Bbhv_1 sel_shift (
    .clk(clk),
    .rst(rst),
    .i(sel),
    .o(seld));
  /*# generated.vhdl:2596:20 */
  assign n4379 = t_a[7]; // extract
  /*# generated.vhdl:2601:23 */
  assign n4380 = t_a[6:0]; // extract
  /*# generated.vhdl:2608:23 */
  assign n4381 = t_a[6:0]; // extract
  /*# generated.vhdl:2599:9 */
  assign n4383 = n4379 ? 1'b0 : t_w;
  /*# generated.vhdl:2599:9 */
  assign n4385 = n4379 ? 7'b0000000 : n4381;
  /*# generated.vhdl:2599:9 */
  assign n4387 = n4379 ? 8'b00000000 : t_i;
  /*# generated.vhdl:2599:9 */
  assign n4389 = n4379 ? t_w : 1'b0;
  /*# generated.vhdl:2599:9 */
  assign n4391 = n4379 ? n4380 : 7'b0000000;
  /*# generated.vhdl:2599:9 */
  assign n4393 = n4379 ? t_i : 8'b00000000;
  /*# generated.vhdl:2615:20 */
  assign n4394 = seld ? s1o : s0o;
endmodule

module n_delay_Bbhv_3
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg [2:0] shift;
  wire [1:0] n4360;
  wire [2:0] n4361;
  wire n4366;
  wire n4367;
  reg [2:0] n4368;
  assign o = n4367; //(module output)
  /*# generated.vhdl:911:16 */
  always @*
    shift = n4368; // (isignal)
  initial
    shift = 3'b000;
  /*# generated.vhdl:920:49 */
  assign n4360 = shift[2:1]; // extract
  /*# generated.vhdl:917:13 */
  assign n4361 = {i, n4360};
  /*# generated.vhdl:928:15 */
  assign n4366 = |(shift);
  /*# generated.vhdl:928:25 */
  assign n4367 = n4366 | i;
  /*# generated.vhdl:917:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4368 <= 3'b000;
    else
      n4368 <= n4361;
endmodule

module edger_Bbehavioral_444d4678962b430a220e65fc651441febdde9a5b
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4345;
  wire n4346;
  reg n4354;
  reg n4355;
  assign o = n4354; //(module output)
  /*# generated.vhdl:630:16 */
  always @*
    prev = n4355; // (isignal)
  initial
    prev = 1'b0;
  /*# generated.vhdl:666:27 */
  assign n4345 = ~i;
  /*# generated.vhdl:666:34 */
  assign n4346 = n4345 & prev;
  /*# generated.vhdl:664:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4354 <= 1'b0;
    else
      n4354 <= n4346;
  /*# generated.vhdl:664:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4355 <= 1'b0;
    else
      n4355 <= i;
endmodule

module uartclkif_Brtl
  (input  clk,
   input  rst,
   input  en,
   input  [23:0] ticks,
   output cx,
   output cy);
  wire [15:0] cdc;
  wire [23:0] n4295;
  wire [23:0] n4296;
  wire n4297;
  wire [30:0] n4298;
  wire [30:0] n4300;
  wire [23:0] n4301;
  wire [23:0] n4303;
  wire [23:0] n4304;
  wire n4305;
  wire n4308;
  wire [15:0] n4310;
  wire n4313;
  wire n4315;
  wire [15:0] n4317;
  wire n4319;
  wire n4322;
  wire [15:0] n4325;
  reg n4336;
  reg n4337;
  reg [15:0] n4338;
  assign cx = n4336; //(module output)
  assign cy = n4337; //(module output)
  /*# generated.vhdl:1387:12 */
  assign cdc = n4338; // (signal)
  /*# generated.vhdl:1400:45 */
  assign n4295 = ticks - 24'b000000000000000000000001;
  /*# generated.vhdl:1400:28 */
  assign n4296 = {8'b0, cdc};  // uext
  /*# generated.vhdl:1400:28 */
  assign n4297 = n4296 == n4295;
  /*# generated.vhdl:1404:50 */
  assign n4298 = {7'b0, ticks};  // uext
  /*# generated.vhdl:1404:50 */
  assign n4300 = n4298 / 31'b0000000000000000000000000000010; // udiv
  /*# generated.vhdl:1404:50 */
  assign n4301 = n4300[23:0];  // trunc
  /*# generated.vhdl:1404:53 */
  assign n4303 = n4301 - 24'b000000000000000000000001;
  /*# generated.vhdl:1404:32 */
  assign n4304 = {8'b0, cdc};  // uext
  /*# generated.vhdl:1404:32 */
  assign n4305 = n4304 == n4303;
  /*# generated.vhdl:1404:25 */
  assign n4308 = n4305 ? 1'b1 : 1'b0;
  /*# generated.vhdl:1408:36 */
  assign n4310 = cdc + 16'b0000000000000001;
  /*# generated.vhdl:1400:21 */
  assign n4313 = n4297 ? 1'b1 : 1'b0;
  /*# generated.vhdl:1400:21 */
  assign n4315 = n4297 ? 1'b0 : n4308;
  /*# generated.vhdl:1400:21 */
  assign n4317 = n4297 ? 16'b0000000000000000 : n4310;
  /*# generated.vhdl:1399:17 */
  assign n4319 = en ? n4313 : 1'b0;
  /*# generated.vhdl:1399:17 */
  assign n4322 = en ? n4315 : 1'b0;
  /*# generated.vhdl:1399:17 */
  assign n4325 = en ? n4317 : 16'b0000000000000000;
  /*# generated.vhdl:1395:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4336 <= 1'b0;
    else
      n4336 <= n4319;
  /*# generated.vhdl:1395:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4337 <= 1'b0;
    else
      n4337 <= n4322;
  /*# generated.vhdl:1395:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4338 <= 16'b0000000000000000;
    else
      n4338 <= n4325;
endmodule

module n_shift_Bbhv_1_8
  (input  clk,
   input  rst,
   input  [7:0] i,
   output [7:0] o);
  reg [7:0] shift;
  reg [7:0] n4289;
  assign o = shift; //(module output)
  /*# generated.vhdl:831:16 */
  always @*
    shift = n4289; // (isignal)
  initial
    shift = 8'b00000000;
  /*# generated.vhdl:838:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4289 <= 8'b00000000;
    else
      n4289 <= i;
endmodule

module gpsmiconverter_Brtl_1
  (input  clk,
   input  rst,
   input  gpsmi_o_en,
   input  [7:0] gpsmi_mm_i,
   output gpsmi_o,
   output [7:0] gpsmi_mm_o,
   output gpsmi_u,
   input  gpsmi_i);
  wire [7:0] gpsmiio;
  wire [7:0] shift;
  wire [3:0] cnt;
  wire tb;
  wire fn;
  wire n4214;
  wire n4216;
  wire n4225;
  wire [3:0] n4227;
  wire n4229;
  wire [6:0] n4230;
  wire [7:0] n4232;
  wire [3:0] n4234;
  wire n4235;
  wire n4238;
  wire n4239;
  wire n4242;
  wire [7:0] n4243;
  wire [3:0] n4244;
  wire n4245;
  wire n4247;
  wire [7:0] n4248;
  wire [3:0] n4249;
  wire n4250;
  wire n4252;
  wire [7:0] n4254;
  wire [3:0] n4256;
  wire n4258;
  localparam [7:0] n4273 = 8'bZ;
  localparam n4274 = 1'bZ;
  reg n4275;
  reg [7:0] n4276;
  reg [3:0] n4277;
  reg n4278;
  reg n4279;
  assign gpsmi_o = n4275; //(module output)
  assign gpsmi_mm_o = n4273; //(module output)
  assign gpsmi_u = n4274; //(module output)
  /*# generated.vhdl:3714:12 */
  assign shift = n4276; // (signal)
  /*# generated.vhdl:3715:12 */
  assign cnt = n4277; // (signal)
  /*# generated.vhdl:3717:12 */
  assign tb = n4278; // (signal)
  /*# generated.vhdl:3717:16 */
  assign fn = n4279; // (signal)
  /*# generated.vhdl:3724:17 */
  assign n4214 = fn ? 1'b0 : tb;
  /*# generated.vhdl:3723:17 */
  assign n4216 = gpsmi_o_en ? 1'b1 : n4214;
  /*# generated.vhdl:3729:9 */
  n_shift_Bbhv_1_8 proc_out_dshift (
    .clk(clk),
    .rst(rst),
    .i(gpsmi_mm_i),
    .o(gpsmiio));
  /*# generated.vhdl:3751:28 */
  assign n4225 = cnt == 4'b0000;
  /*# generated.vhdl:3753:36 */
  assign n4227 = cnt + 4'b0001;
  /*# generated.vhdl:3755:31 */
  assign n4229 = $unsigned(cnt) < $unsigned(4'b1001);
  /*# generated.vhdl:3756:45 */
  assign n4230 = shift[7:1]; // extract
  /*# generated.vhdl:3756:38 */
  assign n4232 = {1'b0, n4230};
  /*# generated.vhdl:3757:36 */
  assign n4234 = cnt + 4'b0001;
  /*# generated.vhdl:3758:41 */
  assign n4235 = shift[0]; // extract
  /*# generated.vhdl:3760:44 */
  assign n4238 = cnt == 4'b1000;
  /*# generated.vhdl:3760:35 */
  assign n4239 = n4238 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3755:21 */
  assign n4242 = n4229 ? n4235 : 1'b0;
  /*# generated.vhdl:3755:21 */
  assign n4243 = n4229 ? n4232 : shift;
  /*# generated.vhdl:3755:21 */
  assign n4244 = n4229 ? n4234 : cnt;
  /*# generated.vhdl:3755:21 */
  assign n4245 = n4229 ? n4239 : fn;
  /*# generated.vhdl:3751:21 */
  assign n4247 = n4225 ? 1'b1 : n4242;
  /*# generated.vhdl:3751:21 */
  assign n4248 = n4225 ? gpsmiio : n4243;
  /*# generated.vhdl:3751:21 */
  assign n4249 = n4225 ? n4227 : n4244;
  /*# generated.vhdl:3751:21 */
  assign n4250 = n4225 ? fn : n4245;
  /*# generated.vhdl:3750:17 */
  assign n4252 = tb ? n4247 : 1'b0;
  /*# generated.vhdl:3750:17 */
  assign n4254 = tb ? n4248 : 8'b00000000;
  /*# generated.vhdl:3750:17 */
  assign n4256 = tb ? n4249 : 4'b0000;
  /*# generated.vhdl:3750:17 */
  assign n4258 = tb ? n4250 : 1'b0;
  /*# generated.vhdl:3749:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4275 <= 1'b0;
    else
      n4275 <= n4252;
  /*# generated.vhdl:3749:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4276 <= 8'b00000000;
    else
      n4276 <= n4254;
  /*# generated.vhdl:3749:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4277 <= 4'b0000;
    else
      n4277 <= n4256;
  /*# generated.vhdl:3722:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4278 <= 1'b0;
    else
      n4278 <= n4216;
  /*# generated.vhdl:3749:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4279 <= 1'b0;
    else
      n4279 <= n4258;
endmodule

module gpsmiconverter_Brtl_0
  (input  clk,
   input  rst,
   input  gpsmi_o_en,
   input  [7:0] gpsmi_mm_i,
   output gpsmi_o,
   output [7:0] gpsmi_mm_o,
   output gpsmi_u,
   input  gpsmi_i);
  wire [7:0] shift;
  wire [3:0] cnt;
  wire tb;
  wire fn;
  wire gpsmiii;
  wire n4150;
  wire n4152;
  wire [3:0] n4161;
  wire [6:0] n4162;
  wire [7:0] n4163;
  wire n4166;
  wire n4167;
  wire n4170;
  wire [7:0] n4171;
  wire n4173;
  wire [7:0] n4175;
  wire n4177;
  wire [7:0] n4179;
  wire [3:0] n4181;
  wire n4183;
  localparam n4201 = 1'bZ;
  reg [7:0] n4202;
  reg n4203;
  reg [7:0] n4204;
  reg [3:0] n4205;
  reg n4206;
  reg n4207;
  assign gpsmi_o = n4201; //(module output)
  assign gpsmi_mm_o = n4202; //(module output)
  assign gpsmi_u = n4203; //(module output)
  /*# generated.vhdl:3714:12 */
  assign shift = n4204; // (signal)
  /*# generated.vhdl:3715:12 */
  assign cnt = n4205; // (signal)
  /*# generated.vhdl:3717:12 */
  assign tb = n4206; // (signal)
  /*# generated.vhdl:3717:16 */
  assign fn = n4207; // (signal)
  /*# generated.vhdl:3779:17 */
  assign n4150 = fn ? 1'b0 : tb;
  /*# generated.vhdl:3778:17 */
  assign n4152 = gpsmi_i ? 1'b1 : n4150;
  /*# generated.vhdl:3784:9 */
  n_shift1b_Bbhv_1 proc_in_inshift (
    .clk(clk),
    .rst(rst),
    .i(gpsmi_i),
    .o(gpsmiii));
  /*# generated.vhdl:3806:32 */
  assign n4161 = cnt + 4'b0001;
  /*# generated.vhdl:3807:45 */
  assign n4162 = shift[7:1]; // extract
  /*# generated.vhdl:3807:38 */
  assign n4163 = {gpsmiii, n4162};
  /*# generated.vhdl:3809:40 */
  assign n4166 = cnt == 4'b1000;
  /*# generated.vhdl:3809:31 */
  assign n4167 = n4166 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3810:28 */
  assign n4170 = cnt == 4'b1001;
  /*# generated.vhdl:3810:21 */
  assign n4171 = n4170 ? shift : n4202;
  /*# generated.vhdl:3810:21 */
  assign n4173 = n4170 ? 1'b1 : n4203;
  /*# generated.vhdl:3805:17 */
  assign n4175 = tb ? n4171 : 8'b00000000;
  /*# generated.vhdl:3805:17 */
  assign n4177 = tb ? n4173 : 1'b0;
  /*# generated.vhdl:3805:17 */
  assign n4179 = tb ? n4163 : 8'b00000000;
  /*# generated.vhdl:3805:17 */
  assign n4181 = tb ? n4161 : 4'b0000;
  /*# generated.vhdl:3805:17 */
  assign n4183 = tb ? n4167 : 1'b0;
  /*# generated.vhdl:3804:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4202 <= 8'b00000000;
    else
      n4202 <= n4175;
  /*# generated.vhdl:3804:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4203 <= 1'b0;
    else
      n4203 <= n4177;
  /*# generated.vhdl:3804:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4204 <= 8'b00000000;
    else
      n4204 <= n4179;
  /*# generated.vhdl:3804:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4205 <= 4'b0000;
    else
      n4205 <= n4181;
  /*# generated.vhdl:3777:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4206 <= 1'b0;
    else
      n4206 <= n4152;
  /*# generated.vhdl:3804:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4207 <= 1'b0;
    else
      n4207 <= n4183;
endmodule

module edger_Bbehavioral_5040372d2656ec5c7d07bb1171905cc70d066a1a
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4133;
  wire n4134;
  reg n4142;
  reg n4143;
  assign o = n4142; //(module output)
  /*# generated.vhdl:630:16 */
  always @*
    prev = n4143; // (isignal)
  initial
    prev = 1'b0;
  /*# generated.vhdl:653:33 */
  assign n4133 = ~prev;
  /*# generated.vhdl:653:28 */
  assign n4134 = i & n4133;
  /*# generated.vhdl:651:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4142 <= 1'b0;
    else
      n4142 <= n4134;
  /*# generated.vhdl:651:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4143 <= 1'b0;
    else
      n4143 <= i;
endmodule

module edger_Bbehavioral_618693d4c2afb4e3ef2e619ba31282512d1bc813
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4117;
  reg n4125;
  reg n4126;
  assign o = n4125; //(module output)
  /*# generated.vhdl:630:16 */
  always @*
    prev = n4126; // (isignal)
  initial
    prev = 1'b0;
  /*# generated.vhdl:640:28 */
  assign n4117 = i ^ prev;
  /*# generated.vhdl:638:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4125 <= 1'b0;
    else
      n4125 <= n4117;
  /*# generated.vhdl:638:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n4126 <= 1'b0;
    else
      n4126 <= i;
endmodule

module executionunit_Brtl
  (input  clk,
   input  rst,
   input  en,
   output [1:0] pc_cmd,
   output [15:0] pc_ovr,
   output [1:0] reg_cmd,
   output [7:0] reg_addr,
   output [7:0] reg_din,
   input  [7:0] reg_dout,
   input  [1:0] \ins_i[depth0] ,
   input  [1:0] \ins_i[depth1] ,
   input  [3:0] \ins_i[cmd] ,
   input  [7:0] \ins_i[param0] ,
   input  [7:0] \ins_i[param1] );
  wire [23:0] n3479;
  wire [3:0] phase;
  wire [7:0] temp;
  wire [7:0] tempff;
  wire [3:0] cmd_reg;
  wire [3:0] n3482;
  wire [3:0] n3490;
  wire [3:0] n3492;
  wire [7:0] n3494;
  wire [7:0] n3507;
  wire [7:0] n3508;
  wire [15:0] n3509;
  wire n3511;
  wire n3513;
  wire n3514;
  wire n3516;
  wire n3518;
  reg [1:0] n3521;
  reg [15:0] n3523;
  wire n3525;
  wire [7:0] n3526;
  wire n3528;
  wire [7:0] n3530;
  wire n3531;
  wire [1:0] n3532;
  wire n3535;
  wire [1:0] n3536;
  reg [1:0] n3538;
  reg [1:0] n3541;
  reg [7:0] n3543;
  wire n3545;
  wire [7:0] n3546;
  wire n3548;
  wire [7:0] n3549;
  wire [7:0] n3550;
  wire [7:0] n3551;
  wire n3553;
  wire [1:0] n3554;
  reg [1:0] n3557;
  reg [1:0] n3561;
  reg [7:0] n3563;
  reg [7:0] n3565;
  wire n3567;
  wire [7:0] n3568;
  wire n3570;
  wire [7:0] n3571;
  wire [7:0] n3572;
  wire [7:0] n3573;
  wire n3575;
  wire [1:0] n3576;
  reg [1:0] n3579;
  reg [1:0] n3583;
  reg [7:0] n3585;
  reg [7:0] n3587;
  wire n3589;
  wire [7:0] n3590;
  wire n3592;
  wire [7:0] n3593;
  wire [7:0] n3594;
  wire n3596;
  wire [1:0] n3597;
  reg [1:0] n3600;
  reg [1:0] n3603;
  reg [7:0] n3605;
  reg [7:0] n3607;
  wire n3609;
  wire [7:0] n3610;
  wire n3612;
  wire [7:0] n3613;
  wire [2:0] n3614;
  wire [30:0] n3615;
  wire [2:0] n3617;
  wire [2:0] n3618;
  wire n3623;
  wire [2:0] n3624;
  wire n3629;
  wire [2:0] n3630;
  wire n3635;
  wire [2:0] n3636;
  wire n3641;
  wire [2:0] n3642;
  wire [2:0] n3644;
  wire n3647;
  wire n3650;
  wire [2:0] n3651;
  wire [2:0] n3653;
  wire n3656;
  wire n3659;
  wire [5:0] n3660;
  reg [7:0] n3661;
  wire n3663;
  wire [7:0] n3664;
  wire [2:0] n3665;
  wire [30:0] n3666;
  wire [2:0] n3668;
  wire [2:0] n3669;
  wire n3674;
  wire [2:0] n3675;
  wire n3680;
  wire [2:0] n3681;
  wire [2:0] n3683;
  wire n3688;
  wire [2:0] n3689;
  reg [7:0] n3690;
  wire n3692;
  wire [2:0] n3693;
  reg [1:0] n3696;
  reg [1:0] n3701;
  reg [7:0] n3703;
  reg [7:0] n3705;
  reg [7:0] n3707;
  wire n3711;
  wire [7:0] n3712;
  wire n3714;
  wire [2:0] n3715;
  wire n3720;
  wire [1:0] n3721;
  wire n3724;
  wire [1:0] n3725;
  reg [1:0] n3727;
  reg [1:0] n3730;
  reg [7:0] n3732;
  wire n3736;
  wire n3738;
  wire n3740;
  wire n3742;
  wire [1:0] n3743;
  reg [1:0] n3746;
  reg [7:0] n3748;
  wire [9:0] n3749;
  reg [1:0] n3751;
  reg [15:0] n3753;
  reg [1:0] n3755;
  reg [7:0] n3757;
  reg [7:0] n3759;
  reg [7:0] n3760;
  wire [1:0] n3766;
  wire [15:0] n3769;
  wire [1:0] n3772;
  wire [7:0] n3775;
  wire [7:0] n3778;
  wire [7:0] n3780;
  reg [3:0] n3789;
  reg [7:0] n3790;
  reg [3:0] n3791;
  wire n3792;
  wire n3793;
  wire n3794;
  wire n3795;
  wire n3796;
  wire n3797;
  wire n3798;
  wire n3799;
  wire n3800;
  wire n3801;
  wire n3802;
  wire n3803;
  wire n3804;
  wire n3805;
  wire n3806;
  wire n3807;
  wire n3808;
  wire n3809;
  wire n3810;
  wire n3811;
  wire n3812;
  wire n3813;
  wire n3814;
  wire n3815;
  wire n3816;
  wire n3817;
  wire n3818;
  wire n3819;
  wire n3820;
  wire n3821;
  wire n3822;
  wire n3823;
  wire n3824;
  wire n3825;
  wire [7:0] n3826;
  wire n3827;
  wire n3828;
  wire n3829;
  wire n3830;
  wire n3831;
  wire n3832;
  wire n3833;
  wire n3834;
  wire n3835;
  wire n3836;
  wire n3837;
  wire n3838;
  wire n3839;
  wire n3840;
  wire n3841;
  wire n3842;
  wire n3843;
  wire n3844;
  wire n3845;
  wire n3846;
  wire n3847;
  wire n3848;
  wire n3849;
  wire n3850;
  wire n3851;
  wire n3852;
  wire n3853;
  wire n3854;
  wire n3855;
  wire n3856;
  wire n3857;
  wire n3858;
  wire n3859;
  wire n3860;
  wire [7:0] n3861;
  wire n3862;
  wire n3863;
  wire n3864;
  wire n3865;
  wire n3866;
  wire n3867;
  wire n3868;
  wire n3869;
  wire n3870;
  wire n3871;
  wire n3872;
  wire n3873;
  wire n3874;
  wire n3875;
  wire n3876;
  wire n3877;
  wire n3878;
  wire n3879;
  wire n3880;
  wire n3881;
  wire n3882;
  wire n3883;
  wire n3884;
  wire n3885;
  wire n3886;
  wire n3887;
  wire n3888;
  wire n3889;
  wire n3890;
  wire n3891;
  wire n3892;
  wire n3893;
  wire n3894;
  wire n3895;
  wire [7:0] n3896;
  wire n3897;
  wire n3898;
  wire n3899;
  wire n3900;
  wire n3901;
  wire n3902;
  wire n3903;
  wire n3904;
  wire n3905;
  wire n3906;
  wire n3907;
  wire n3908;
  wire n3909;
  wire n3910;
  wire n3911;
  wire n3912;
  wire n3913;
  wire n3914;
  wire n3915;
  wire n3916;
  wire n3917;
  wire n3918;
  wire n3919;
  wire n3920;
  wire n3921;
  wire n3922;
  wire n3923;
  wire n3924;
  wire n3925;
  wire n3926;
  wire n3927;
  wire n3928;
  wire n3929;
  wire n3930;
  wire [7:0] n3931;
  wire n3932;
  wire n3933;
  wire n3934;
  wire n3935;
  wire n3936;
  wire n3937;
  wire n3938;
  wire n3939;
  wire n3940;
  wire n3941;
  wire n3942;
  wire n3943;
  wire n3944;
  wire n3945;
  wire n3946;
  wire n3947;
  wire n3948;
  wire n3949;
  wire n3950;
  wire n3951;
  wire n3952;
  wire n3953;
  wire n3954;
  wire n3955;
  wire n3956;
  wire n3957;
  wire n3958;
  wire n3959;
  wire n3960;
  wire n3961;
  wire n3962;
  wire n3963;
  wire n3964;
  wire n3965;
  wire n3966;
  wire [7:0] n3967;
  wire n3968;
  wire n3969;
  wire n3970;
  wire n3971;
  wire n3972;
  wire n3973;
  wire n3974;
  wire n3975;
  wire n3976;
  wire n3977;
  wire n3978;
  wire n3979;
  wire n3980;
  wire n3981;
  wire n3982;
  wire n3983;
  wire n3984;
  wire n3985;
  wire n3986;
  wire n3987;
  wire n3988;
  wire n3989;
  wire n3990;
  wire n3991;
  wire n3992;
  wire n3993;
  wire n3994;
  wire n3995;
  wire n3996;
  wire n3997;
  wire n3998;
  wire n3999;
  wire n4000;
  wire n4001;
  wire n4002;
  wire [7:0] n4003;
  wire n4004;
  wire n4005;
  wire n4006;
  wire n4007;
  wire n4008;
  wire n4009;
  wire n4010;
  wire n4011;
  wire n4012;
  wire n4013;
  wire n4014;
  wire n4015;
  wire n4016;
  wire n4017;
  wire n4018;
  wire n4019;
  wire n4020;
  wire n4021;
  wire n4022;
  wire n4023;
  wire n4024;
  wire n4025;
  wire n4026;
  wire n4027;
  wire n4028;
  wire n4029;
  wire n4030;
  wire n4031;
  wire n4032;
  wire n4033;
  wire n4034;
  wire n4035;
  wire n4036;
  wire n4037;
  wire [7:0] n4038;
  wire n4039;
  wire n4040;
  wire n4041;
  wire n4042;
  wire n4043;
  wire n4044;
  wire n4045;
  wire n4046;
  wire n4047;
  wire n4048;
  wire n4049;
  wire n4050;
  wire n4051;
  wire n4052;
  wire n4053;
  wire n4054;
  wire n4055;
  wire n4056;
  wire n4057;
  wire n4058;
  wire n4059;
  wire n4060;
  wire n4061;
  wire n4062;
  wire n4063;
  wire n4064;
  wire n4065;
  wire n4066;
  wire n4067;
  wire n4068;
  wire n4069;
  wire n4070;
  wire n4071;
  wire n4072;
  wire [7:0] n4073;
  wire n4074;
  wire n4075;
  wire n4076;
  wire n4077;
  wire n4078;
  wire n4079;
  wire n4080;
  wire n4081;
  wire n4082;
  wire n4083;
  wire n4084;
  wire n4085;
  wire n4086;
  wire n4087;
  wire n4088;
  wire n4089;
  wire n4090;
  wire n4091;
  wire n4092;
  wire n4093;
  wire n4094;
  wire n4095;
  wire n4096;
  wire n4097;
  wire n4098;
  wire n4099;
  wire n4100;
  wire n4101;
  wire n4102;
  wire n4103;
  wire n4104;
  wire n4105;
  wire n4106;
  wire n4107;
  wire n4108;
  wire [7:0] n4109;
  wire n4110;
  assign pc_cmd = n3766; //(module output)
  assign pc_ovr = n3769; //(module output)
  assign reg_cmd = n3772; //(module output)
  assign reg_addr = n3775; //(module output)
  assign reg_din = n3778; //(module output)
  /*# generated.vhdl:2010:8 */
  assign n3479 = {\ins_i[param1] , \ins_i[param0] , \ins_i[cmd] , \ins_i[depth1] , \ins_i[depth0] };
  /*# generated.vhdl:2032:12 */
  assign phase = n3789; // (signal)
  /*# generated.vhdl:2033:12 */
  assign temp = n3780; // (signal)
  /*# generated.vhdl:2033:18 */
  assign tempff = n3790; // (signal)
  /*# generated.vhdl:2038:12 */
  assign cmd_reg = n3791; // (signal)
  /*# generated.vhdl:2046:30 */
  assign n3482 = n3479[7:4]; // extract
  /*# generated.vhdl:2057:32 */
  assign n3490 = phase + 4'b0001;
  /*# generated.vhdl:2056:13 */
  assign n3492 = en ? n3490 : 4'b1111;
  /*# generated.vhdl:2056:13 */
  assign n3494 = en ? temp : 8'b00000000;
  /*# generated.vhdl:2072:25 */
  assign n3507 = n3479[15:8]; // extract
  /*# generated.vhdl:2072:40 */
  assign n3508 = n3479[23:16]; // extract
  /*# generated.vhdl:2072:32 */
  assign n3509 = {n3507, n3508};
  /*# generated.vhdl:2088:17 */
  assign n3511 = cmd_reg == 4'b0000;
  /*# generated.vhdl:2088:26 */
  assign n3513 = cmd_reg == 4'b0001;
  /*# generated.vhdl:2088:26 */
  assign n3514 = n3511 | n3513;
  /*# generated.vhdl:2089:17 */
  assign n3516 = cmd_reg == 4'b0110;
  /*# generated.vhdl:2092:25 */
  assign n3518 = phase == 4'b0000;
  /*# generated.vhdl:2091:21 */
  always @*
    case (n3518)
      1'b1: n3521 = 2'b11;
      default: n3521 = 2'b00;
    endcase
  /*# generated.vhdl:2091:21 */
  always @*
    case (n3518)
      1'b1: n3523 = n3509;
      default: n3523 = 16'b0000000000000000;
    endcase
  /*# generated.vhdl:2090:17 */
  assign n3525 = cmd_reg == 4'b0101;
  /*# generated.vhdl:2101:62 */
  assign n3526 = n3479[15:8]; // extract
  /*# generated.vhdl:2099:25 */
  assign n3528 = phase == 4'b0000;
  /*# generated.vhdl:2103:66 */
  assign n3530 = n3479[23:16]; // extract
  /*# generated.vhdl:2103:58 */
  assign n3531 = reg_dout == n3530;
  /*# generated.vhdl:2103:44 */
  assign n3532 = n3531 ? 2'b01 : 2'b10;
  /*# generated.vhdl:2102:25 */
  assign n3535 = phase == 4'b0001;
  /*# generated.vhdl:2098:21 */
  assign n3536 = {n3535, n3528};
  /*# generated.vhdl:2098:21 */
  always @*
    case (n3536)
      2'b10: n3538 = n3532;
      2'b01: n3538 = 2'b00;
      default: n3538 = 2'b00;
    endcase
  /*# generated.vhdl:2098:21 */
  always @*
    case (n3536)
      2'b10: n3541 = 2'b00;
      2'b01: n3541 = 2'b10;
      default: n3541 = 2'b00;
    endcase
  /*# generated.vhdl:2098:21 */
  always @*
    case (n3536)
      2'b10: n3543 = 8'b00000000;
      2'b01: n3543 = n3526;
      default: n3543 = 8'b00000000;
    endcase
  /*# generated.vhdl:2097:17 */
  assign n3545 = cmd_reg == 4'b0100;
  /*# generated.vhdl:2112:62 */
  assign n3546 = n3479[15:8]; // extract
  /*# generated.vhdl:2108:25 */
  assign n3548 = phase == 4'b0000;
  /*# generated.vhdl:2115:62 */
  assign n3549 = n3479[15:8]; // extract
  /*# generated.vhdl:2116:94 */
  assign n3550 = n3479[23:16]; // extract
  /*# generated.vhdl:2116:77 */
  assign n3551 = reg_dout - n3550;
  /*# generated.vhdl:2113:25 */
  assign n3553 = phase == 4'b0001;
  /*# generated.vhdl:2107:21 */
  assign n3554 = {n3553, n3548};
  /*# generated.vhdl:2107:21 */
  always @*
    case (n3554)
      2'b10: n3557 = 2'b00;
      2'b01: n3557 = 2'b10;
      default: n3557 = 2'b00;
    endcase
  /*# generated.vhdl:2107:21 */
  always @*
    case (n3554)
      2'b10: n3561 = 2'b01;
      2'b01: n3561 = 2'b10;
      default: n3561 = 2'b00;
    endcase
  /*# generated.vhdl:2107:21 */
  always @*
    case (n3554)
      2'b10: n3563 = n3549;
      2'b01: n3563 = n3546;
      default: n3563 = 8'b00000000;
    endcase
  /*# generated.vhdl:2107:21 */
  always @*
    case (n3554)
      2'b10: n3565 = n3551;
      2'b01: n3565 = 8'b00000000;
      default: n3565 = 8'b00000000;
    endcase
  /*# generated.vhdl:2106:17 */
  assign n3567 = cmd_reg == 4'b0011;
  /*# generated.vhdl:2125:62 */
  assign n3568 = n3479[15:8]; // extract
  /*# generated.vhdl:2121:25 */
  assign n3570 = phase == 4'b0000;
  /*# generated.vhdl:2128:62 */
  assign n3571 = n3479[15:8]; // extract
  /*# generated.vhdl:2129:95 */
  assign n3572 = n3479[23:16]; // extract
  /*# generated.vhdl:2129:78 */
  assign n3573 = reg_dout + n3572;
  /*# generated.vhdl:2126:25 */
  assign n3575 = phase == 4'b0001;
  /*# generated.vhdl:2120:21 */
  assign n3576 = {n3575, n3570};
  /*# generated.vhdl:2120:21 */
  always @*
    case (n3576)
      2'b10: n3579 = 2'b00;
      2'b01: n3579 = 2'b10;
      default: n3579 = 2'b00;
    endcase
  /*# generated.vhdl:2120:21 */
  always @*
    case (n3576)
      2'b10: n3583 = 2'b01;
      2'b01: n3583 = 2'b10;
      default: n3583 = 2'b00;
    endcase
  /*# generated.vhdl:2120:21 */
  always @*
    case (n3576)
      2'b10: n3585 = n3571;
      2'b01: n3585 = n3568;
      default: n3585 = 8'b00000000;
    endcase
  /*# generated.vhdl:2120:21 */
  always @*
    case (n3576)
      2'b10: n3587 = n3573;
      2'b01: n3587 = 8'b00000000;
      default: n3587 = 8'b00000000;
    endcase
  /*# generated.vhdl:2119:17 */
  assign n3589 = cmd_reg == 4'b0010;
  /*# generated.vhdl:2135:56 */
  assign n3590 = n3479[15:8]; // extract
  /*# generated.vhdl:2134:25 */
  assign n3592 = phase == 4'b0000;
  /*# generated.vhdl:2138:56 */
  assign n3593 = n3479[15:8]; // extract
  /*# generated.vhdl:2139:47 */
  assign n3594 = n3479[23:16]; // extract
  /*# generated.vhdl:2136:25 */
  assign n3596 = phase == 4'b0001;
  /*# generated.vhdl:2133:21 */
  assign n3597 = {n3596, n3592};
  /*# generated.vhdl:2133:21 */
  always @*
    case (n3597)
      2'b10: n3600 = 2'b00;
      2'b01: n3600 = 2'b10;
      default: n3600 = 2'b00;
    endcase
  /*# generated.vhdl:2133:21 */
  always @*
    case (n3597)
      2'b10: n3603 = 2'b01;
      2'b01: n3603 = 2'b00;
      default: n3603 = 2'b00;
    endcase
  /*# generated.vhdl:2133:21 */
  always @*
    case (n3597)
      2'b10: n3605 = n3593;
      2'b01: n3605 = n3590;
      default: n3605 = 8'b00000000;
    endcase
  /*# generated.vhdl:2133:21 */
  always @*
    case (n3597)
      2'b10: n3607 = n3594;
      2'b01: n3607 = 8'b00000000;
      default: n3607 = 8'b00000000;
    endcase
  /*# generated.vhdl:2132:17 */
  assign n3609 = cmd_reg == 4'b0111;
  /*# generated.vhdl:2146:56 */
  assign n3610 = n3479[15:8]; // extract
  /*# generated.vhdl:2144:25 */
  assign n3612 = phase == 4'b0000;
  /*# generated.vhdl:2149:56 */
  assign n3613 = n3479[15:8]; // extract
  /*# generated.vhdl:2154:70 */
  assign n3614 = n3479[18:16]; // extract
  /*# generated.vhdl:2154:38 */
  assign n3615 = {28'b0, n3614};  // uext
  /*# generated.vhdl:2156:46 */
  assign n3617 = n3479[23:21]; // extract
  /*# generated.vhdl:2158:45 */
  assign n3618 = n3615[2:0];  // trunc
  /*# generated.vhdl:2157:33 */
  assign n3623 = n3617 == 3'b000;
  /*# generated.vhdl:2160:45 */
  assign n3624 = n3615[2:0];  // trunc
  /*# generated.vhdl:2159:33 */
  assign n3629 = n3617 == 3'b010;
  /*# generated.vhdl:2163:45 */
  assign n3630 = n3615[2:0];  // trunc
  /*# generated.vhdl:2162:33 */
  assign n3635 = n3617 == 3'b001;
  /*# generated.vhdl:2165:45 */
  assign n3636 = n3615[2:0];  // trunc
  /*# generated.vhdl:2164:33 */
  assign n3641 = n3617 == 3'b011;
  /*# generated.vhdl:2168:45 */
  assign n3642 = n3615[2:0];  // trunc
  /*# generated.vhdl:2168:68 */
  assign n3644 = n3615[2:0];  // trunc
  /*# generated.vhdl:2168:55 */
  assign n3647 = ~n3932;
  /*# generated.vhdl:2167:33 */
  assign n3650 = n3617 == 3'b100;
  /*# generated.vhdl:2170:45 */
  assign n3651 = n3615[2:0];  // trunc
  /*# generated.vhdl:2170:68 */
  assign n3653 = n3615[2:0];  // trunc
  /*# generated.vhdl:2170:55 */
  assign n3656 = ~n3968;
  /*# generated.vhdl:2169:33 */
  assign n3659 = n3617 == 3'b110;
  /*# generated.vhdl:2156:29 */
  assign n3660 = {n3659, n3650, n3641, n3635, n3629, n3623};
  /*# generated.vhdl:2156:29 */
  always @*
    case (n3660)
      6'b100000: n3661 = n4003;
      6'b010000: n3661 = n3967;
      6'b001000: n3661 = n3931;
      6'b000100: n3661 = n3896;
      6'b000010: n3661 = n3861;
      6'b000001: n3661 = n3826;
      default: n3661 = reg_dout;
    endcase
  /*# generated.vhdl:2147:25 */
  assign n3663 = phase == 4'b0001;
  /*# generated.vhdl:2175:56 */
  assign n3664 = n3479[15:8]; // extract
  /*# generated.vhdl:2179:70 */
  assign n3665 = n3479[18:16]; // extract
  /*# generated.vhdl:2179:38 */
  assign n3666 = {28'b0, n3665};  // uext
  /*# generated.vhdl:2181:46 */
  assign n3668 = n3479[23:21]; // extract
  /*# generated.vhdl:2183:45 */
  assign n3669 = n3666[2:0];  // trunc
  /*# generated.vhdl:2182:33 */
  assign n3674 = n3668 == 3'b010;
  /*# generated.vhdl:2186:45 */
  assign n3675 = n3666[2:0];  // trunc
  /*# generated.vhdl:2185:33 */
  assign n3680 = n3668 == 3'b011;
  /*# generated.vhdl:2189:45 */
  assign n3681 = n3666[2:0];  // trunc
  /*# generated.vhdl:2189:62 */
  assign n3683 = n3666[2:0];  // trunc
  /*# generated.vhdl:2188:33 */
  assign n3688 = n3668 == 3'b110;
  /*# generated.vhdl:2181:29 */
  assign n3689 = {n3688, n3680, n3674};
  /*# generated.vhdl:2181:29 */
  always @*
    case (n3689)
      3'b100: n3690 = n4109;
      3'b010: n3690 = n4073;
      3'b001: n3690 = n4038;
      default: n3690 = tempff;
    endcase
  /*# generated.vhdl:2173:25 */
  assign n3692 = phase == 4'b0010;
  /*# generated.vhdl:2143:21 */
  assign n3693 = {n3692, n3663, n3612};
  /*# generated.vhdl:2143:21 */
  always @*
    case (n3693)
      3'b100: n3696 = 2'b00;
      3'b010: n3696 = 2'b00;
      3'b001: n3696 = 2'b10;
      default: n3696 = 2'b00;
    endcase
  /*# generated.vhdl:2143:21 */
  always @*
    case (n3693)
      3'b100: n3701 = 2'b01;
      3'b010: n3701 = 2'b01;
      3'b001: n3701 = 2'b10;
      default: n3701 = 2'b00;
    endcase
  /*# generated.vhdl:2143:21 */
  always @*
    case (n3693)
      3'b100: n3703 = n3664;
      3'b010: n3703 = n3613;
      3'b001: n3703 = n3610;
      default: n3703 = 8'b00000000;
    endcase
  /*# generated.vhdl:2143:21 */
  always @*
    case (n3693)
      3'b100: n3705 = n3690;
      3'b010: n3705 = n3661;
      3'b001: n3705 = 8'b00000000;
      default: n3705 = 8'b00000000;
    endcase
  /*# generated.vhdl:2143:21 */
  always @*
    case (n3693)
      3'b100: n3707 = 8'b00000000;
      3'b010: n3707 = reg_dout;
      3'b001: n3707 = tempff;
      default: n3707 = tempff;
    endcase
  /*# generated.vhdl:2142:17 */
  assign n3711 = cmd_reg == 4'b1000;
  /*# generated.vhdl:2198:62 */
  assign n3712 = n3479[15:8]; // extract
  /*# generated.vhdl:2196:25 */
  assign n3714 = phase == 4'b0000;
  /*# generated.vhdl:2200:82 */
  assign n3715 = n3479[18:16]; // extract
  /*# generated.vhdl:2201:58 */
  assign n3720 = ~n4110;
  /*# generated.vhdl:2201:44 */
  assign n3721 = n3720 ? 2'b01 : 2'b10;
  /*# generated.vhdl:2199:25 */
  assign n3724 = phase == 4'b0001;
  /*# generated.vhdl:2195:21 */
  assign n3725 = {n3724, n3714};
  /*# generated.vhdl:2195:21 */
  always @*
    case (n3725)
      2'b10: n3727 = n3721;
      2'b01: n3727 = 2'b00;
      default: n3727 = 2'b00;
    endcase
  /*# generated.vhdl:2195:21 */
  always @*
    case (n3725)
      2'b10: n3730 = 2'b00;
      2'b01: n3730 = 2'b10;
      default: n3730 = 2'b00;
    endcase
  /*# generated.vhdl:2195:21 */
  always @*
    case (n3725)
      2'b10: n3732 = 8'b00000000;
      2'b01: n3732 = n3712;
      default: n3732 = 8'b00000000;
    endcase
  /*# generated.vhdl:2194:17 */
  assign n3736 = cmd_reg == 4'b1001;
  /*# generated.vhdl:2204:17 */
  assign n3738 = cmd_reg == 4'b1010;
  /*# generated.vhdl:2207:25 */
  assign n3740 = phase == 4'b0000;
  /*# generated.vhdl:2208:25 */
  assign n3742 = phase == 4'b0011;
  /*# generated.vhdl:2206:21 */
  assign n3743 = {n3742, n3740};
  /*# generated.vhdl:2206:21 */
  always @*
    case (n3743)
      2'b10: n3746 = 2'b00;
      2'b01: n3746 = 2'b10;
      default: n3746 = 2'b00;
    endcase
  /*# generated.vhdl:2206:21 */
  always @*
    case (n3743)
      2'b10: n3748 = 8'b00000000;
      2'b01: n3748 = tempff;
      default: n3748 = tempff;
    endcase
  /*# generated.vhdl:2087:13 */
  assign n3749 = {n3738, n3736, n3711, n3609, n3589, n3567, n3545, n3525, n3516, n3514};
  /*# generated.vhdl:2087:13 */
  always @*
    case (n3749)
      10'b1000000000: n3751 = 2'b00;
      10'b0100000000: n3751 = n3727;
      10'b0010000000: n3751 = n3696;
      10'b0001000000: n3751 = n3600;
      10'b0000100000: n3751 = n3579;
      10'b0000010000: n3751 = n3557;
      10'b0000001000: n3751 = n3538;
      10'b0000000100: n3751 = n3521;
      10'b0000000010: n3751 = 2'b00;
      10'b0000000001: n3751 = 2'b00;
      default: n3751 = n3746;
    endcase
  /*# generated.vhdl:2087:13 */
  always @*
    case (n3749)
      10'b1000000000: n3753 = 16'b0000000000000000;
      10'b0100000000: n3753 = 16'b0000000000000000;
      10'b0010000000: n3753 = 16'b0000000000000000;
      10'b0001000000: n3753 = 16'b0000000000000000;
      10'b0000100000: n3753 = 16'b0000000000000000;
      10'b0000010000: n3753 = 16'b0000000000000000;
      10'b0000001000: n3753 = 16'b0000000000000000;
      10'b0000000100: n3753 = n3523;
      10'b0000000010: n3753 = 16'b0000000000000000;
      10'b0000000001: n3753 = 16'b0000000000000000;
      default: n3753 = 16'b0000000000000000;
    endcase
  /*# generated.vhdl:2087:13 */
  always @*
    case (n3749)
      10'b1000000000: n3755 = 2'b00;
      10'b0100000000: n3755 = n3730;
      10'b0010000000: n3755 = n3701;
      10'b0001000000: n3755 = n3603;
      10'b0000100000: n3755 = n3583;
      10'b0000010000: n3755 = n3561;
      10'b0000001000: n3755 = n3541;
      10'b0000000100: n3755 = 2'b00;
      10'b0000000010: n3755 = 2'b00;
      10'b0000000001: n3755 = 2'b00;
      default: n3755 = 2'b00;
    endcase
  /*# generated.vhdl:2087:13 */
  always @*
    case (n3749)
      10'b1000000000: n3757 = 8'b00000000;
      10'b0100000000: n3757 = n3732;
      10'b0010000000: n3757 = n3703;
      10'b0001000000: n3757 = n3605;
      10'b0000100000: n3757 = n3585;
      10'b0000010000: n3757 = n3563;
      10'b0000001000: n3757 = n3543;
      10'b0000000100: n3757 = 8'b00000000;
      10'b0000000010: n3757 = 8'b00000000;
      10'b0000000001: n3757 = 8'b00000000;
      default: n3757 = 8'b00000000;
    endcase
  /*# generated.vhdl:2087:13 */
  always @*
    case (n3749)
      10'b1000000000: n3759 = 8'b00000000;
      10'b0100000000: n3759 = 8'b00000000;
      10'b0010000000: n3759 = n3705;
      10'b0001000000: n3759 = n3607;
      10'b0000100000: n3759 = n3587;
      10'b0000010000: n3759 = n3565;
      10'b0000001000: n3759 = 8'b00000000;
      10'b0000000100: n3759 = 8'b00000000;
      10'b0000000010: n3759 = 8'b00000000;
      10'b0000000001: n3759 = 8'b00000000;
      default: n3759 = 8'b00000000;
    endcase
  /*# generated.vhdl:2087:13 */
  always @*
    case (n3749)
      10'b1000000000: n3760 = tempff;
      10'b0100000000: n3760 = tempff;
      10'b0010000000: n3760 = n3707;
      10'b0001000000: n3760 = tempff;
      10'b0000100000: n3760 = tempff;
      10'b0000010000: n3760 = tempff;
      10'b0000001000: n3760 = tempff;
      10'b0000000100: n3760 = tempff;
      10'b0000000010: n3760 = tempff;
      10'b0000000001: n3760 = tempff;
      default: n3760 = n3748;
    endcase
  /*# generated.vhdl:2086:9 */
  assign n3766 = en ? n3751 : 2'b00;
  /*# generated.vhdl:2086:9 */
  assign n3769 = en ? n3753 : 16'b0000000000000000;
  /*# generated.vhdl:2086:9 */
  assign n3772 = en ? n3755 : 2'b00;
  /*# generated.vhdl:2086:9 */
  assign n3775 = en ? n3757 : 8'b00000000;
  /*# generated.vhdl:2086:9 */
  assign n3778 = en ? n3759 : 8'b00000000;
  /*# generated.vhdl:2086:9 */
  assign n3780 = en ? n3760 : tempff;
  /*# generated.vhdl:2055:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3789 <= 4'b0000;
    else
      n3789 <= n3492;
  /*# generated.vhdl:2055:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3790 <= 8'b00000000;
    else
      n3790 <= n3494;
  /*# generated.vhdl:2045:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3791 <= 4'b0000;
    else
      n3791 <= n3482;
  /*# generated.vhdl:2158:37 */
  assign n3792 = n3618[2]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3793 = ~n3792;
  /*# generated.vhdl:2158:37 */
  assign n3794 = n3618[1]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3795 = ~n3794;
  /*# generated.vhdl:2158:37 */
  assign n3796 = n3793 & n3795;
  /*# generated.vhdl:2158:37 */
  assign n3797 = n3793 & n3794;
  /*# generated.vhdl:2158:37 */
  assign n3798 = n3792 & n3795;
  /*# generated.vhdl:2158:37 */
  assign n3799 = n3792 & n3794;
  /*# generated.vhdl:2158:37 */
  assign n3800 = n3618[0]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3801 = ~n3800;
  /*# generated.vhdl:2158:37 */
  assign n3802 = n3796 & n3801;
  /*# generated.vhdl:2158:37 */
  assign n3803 = n3796 & n3800;
  /*# generated.vhdl:2158:37 */
  assign n3804 = n3797 & n3801;
  /*# generated.vhdl:2158:37 */
  assign n3805 = n3797 & n3800;
  /*# generated.vhdl:2158:37 */
  assign n3806 = n3798 & n3801;
  /*# generated.vhdl:2158:37 */
  assign n3807 = n3798 & n3800;
  /*# generated.vhdl:2158:37 */
  assign n3808 = n3799 & n3801;
  /*# generated.vhdl:2158:37 */
  assign n3809 = n3799 & n3800;
  /*# generated.vhdl:2158:37 */
  assign n3810 = reg_dout[0]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3811 = n3802 ? 1'b0 : n3810;
  /*# generated.vhdl:2158:37 */
  assign n3812 = reg_dout[1]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3813 = n3803 ? 1'b0 : n3812;
  /*# generated.vhdl:2158:37 */
  assign n3814 = reg_dout[2]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3815 = n3804 ? 1'b0 : n3814;
  /*# generated.vhdl:2158:37 */
  assign n3816 = reg_dout[3]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3817 = n3805 ? 1'b0 : n3816;
  /*# generated.vhdl:2158:37 */
  assign n3818 = reg_dout[4]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3819 = n3806 ? 1'b0 : n3818;
  /*# generated.vhdl:2158:37 */
  assign n3820 = reg_dout[5]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3821 = n3807 ? 1'b0 : n3820;
  /*# generated.vhdl:2158:37 */
  assign n3822 = reg_dout[6]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3823 = n3808 ? 1'b0 : n3822;
  /*# generated.vhdl:2158:37 */
  assign n3824 = reg_dout[7]; // extract
  /*# generated.vhdl:2158:37 */
  assign n3825 = n3809 ? 1'b0 : n3824;
  /*# generated.vhdl:2158:37 */
  assign n3826 = {n3825, n3823, n3821, n3819, n3817, n3815, n3813, n3811};
  /*# generated.vhdl:2160:37 */
  assign n3827 = n3624[2]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3828 = ~n3827;
  /*# generated.vhdl:2160:37 */
  assign n3829 = n3624[1]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3830 = ~n3829;
  /*# generated.vhdl:2160:37 */
  assign n3831 = n3828 & n3830;
  /*# generated.vhdl:2160:37 */
  assign n3832 = n3828 & n3829;
  /*# generated.vhdl:2160:37 */
  assign n3833 = n3827 & n3830;
  /*# generated.vhdl:2160:37 */
  assign n3834 = n3827 & n3829;
  /*# generated.vhdl:2160:37 */
  assign n3835 = n3624[0]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3836 = ~n3835;
  /*# generated.vhdl:2160:37 */
  assign n3837 = n3831 & n3836;
  /*# generated.vhdl:2160:37 */
  assign n3838 = n3831 & n3835;
  /*# generated.vhdl:2160:37 */
  assign n3839 = n3832 & n3836;
  /*# generated.vhdl:2160:37 */
  assign n3840 = n3832 & n3835;
  /*# generated.vhdl:2160:37 */
  assign n3841 = n3833 & n3836;
  /*# generated.vhdl:2160:37 */
  assign n3842 = n3833 & n3835;
  /*# generated.vhdl:2160:37 */
  assign n3843 = n3834 & n3836;
  /*# generated.vhdl:2160:37 */
  assign n3844 = n3834 & n3835;
  /*# generated.vhdl:2160:37 */
  assign n3845 = reg_dout[0]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3846 = n3837 ? 1'b0 : n3845;
  /*# generated.vhdl:2160:37 */
  assign n3847 = reg_dout[1]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3848 = n3838 ? 1'b0 : n3847;
  /*# generated.vhdl:2160:37 */
  assign n3849 = reg_dout[2]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3850 = n3839 ? 1'b0 : n3849;
  /*# generated.vhdl:2160:37 */
  assign n3851 = reg_dout[3]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3852 = n3840 ? 1'b0 : n3851;
  /*# generated.vhdl:2160:37 */
  assign n3853 = reg_dout[4]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3854 = n3841 ? 1'b0 : n3853;
  /*# generated.vhdl:2160:37 */
  assign n3855 = reg_dout[5]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3856 = n3842 ? 1'b0 : n3855;
  /*# generated.vhdl:2160:37 */
  assign n3857 = reg_dout[6]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3858 = n3843 ? 1'b0 : n3857;
  /*# generated.vhdl:2160:37 */
  assign n3859 = reg_dout[7]; // extract
  /*# generated.vhdl:2160:37 */
  assign n3860 = n3844 ? 1'b0 : n3859;
  /*# generated.vhdl:2160:37 */
  assign n3861 = {n3860, n3858, n3856, n3854, n3852, n3850, n3848, n3846};
  /*# generated.vhdl:2163:37 */
  assign n3862 = n3630[2]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3863 = ~n3862;
  /*# generated.vhdl:2163:37 */
  assign n3864 = n3630[1]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3865 = ~n3864;
  /*# generated.vhdl:2163:37 */
  assign n3866 = n3863 & n3865;
  /*# generated.vhdl:2163:37 */
  assign n3867 = n3863 & n3864;
  /*# generated.vhdl:2163:37 */
  assign n3868 = n3862 & n3865;
  /*# generated.vhdl:2163:37 */
  assign n3869 = n3862 & n3864;
  /*# generated.vhdl:2163:37 */
  assign n3870 = n3630[0]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3871 = ~n3870;
  /*# generated.vhdl:2163:37 */
  assign n3872 = n3866 & n3871;
  /*# generated.vhdl:2163:37 */
  assign n3873 = n3866 & n3870;
  /*# generated.vhdl:2163:37 */
  assign n3874 = n3867 & n3871;
  /*# generated.vhdl:2163:37 */
  assign n3875 = n3867 & n3870;
  /*# generated.vhdl:2163:37 */
  assign n3876 = n3868 & n3871;
  /*# generated.vhdl:2163:37 */
  assign n3877 = n3868 & n3870;
  /*# generated.vhdl:2163:37 */
  assign n3878 = n3869 & n3871;
  /*# generated.vhdl:2163:37 */
  assign n3879 = n3869 & n3870;
  /*# generated.vhdl:2163:37 */
  assign n3880 = reg_dout[0]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3881 = n3872 ? 1'b1 : n3880;
  /*# generated.vhdl:2163:37 */
  assign n3882 = reg_dout[1]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3883 = n3873 ? 1'b1 : n3882;
  /*# generated.vhdl:2163:37 */
  assign n3884 = reg_dout[2]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3885 = n3874 ? 1'b1 : n3884;
  /*# generated.vhdl:2163:37 */
  assign n3886 = reg_dout[3]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3887 = n3875 ? 1'b1 : n3886;
  /*# generated.vhdl:2163:37 */
  assign n3888 = reg_dout[4]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3889 = n3876 ? 1'b1 : n3888;
  /*# generated.vhdl:2163:37 */
  assign n3890 = reg_dout[5]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3891 = n3877 ? 1'b1 : n3890;
  /*# generated.vhdl:2163:37 */
  assign n3892 = reg_dout[6]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3893 = n3878 ? 1'b1 : n3892;
  /*# generated.vhdl:2163:37 */
  assign n3894 = reg_dout[7]; // extract
  /*# generated.vhdl:2163:37 */
  assign n3895 = n3879 ? 1'b1 : n3894;
  /*# generated.vhdl:2163:37 */
  assign n3896 = {n3895, n3893, n3891, n3889, n3887, n3885, n3883, n3881};
  /*# generated.vhdl:2165:37 */
  assign n3897 = n3636[2]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3898 = ~n3897;
  /*# generated.vhdl:2165:37 */
  assign n3899 = n3636[1]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3900 = ~n3899;
  /*# generated.vhdl:2165:37 */
  assign n3901 = n3898 & n3900;
  /*# generated.vhdl:2165:37 */
  assign n3902 = n3898 & n3899;
  /*# generated.vhdl:2165:37 */
  assign n3903 = n3897 & n3900;
  /*# generated.vhdl:2165:37 */
  assign n3904 = n3897 & n3899;
  /*# generated.vhdl:2165:37 */
  assign n3905 = n3636[0]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3906 = ~n3905;
  /*# generated.vhdl:2165:37 */
  assign n3907 = n3901 & n3906;
  /*# generated.vhdl:2165:37 */
  assign n3908 = n3901 & n3905;
  /*# generated.vhdl:2165:37 */
  assign n3909 = n3902 & n3906;
  /*# generated.vhdl:2165:37 */
  assign n3910 = n3902 & n3905;
  /*# generated.vhdl:2165:37 */
  assign n3911 = n3903 & n3906;
  /*# generated.vhdl:2165:37 */
  assign n3912 = n3903 & n3905;
  /*# generated.vhdl:2165:37 */
  assign n3913 = n3904 & n3906;
  /*# generated.vhdl:2165:37 */
  assign n3914 = n3904 & n3905;
  /*# generated.vhdl:2165:37 */
  assign n3915 = reg_dout[0]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3916 = n3907 ? 1'b1 : n3915;
  /*# generated.vhdl:2165:37 */
  assign n3917 = reg_dout[1]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3918 = n3908 ? 1'b1 : n3917;
  /*# generated.vhdl:2165:37 */
  assign n3919 = reg_dout[2]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3920 = n3909 ? 1'b1 : n3919;
  /*# generated.vhdl:2165:37 */
  assign n3921 = reg_dout[3]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3922 = n3910 ? 1'b1 : n3921;
  /*# generated.vhdl:2165:37 */
  assign n3923 = reg_dout[4]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3924 = n3911 ? 1'b1 : n3923;
  /*# generated.vhdl:2165:37 */
  assign n3925 = reg_dout[5]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3926 = n3912 ? 1'b1 : n3925;
  /*# generated.vhdl:2165:37 */
  assign n3927 = reg_dout[6]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3928 = n3913 ? 1'b1 : n3927;
  /*# generated.vhdl:2165:37 */
  assign n3929 = reg_dout[7]; // extract
  /*# generated.vhdl:2165:37 */
  assign n3930 = n3914 ? 1'b1 : n3929;
  /*# generated.vhdl:2165:37 */
  assign n3931 = {n3930, n3928, n3926, n3924, n3922, n3920, n3918, n3916};
  /*# generated.vhdl:2168:68 */
  assign n3932 = reg_dout[n3644 * 1 +: 1]; //(Bmux)
  /*# generated.vhdl:2168:37 */
  assign n3933 = n3642[2]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3934 = ~n3933;
  /*# generated.vhdl:2168:37 */
  assign n3935 = n3642[1]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3936 = ~n3935;
  /*# generated.vhdl:2168:37 */
  assign n3937 = n3934 & n3936;
  /*# generated.vhdl:2168:37 */
  assign n3938 = n3934 & n3935;
  /*# generated.vhdl:2168:37 */
  assign n3939 = n3933 & n3936;
  /*# generated.vhdl:2168:37 */
  assign n3940 = n3933 & n3935;
  /*# generated.vhdl:2168:37 */
  assign n3941 = n3642[0]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3942 = ~n3941;
  /*# generated.vhdl:2168:37 */
  assign n3943 = n3937 & n3942;
  /*# generated.vhdl:2168:37 */
  assign n3944 = n3937 & n3941;
  /*# generated.vhdl:2168:37 */
  assign n3945 = n3938 & n3942;
  /*# generated.vhdl:2168:37 */
  assign n3946 = n3938 & n3941;
  /*# generated.vhdl:2168:37 */
  assign n3947 = n3939 & n3942;
  /*# generated.vhdl:2168:37 */
  assign n3948 = n3939 & n3941;
  /*# generated.vhdl:2168:37 */
  assign n3949 = n3940 & n3942;
  /*# generated.vhdl:2168:37 */
  assign n3950 = n3940 & n3941;
  /*# generated.vhdl:2168:37 */
  assign n3951 = reg_dout[0]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3952 = n3943 ? n3647 : n3951;
  /*# generated.vhdl:2168:37 */
  assign n3953 = reg_dout[1]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3954 = n3944 ? n3647 : n3953;
  /*# generated.vhdl:2168:37 */
  assign n3955 = reg_dout[2]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3956 = n3945 ? n3647 : n3955;
  /*# generated.vhdl:2168:37 */
  assign n3957 = reg_dout[3]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3958 = n3946 ? n3647 : n3957;
  /*# generated.vhdl:2168:37 */
  assign n3959 = reg_dout[4]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3960 = n3947 ? n3647 : n3959;
  /*# generated.vhdl:2168:37 */
  assign n3961 = reg_dout[5]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3962 = n3948 ? n3647 : n3961;
  /*# generated.vhdl:2168:37 */
  assign n3963 = reg_dout[6]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3964 = n3949 ? n3647 : n3963;
  /*# generated.vhdl:2168:37 */
  assign n3965 = reg_dout[7]; // extract
  /*# generated.vhdl:2168:37 */
  assign n3966 = n3950 ? n3647 : n3965;
  /*# generated.vhdl:2168:37 */
  assign n3967 = {n3966, n3964, n3962, n3960, n3958, n3956, n3954, n3952};
  /*# generated.vhdl:2170:68 */
  assign n3968 = reg_dout[n3653 * 1 +: 1]; //(Bmux)
  /*# generated.vhdl:2170:37 */
  assign n3969 = n3651[2]; // extract
  /*# generated.vhdl:2170:37 */
  assign n3970 = ~n3969;
  /*# generated.vhdl:2170:37 */
  assign n3971 = n3651[1]; // extract
  /*# generated.vhdl:2170:37 */
  assign n3972 = ~n3971;
  /*# generated.vhdl:2170:37 */
  assign n3973 = n3970 & n3972;
  /*# generated.vhdl:2170:37 */
  assign n3974 = n3970 & n3971;
  /*# generated.vhdl:2170:37 */
  assign n3975 = n3969 & n3972;
  /*# generated.vhdl:2170:37 */
  assign n3976 = n3969 & n3971;
  /*# generated.vhdl:2170:37 */
  assign n3977 = n3651[0]; // extract
  /*# generated.vhdl:2170:37 */
  assign n3978 = ~n3977;
  /*# generated.vhdl:2170:37 */
  assign n3979 = n3973 & n3978;
  /*# generated.vhdl:2170:37 */
  assign n3980 = n3973 & n3977;
  /*# generated.vhdl:2170:37 */
  assign n3981 = n3974 & n3978;
  /*# generated.vhdl:2170:37 */
  assign n3982 = n3974 & n3977;
  /*# generated.vhdl:2170:37 */
  assign n3983 = n3975 & n3978;
  /*# generated.vhdl:2170:37 */
  assign n3984 = n3975 & n3977;
  /*# generated.vhdl:2170:37 */
  assign n3985 = n3976 & n3978;
  /*# generated.vhdl:2170:37 */
  assign n3986 = n3976 & n3977;
  /*# generated.vhdl:2170:37 */
  assign n3987 = reg_dout[0]; // extract
  /*# generated.vhdl:2170:37 */
  assign n3988 = n3979 ? n3656 : n3987;
  /*# generated.vhdl:2170:37 */
  assign n3989 = reg_dout[1]; // extract
  /*# generated.vhdl:2170:37 */
  assign n3990 = n3980 ? n3656 : n3989;
  /*# generated.vhdl:2170:37 */
  assign n3991 = reg_dout[2]; // extract
  /*# generated.vhdl:2170:37 */
  assign n3992 = n3981 ? n3656 : n3991;
  /*# generated.vhdl:2170:37 */
  assign n3993 = reg_dout[3]; // extract
  /*# generated.vhdl:2170:37 */
  assign n3994 = n3982 ? n3656 : n3993;
  /*# generated.vhdl:2170:37 */
  assign n3995 = reg_dout[4]; // extract
  /*# generated.vhdl:2170:37 */
  assign n3996 = n3983 ? n3656 : n3995;
  /*# generated.vhdl:2170:37 */
  assign n3997 = reg_dout[5]; // extract
  /*# generated.vhdl:2170:37 */
  assign n3998 = n3984 ? n3656 : n3997;
  /*# generated.vhdl:2170:37 */
  assign n3999 = reg_dout[6]; // extract
  /*# generated.vhdl:2170:37 */
  assign n4000 = n3985 ? n3656 : n3999;
  /*# generated.vhdl:2170:37 */
  assign n4001 = reg_dout[7]; // extract
  /*# generated.vhdl:2170:37 */
  assign n4002 = n3986 ? n3656 : n4001;
  /*# generated.vhdl:2170:37 */
  assign n4003 = {n4002, n4000, n3998, n3996, n3994, n3992, n3990, n3988};
  /*# generated.vhdl:2183:37 */
  assign n4004 = n3669[2]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4005 = ~n4004;
  /*# generated.vhdl:2183:37 */
  assign n4006 = n3669[1]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4007 = ~n4006;
  /*# generated.vhdl:2183:37 */
  assign n4008 = n4005 & n4007;
  /*# generated.vhdl:2183:37 */
  assign n4009 = n4005 & n4006;
  /*# generated.vhdl:2183:37 */
  assign n4010 = n4004 & n4007;
  /*# generated.vhdl:2183:37 */
  assign n4011 = n4004 & n4006;
  /*# generated.vhdl:2183:37 */
  assign n4012 = n3669[0]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4013 = ~n4012;
  /*# generated.vhdl:2183:37 */
  assign n4014 = n4008 & n4013;
  /*# generated.vhdl:2183:37 */
  assign n4015 = n4008 & n4012;
  /*# generated.vhdl:2183:37 */
  assign n4016 = n4009 & n4013;
  /*# generated.vhdl:2183:37 */
  assign n4017 = n4009 & n4012;
  /*# generated.vhdl:2183:37 */
  assign n4018 = n4010 & n4013;
  /*# generated.vhdl:2183:37 */
  assign n4019 = n4010 & n4012;
  /*# generated.vhdl:2183:37 */
  assign n4020 = n4011 & n4013;
  /*# generated.vhdl:2183:37 */
  assign n4021 = n4011 & n4012;
  /*# generated.vhdl:2183:37 */
  assign n4022 = tempff[0]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4023 = n4014 ? 1'b1 : n4022;
  /*# generated.vhdl:2183:37 */
  assign n4024 = tempff[1]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4025 = n4015 ? 1'b1 : n4024;
  /*# generated.vhdl:2183:37 */
  assign n4026 = tempff[2]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4027 = n4016 ? 1'b1 : n4026;
  /*# generated.vhdl:2183:37 */
  assign n4028 = tempff[3]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4029 = n4017 ? 1'b1 : n4028;
  /*# generated.vhdl:2183:37 */
  assign n4030 = tempff[4]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4031 = n4018 ? 1'b1 : n4030;
  /*# generated.vhdl:2183:37 */
  assign n4032 = tempff[5]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4033 = n4019 ? 1'b1 : n4032;
  /*# generated.vhdl:2183:37 */
  assign n4034 = tempff[6]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4035 = n4020 ? 1'b1 : n4034;
  /*# generated.vhdl:2183:37 */
  assign n4036 = tempff[7]; // extract
  /*# generated.vhdl:2183:37 */
  assign n4037 = n4021 ? 1'b1 : n4036;
  /*# generated.vhdl:2183:37 */
  assign n4038 = {n4037, n4035, n4033, n4031, n4029, n4027, n4025, n4023};
  /*# generated.vhdl:2186:37 */
  assign n4039 = n3675[2]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4040 = ~n4039;
  /*# generated.vhdl:2186:37 */
  assign n4041 = n3675[1]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4042 = ~n4041;
  /*# generated.vhdl:2186:37 */
  assign n4043 = n4040 & n4042;
  /*# generated.vhdl:2186:37 */
  assign n4044 = n4040 & n4041;
  /*# generated.vhdl:2186:37 */
  assign n4045 = n4039 & n4042;
  /*# generated.vhdl:2186:37 */
  assign n4046 = n4039 & n4041;
  /*# generated.vhdl:2186:37 */
  assign n4047 = n3675[0]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4048 = ~n4047;
  /*# generated.vhdl:2186:37 */
  assign n4049 = n4043 & n4048;
  /*# generated.vhdl:2186:37 */
  assign n4050 = n4043 & n4047;
  /*# generated.vhdl:2186:37 */
  assign n4051 = n4044 & n4048;
  /*# generated.vhdl:2186:37 */
  assign n4052 = n4044 & n4047;
  /*# generated.vhdl:2186:37 */
  assign n4053 = n4045 & n4048;
  /*# generated.vhdl:2186:37 */
  assign n4054 = n4045 & n4047;
  /*# generated.vhdl:2186:37 */
  assign n4055 = n4046 & n4048;
  /*# generated.vhdl:2186:37 */
  assign n4056 = n4046 & n4047;
  /*# generated.vhdl:2186:37 */
  assign n4057 = tempff[0]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4058 = n4049 ? 1'b0 : n4057;
  /*# generated.vhdl:2186:37 */
  assign n4059 = tempff[1]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4060 = n4050 ? 1'b0 : n4059;
  /*# generated.vhdl:2186:37 */
  assign n4061 = tempff[2]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4062 = n4051 ? 1'b0 : n4061;
  /*# generated.vhdl:2186:37 */
  assign n4063 = tempff[3]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4064 = n4052 ? 1'b0 : n4063;
  /*# generated.vhdl:2186:37 */
  assign n4065 = tempff[4]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4066 = n4053 ? 1'b0 : n4065;
  /*# generated.vhdl:2186:37 */
  assign n4067 = tempff[5]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4068 = n4054 ? 1'b0 : n4067;
  /*# generated.vhdl:2186:37 */
  assign n4069 = tempff[6]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4070 = n4055 ? 1'b0 : n4069;
  /*# generated.vhdl:2186:37 */
  assign n4071 = tempff[7]; // extract
  /*# generated.vhdl:2186:37 */
  assign n4072 = n4056 ? 1'b0 : n4071;
  /*# generated.vhdl:2186:37 */
  assign n4073 = {n4072, n4070, n4068, n4066, n4064, n4062, n4060, n4058};
  /*# generated.vhdl:2189:62 */
  assign n4074 = tempff[n3683 * 1 +: 1]; //(Bmux)
  /*# generated.vhdl:2189:37 */
  assign n4075 = n3681[2]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4076 = ~n4075;
  /*# generated.vhdl:2189:37 */
  assign n4077 = n3681[1]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4078 = ~n4077;
  /*# generated.vhdl:2189:37 */
  assign n4079 = n4076 & n4078;
  /*# generated.vhdl:2189:37 */
  assign n4080 = n4076 & n4077;
  /*# generated.vhdl:2189:37 */
  assign n4081 = n4075 & n4078;
  /*# generated.vhdl:2189:37 */
  assign n4082 = n4075 & n4077;
  /*# generated.vhdl:2189:37 */
  assign n4083 = n3681[0]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4084 = ~n4083;
  /*# generated.vhdl:2189:37 */
  assign n4085 = n4079 & n4084;
  /*# generated.vhdl:2189:37 */
  assign n4086 = n4079 & n4083;
  /*# generated.vhdl:2189:37 */
  assign n4087 = n4080 & n4084;
  /*# generated.vhdl:2189:37 */
  assign n4088 = n4080 & n4083;
  /*# generated.vhdl:2189:37 */
  assign n4089 = n4081 & n4084;
  /*# generated.vhdl:2189:37 */
  assign n4090 = n4081 & n4083;
  /*# generated.vhdl:2189:37 */
  assign n4091 = n4082 & n4084;
  /*# generated.vhdl:2189:37 */
  assign n4092 = n4082 & n4083;
  /*# generated.vhdl:2189:37 */
  assign n4093 = tempff[0]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4094 = n4085 ? n4074 : n4093;
  /*# generated.vhdl:2189:37 */
  assign n4095 = tempff[1]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4096 = n4086 ? n4074 : n4095;
  /*# generated.vhdl:2189:37 */
  assign n4097 = tempff[2]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4098 = n4087 ? n4074 : n4097;
  /*# generated.vhdl:2189:37 */
  assign n4099 = tempff[3]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4100 = n4088 ? n4074 : n4099;
  /*# generated.vhdl:2189:37 */
  assign n4101 = tempff[4]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4102 = n4089 ? n4074 : n4101;
  /*# generated.vhdl:2189:37 */
  assign n4103 = tempff[5]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4104 = n4090 ? n4074 : n4103;
  /*# generated.vhdl:2189:37 */
  assign n4105 = tempff[6]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4106 = n4091 ? n4074 : n4105;
  /*# generated.vhdl:2189:37 */
  assign n4107 = tempff[7]; // extract
  /*# generated.vhdl:2189:37 */
  assign n4108 = n4092 ? n4074 : n4107;
  /*# generated.vhdl:2189:37 */
  assign n4109 = {n4108, n4106, n4104, n4102, n4100, n4098, n4096, n4094};
  /*# generated.vhdl:2200:50 */
  assign n4110 = reg_dout[n3715 * 1 +: 1]; //(Bmux)
endmodule

module programcounterif_Brtl
  (input  clk,
   input  rst,
   input  [1:0] cmd,
   input  [15:0] ovr,
   output [15:0] pc);
  wire [15:0] i1;
  wire n3454;
  wire [15:0] n3456;
  wire n3458;
  wire [15:0] n3460;
  wire n3462;
  wire n3464;
  wire [2:0] n3465;
  reg [15:0] n3466;
  wire [15:0] n3472;
  reg [15:0] n3473;
  assign pc = i1; //(module output)
  /*# generated.vhdl:2245:12 */
  assign i1 = n3473; // (signal)
  /*# generated.vhdl:2252:17 */
  assign n3454 = |(cmd);
  /*# generated.vhdl:2255:34 */
  assign n3456 = i1 + 16'b0000000000000001;
  /*# generated.vhdl:2254:21 */
  assign n3458 = cmd == 2'b10;
  /*# generated.vhdl:2257:34 */
  assign n3460 = i1 + 16'b0000000000000010;
  /*# generated.vhdl:2256:21 */
  assign n3462 = cmd == 2'b01;
  /*# generated.vhdl:2258:21 */
  assign n3464 = cmd == 2'b11;
  /*# generated.vhdl:2253:17 */
  assign n3465 = {n3464, n3462, n3458};
  /*# generated.vhdl:2253:17 */
  always @*
    case (n3465)
      3'b100: n3466 = ovr;
      3'b010: n3466 = n3460;
      3'b001: n3466 = n3456;
      default: n3466 = i1;
    endcase
  /*# generated.vhdl:2251:9 */
  assign n3472 = n3454 ? n3466 : i1;
  /*# generated.vhdl:2251:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3473 <= 16'b0000000000000000;
    else
      n3473 <= n3472;
endmodule

module serialinstructionif_Brtl
  (input  clk,
   input  rst,
   output [7:0] doe,
   output [7:0] dmo,
   input  [7:0] dmi,
   input  pre,
   input  sta,
   input  [15:0] cpc,
   output [1:0] \ins[depth0] ,
   output [1:0] \ins[depth1] ,
   output [3:0] \ins[cmd] ,
   output [7:0] \ins[param0] ,
   output [7:0] \ins[param1] );
  wire [1:0] n3407;
  wire [1:0] n3408;
  wire [3:0] n3409;
  wire [7:0] n3410;
  wire [7:0] n3411;
  wire [1:0] cmd;
  wire [15:0] addr;
  wire [23:0] dso;
  wire [1:0] n3412;
  wire [7:0] \smif.doe ;
  wire [7:0] \smif.dmo ;
  wire [1:0] n3426;
  wire [1:0] n3428;
  wire [3:0] n3435;
  wire [7:0] n3443;
  wire [7:0] n3445;
  wire [23:0] n3447;
  wire [3:0] n3450; // mem_rd
  assign doe = \smif.doe ; //(module output)
  assign dmo = \smif.dmo ; //(module output)
  assign \ins[depth0]  = n3407; //(module output)
  assign \ins[depth1]  = n3408; //(module output)
  assign \ins[cmd]  = n3409; //(module output)
  assign \ins[param0]  = n3410; //(module output)
  assign \ins[param1]  = n3411; //(module output)
  /*# generated.vhdl:2899:8 */
  assign n3407 = n3447[1:0]; // extract
  /*# generated.vhdl:2899:8 */
  assign n3408 = n3447[3:2]; // extract
  /*# generated.vhdl:2899:8 */
  assign n3409 = n3447[7:4]; // extract
  /*# generated.vhdl:2899:8 */
  assign n3410 = n3447[15:8]; // extract
  /*# generated.vhdl:2899:8 */
  assign n3411 = n3447[23:16]; // extract
  /*# generated.vhdl:2919:12 */
  assign cmd = n3412; // (signal)
  /*# generated.vhdl:2920:12 */
  assign addr = cpc; // (signal)
  /*# generated.vhdl:2923:16 */
  assign n3412 = {sta, pre};
  /*# generated.vhdl:2926:5 */
  serialmemorymasterif_Brtl smif (
    .clk(clk),
    .rst(rst),
    .dmi(dmi),
    .cmd(cmd),
    .addr(addr),
    .doe(\smif.doe ),
    .dmo(\smif.dmo ),
    .dso(dso));
  /*# generated.vhdl:220:32 */
  assign n3426 = dso[23:22]; // extract
  /*# generated.vhdl:221:32 */
  assign n3428 = dso[21:20]; // extract
  /*# generated.vhdl:192:50 */
  assign n3435 = dso[19:16]; // extract
  /*# generated.vhdl:223:23 */
  assign n3443 = dso[15:8]; // extract
  /*# generated.vhdl:224:23 */
  assign n3445 = dso[7:0]; // extract
  /*# generated.vhdl:225:16 */
  assign n3447 = {n3445, n3443, n3450, n3428, n3426};
  /*# generated.vhdl:192:29 */
  reg [3:0] n3448[15:0] ; // memory
  initial begin
    n3448[15] = 4'b0000;
    n3448[14] = 4'b0000;
    n3448[13] = 4'b0000;
    n3448[12] = 4'b0000;
    n3448[11] = 4'b0000;
    n3448[10] = 4'b1010;
    n3448[9] = 4'b1001;
    n3448[8] = 4'b1000;
    n3448[7] = 4'b0111;
    n3448[6] = 4'b0110;
    n3448[5] = 4'b0101;
    n3448[4] = 4'b0100;
    n3448[3] = 4'b0011;
    n3448[2] = 4'b0010;
    n3448[1] = 4'b0001;
    n3448[0] = 4'b0000;
    end
  assign n3450 = n3448[n3435];
  /*# generated.vhdl:192:29 */
endmodule

module addressresolutionif_Brtl
  (input  clk,
   input  rst,
   input  en,
   output [1:0] flag,
   output [7:0] addr_a,
   output [7:0] addr_b,
   input  [7:0] din_a,
   input  [7:0] din_b,
   input  [1:0] \ins_i[depth0] ,
   input  [1:0] \ins_i[depth1] ,
   input  [3:0] \ins_i[cmd] ,
   input  [7:0] \ins_i[param0] ,
   input  [7:0] \ins_i[param1] ,
   output [1:0] \ins_o[depth0] ,
   output [1:0] \ins_o[depth1] ,
   output [3:0] \ins_o[cmd] ,
   output [7:0] \ins_o[param0] ,
   output [7:0] \ins_o[param1] );
  wire [23:0] n3230;
  wire [1:0] n3232;
  wire [1:0] n3233;
  wire [3:0] n3234;
  wire [7:0] n3235;
  wire [7:0] n3236;
  wire rerst;
  wire recycle;
  wire en_0;
  wire [1:0] i_d_0;
  wire [7:0] i_p_0;
  wire [7:0] o_p_0;
  wire en_1;
  wire [1:0] i_d_1;
  wire [7:0] i_p_1;
  wire [7:0] o_p_1;
  wire endl;
  wire [7:0] \are0.addr ;
  wire [7:0] \are1.addr ;
  wire n3242;
  wire [7:0] n3248;
  wire [7:0] n3249;
  wire [7:0] n3250;
  wire [7:0] n3251;
  wire [1:0] n3254;
  wire [1:0] n3256;
  wire [3:0] n3258;
  wire n3279;
  wire n3282;
  wire n3285;
  wire n3288;
  wire n3291;
  wire n3294;
  wire n3297;
  wire n3300;
  wire n3303;
  wire n3306;
  wire n3309;
  wire [10:0] n3310;
  reg [3:0] n3312;
  wire [3:0] n3316;
  wire [7:0] n3317;
  wire [15:0] n3318;
  wire [23:0] n3319;
  wire [1:0] n3329;
  wire [1:0] n3331;
  wire [3:0] n3338;
  wire [7:0] n3346;
  wire [7:0] n3348;
  wire [23:0] n3350;
  wire [3:0] n3366;
  wire n3368;
  wire n3369;
  wire n3370;
  wire [3:0] n3373;
  wire n3375;
  wire n3376;
  wire n3377;
  wire [1:0] n3380;
  wire n3382;
  wire n3383;
  wire n3384;
  wire n3385;
  wire [1:0] n3387;
  wire n3389;
  wire n3390;
  wire n3391;
  wire n3392;
  wire [1:0] n3393;
  wire [7:0] n3394;
  wire [1:0] n3395;
  wire [7:0] n3396;
  wire [1:0] n3397;
  wire [23:0] n3398;
  reg [23:0] n3399;
  reg n3400;
  wire [3:0] n3403; // mem_rd
  assign flag = n3397; //(module output)
  assign addr_a = \are0.addr ; //(module output)
  assign addr_b = \are1.addr ; //(module output)
  assign \ins_o[depth0]  = n3232; //(module output)
  assign \ins_o[depth1]  = n3233; //(module output)
  assign \ins_o[cmd]  = n3234; //(module output)
  assign \ins_o[param0]  = n3235; //(module output)
  assign \ins_o[param1]  = n3236; //(module output)
  /*# generated.vhdl:2380:8 */
  assign n3230 = {\ins_i[param1] , \ins_i[param0] , \ins_i[cmd] , \ins_i[depth1] , \ins_i[depth0] };
  /*# generated.vhdl:2380:8 */
  assign n3232 = n3399[1:0]; // extract
  /*# generated.vhdl:2380:8 */
  assign n3233 = n3399[3:2]; // extract
  /*# generated.vhdl:2380:8 */
  assign n3234 = n3399[7:4]; // extract
  /*# generated.vhdl:2380:8 */
  assign n3235 = n3399[15:8]; // extract
  /*# generated.vhdl:2380:8 */
  assign n3236 = n3399[23:16]; // extract
  /*# generated.vhdl:2403:12 */
  assign rerst = n3242; // (signal)
  /*# generated.vhdl:2405:12 */
  assign en_0 = n3385; // (signal)
  /*# generated.vhdl:2406:12 */
  assign i_d_0 = n3393; // (signal)
  /*# generated.vhdl:2407:12 */
  assign i_p_0 = n3394; // (signal)
  /*# generated.vhdl:2410:12 */
  assign en_1 = n3392; // (signal)
  /*# generated.vhdl:2411:12 */
  assign i_d_1 = n3395; // (signal)
  /*# generated.vhdl:2412:12 */
  assign i_p_1 = n3396; // (signal)
  /*# generated.vhdl:2415:12 */
  assign endl = n3400; // (signal)
  /*# generated.vhdl:2418:5 */
  addressresolutionengine_Brtl are0 (
    .clk(clk),
    .rst(rerst),
    .en(en_0),
    .din(din_a),
    .i_d(i_d_0),
    .i_p(i_p_0),
    .addr(\are0.addr ),
    .o_p(o_p_0));
  /*# generated.vhdl:2429:5 */
  addressresolutionengine_Brtl are1 (
    .clk(clk),
    .rst(rerst),
    .en(en_1),
    .din(din_b),
    .i_d(i_d_1),
    .i_p(i_p_1),
    .addr(\are1.addr ),
    .o_p(o_p_1));
  /*# generated.vhdl:2442:5 */
  edge_Bbehavioral_444d4678962b430a220e65fc651441febdde9a5b endedge (
    .clk(clk),
    .i(en),
    .o(recycle));
  /*# generated.vhdl:2450:21 */
  assign n3242 = rst | recycle;
  /*# generated.vhdl:2464:30 */
  assign n3248 = en_0 ? o_p_0 : n3249;
  /*# generated.vhdl:2464:57 */
  assign n3249 = n3230[15:8]; // extract
  /*# generated.vhdl:2465:30 */
  assign n3250 = en_1 ? o_p_1 : n3251;
  /*# generated.vhdl:2465:57 */
  assign n3251 = n3230[23:16]; // extract
  /*# generated.vhdl:2468:42 */
  assign n3254 = n3230[1:0]; // extract
  /*# generated.vhdl:2469:42 */
  assign n3256 = n3230[3:2]; // extract
  /*# generated.vhdl:2470:31 */
  assign n3258 = n3230[7:4]; // extract
  /*# generated.vhdl:198:17 */
  assign n3279 = n3258 == 4'b0000;
  /*# generated.vhdl:199:17 */
  assign n3282 = n3258 == 4'b0001;
  /*# generated.vhdl:200:17 */
  assign n3285 = n3258 == 4'b0010;
  /*# generated.vhdl:201:17 */
  assign n3288 = n3258 == 4'b0011;
  /*# generated.vhdl:202:17 */
  assign n3291 = n3258 == 4'b0100;
  /*# generated.vhdl:203:17 */
  assign n3294 = n3258 == 4'b0101;
  /*# generated.vhdl:204:17 */
  assign n3297 = n3258 == 4'b0110;
  /*# generated.vhdl:205:17 */
  assign n3300 = n3258 == 4'b0111;
  /*# generated.vhdl:206:17 */
  assign n3303 = n3258 == 4'b1000;
  /*# generated.vhdl:207:17 */
  assign n3306 = n3258 == 4'b1001;
  /*# generated.vhdl:208:17 */
  assign n3309 = n3258 == 4'b1010;
  /*# generated.vhdl:197:13 */
  assign n3310 = {n3309, n3306, n3303, n3300, n3297, n3294, n3291, n3288, n3285, n3282, n3279};
  /*# generated.vhdl:197:13 */
  always @*
    case (n3310)
      11'b10000000000: n3312 = 4'b1010;
      11'b01000000000: n3312 = 4'b1001;
      11'b00100000000: n3312 = 4'b1000;
      11'b00010000000: n3312 = 4'b0111;
      11'b00001000000: n3312 = 4'b0110;
      11'b00000100000: n3312 = 4'b0101;
      11'b00000010000: n3312 = 4'b0100;
      11'b00000001000: n3312 = 4'b0011;
      11'b00000000100: n3312 = 4'b0010;
      11'b00000000010: n3312 = 4'b0001;
      11'b00000000001: n3312 = 4'b0000;
      default: n3312 = 4'bX;
    endcase
  /*# generated.vhdl:251:27 */
  assign n3316 = {n3254, n3256};
  /*# generated.vhdl:251:35 */
  assign n3317 = {n3316, n3312};
  /*# generated.vhdl:251:42 */
  assign n3318 = {n3317, n3248};
  /*# generated.vhdl:251:50 */
  assign n3319 = {n3318, n3250};
  /*# generated.vhdl:220:32 */
  assign n3329 = n3319[23:22]; // extract
  /*# generated.vhdl:221:32 */
  assign n3331 = n3319[21:20]; // extract
  /*# generated.vhdl:192:50 */
  assign n3338 = n3319[19:16]; // extract
  /*# generated.vhdl:223:23 */
  assign n3346 = n3319[15:8]; // extract
  /*# generated.vhdl:224:23 */
  assign n3348 = n3319[7:0]; // extract
  /*# generated.vhdl:225:16 */
  assign n3350 = {n3348, n3346, n3403, n3331, n3329};
  /*# generated.vhdl:2478:31 */
  assign n3366 = n3399[7:4]; // extract
  /*# generated.vhdl:2478:35 */
  assign n3368 = n3366 == 4'b0110;
  /*# generated.vhdl:2478:41 */
  assign n3369 = endl & n3368;
  /*# generated.vhdl:2478:20 */
  assign n3370 = n3369 ? 1'b1 : 1'b0;
  /*# generated.vhdl:2479:31 */
  assign n3373 = n3399[7:4]; // extract
  /*# generated.vhdl:2479:35 */
  assign n3375 = n3373 == 4'b0000;
  /*# generated.vhdl:2479:41 */
  assign n3376 = endl & n3375;
  /*# generated.vhdl:2479:20 */
  assign n3377 = n3376 ? 1'b1 : 1'b0;
  /*# generated.vhdl:2481:28 */
  assign n3380 = n3230[1:0]; // extract
  /*# generated.vhdl:2481:35 */
  assign n3382 = n3380 == 2'b00;
  /*# generated.vhdl:2481:43 */
  assign n3383 = |(n3397);
  /*# generated.vhdl:2481:39 */
  assign n3384 = n3382 | n3383;
  /*# generated.vhdl:2481:17 */
  assign n3385 = n3384 ? 1'b0 : en;
  /*# generated.vhdl:2482:28 */
  assign n3387 = n3230[3:2]; // extract
  /*# generated.vhdl:2482:35 */
  assign n3389 = n3387 == 2'b00;
  /*# generated.vhdl:2482:43 */
  assign n3390 = |(n3397);
  /*# generated.vhdl:2482:39 */
  assign n3391 = n3389 | n3390;
  /*# generated.vhdl:2482:17 */
  assign n3392 = n3391 ? 1'b0 : en;
  /*# generated.vhdl:2484:20 */
  assign n3393 = n3230[1:0]; // extract
  /*# generated.vhdl:2485:20 */
  assign n3394 = n3230[15:8]; // extract
  /*# generated.vhdl:2487:20 */
  assign n3395 = n3230[3:2]; // extract
  /*# generated.vhdl:2488:20 */
  assign n3396 = n3230[23:16]; // extract
  /*# generated.vhdl:2388:9 */
  assign n3397 = {n3370, n3377};
  /*# generated.vhdl:2460:9 */
  assign n3398 = en ? n3350 : n3399;
  /*# generated.vhdl:2460:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3399 <= 24'b000000000000000000000000;
    else
      n3399 <= n3398;
  /*# generated.vhdl:2460:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3400 <= 1'b0;
    else
      n3400 <= en;
  /*# generated.vhdl:192:29 */
  reg [3:0] n3401[15:0] ; // memory
  initial begin
    n3401[15] = 4'b0000;
    n3401[14] = 4'b0000;
    n3401[13] = 4'b0000;
    n3401[12] = 4'b0000;
    n3401[11] = 4'b0000;
    n3401[10] = 4'b1010;
    n3401[9] = 4'b1001;
    n3401[8] = 4'b1000;
    n3401[7] = 4'b0111;
    n3401[6] = 4'b0110;
    n3401[5] = 4'b0101;
    n3401[4] = 4'b0100;
    n3401[3] = 4'b0011;
    n3401[2] = 4'b0010;
    n3401[1] = 4'b0001;
    n3401[0] = 4'b0000;
    end
  assign n3403 = n3401[n3338];
  /*# generated.vhdl:192:29 */
endmodule

module booleanoperationsengine_Brtl
  (input  clk,
   input  rst,
   input  mmmu,
   output mmsu,
   input  [7:0] mmmx,
   input  [7:0] mmma,
   input  [7:0] mmmb,
   output [7:0] mmmq);
  wire [1:0] s;
  wire [1:0] sn;
  wire [7:0] q;
  wire [7:0] qff;
  wire [7:0] x;
  wire [7:0] xff;
  wire [7:0] a;
  wire [7:0] aff;
  wire [7:0] b;
  wire [7:0] bff;
  wire n2896;
  wire [1:0] n2898;
  wire n2901;
  wire n2903;
  wire n2905;
  wire [3:0] n2906;
  reg [1:0] n2910;
  wire n2914;
  wire n2916;
  wire [7:0] n2917;
  wire n2919;
  wire [7:0] n2920;
  wire n2922;
  wire [7:0] n2923;
  wire n2925;
  wire [7:0] n2926;
  wire n2928;
  wire [7:0] n2929;
  wire [7:0] n2930;
  wire n2932;
  wire [7:0] n2933;
  wire [7:0] n2934;
  wire n2936;
  wire [7:0] n2937;
  wire [7:0] n2938;
  wire n2940;
  wire [7:0] n2941;
  wire n2943;
  wire [7:0] n2944;
  wire [7:0] n2945;
  wire n2947;
  wire [2:0] n2948;
  wire [30:0] n2949;
  wire [7:0] n2950;
  wire n2952;
  wire [2:0] n2953;
  wire [30:0] n2954;
  wire [7:0] n2955;
  wire n2957;
  wire [2:0] n2958;
  wire [30:0] n2959;
  wire n2962;
  wire [2:0] n2963;
  wire [30:0] n2964;
  wire n2967;
  wire [2:0] n2968;
  wire [30:0] n2969;
  wire [7:0] n2970;
  wire n2972;
  wire n2973;
  wire [2:0] n2975;
  wire n2976;
  wire [3:0] n2977;
  wire n2978;
  wire [4:0] n2979;
  wire n2980;
  wire n2981;
  wire [5:0] n2982;
  wire n2983;
  wire n2984;
  wire [6:0] n2985;
  wire n2986;
  wire n2987;
  wire [7:0] n2988;
  wire n2990;
  wire n2991;
  wire n2992;
  wire n2993;
  wire n2994;
  wire n2995;
  wire n2996;
  wire n2997;
  wire n2998;
  wire [7:0] n3001;
  wire [7:0] n3003;
  wire [7:0] n3005;
  wire [7:0] n3007;
  wire [7:0] n3009;
  wire [7:0] n3011;
  wire [7:0] n3013;
  wire [7:0] n3015;
  wire n3017;
  wire n3018;
  wire n3019;
  wire n3020;
  wire n3021;
  wire n3022;
  wire n3023;
  wire n3024;
  wire n3025;
  wire [7:0] n3028;
  wire [7:0] n3030;
  wire [7:0] n3032;
  wire [7:0] n3034;
  wire [7:0] n3036;
  wire [7:0] n3038;
  wire [7:0] n3040;
  wire [7:0] n3042;
  wire n3044;
  wire n3045;
  wire [7:0] n3047;
  wire n3048;
  wire [7:0] n3050;
  wire [7:0] n3051;
  wire n3052;
  wire [7:0] n3054;
  wire [7:0] n3055;
  wire n3056;
  wire [7:0] n3058;
  wire [7:0] n3059;
  wire n3060;
  wire [7:0] n3062;
  wire [7:0] n3063;
  wire n3064;
  wire [7:0] n3066;
  wire [7:0] n3067;
  wire n3068;
  wire [7:0] n3070;
  wire [7:0] n3071;
  wire n3072;
  wire [7:0] n3074;
  wire [7:0] n3075;
  wire n3077;
  wire n3078;
  wire n3079;
  wire [1:0] n3080;
  wire n3081;
  wire [2:0] n3082;
  wire n3083;
  wire [3:0] n3084;
  wire n3085;
  wire [4:0] n3086;
  wire n3087;
  wire [5:0] n3088;
  wire n3089;
  wire [6:0] n3090;
  wire n3091;
  wire [7:0] n3092;
  wire n3094;
  wire [3:0] n3095;
  wire [3:0] n3096;
  wire [7:0] n3097;
  wire n3099;
  wire n3100;
  wire n3101;
  wire n3102;
  wire n3103;
  wire n3104;
  wire n3105;
  wire n3106;
  wire n3107;
  wire [7:0] n3108;
  wire n3110;
  wire n3111;
  wire n3112;
  wire n3113;
  wire n3114;
  wire n3115;
  wire n3116;
  wire n3117;
  wire n3118;
  wire n3119;
  wire n3120;
  wire n3121;
  wire n3122;
  wire n3123;
  wire n3124;
  wire n3125;
  wire n3126;
  wire n3127;
  wire n3128;
  wire n3129;
  wire n3130;
  wire n3131;
  wire [7:0] n3134;
  wire [7:0] n3136;
  wire [7:0] n3138;
  wire [7:0] n3140;
  wire [7:0] n3142;
  wire [7:0] n3144;
  wire [7:0] n3146;
  wire n3148;
  wire n3149;
  wire [7:0] n3151;
  wire n3153;
  wire n3154;
  wire [7:0] n3156;
  wire n3158;
  wire n3159;
  wire [7:0] n3161;
  wire n3163;
  wire n3164;
  wire [7:0] n3166;
  wire n3168;
  wire n3169;
  wire [7:0] n3171;
  wire n3173;
  wire n3174;
  wire [7:0] n3176;
  wire n3178;
  wire n3179;
  wire [7:0] n3181;
  wire n3183;
  wire n3184;
  wire [7:0] n3186;
  wire n3188;
  wire [29:0] n3189;
  reg [7:0] n3190;
  wire n3192;
  wire n3194;
  wire [3:0] n3195;
  reg n3198;
  reg [7:0] n3201;
  reg [7:0] n3204;
  reg [7:0] n3206;
  reg [7:0] n3208;
  reg [7:0] n3210;
  reg [1:0] n3212;
  reg [7:0] n3213;
  reg [7:0] n3214;
  reg [7:0] n3215;
  reg [7:0] n3216;
  wire [7:0] n3217;
  wire [2:0] n3219;
  wire [7:0] n3220;
  wire [7:0] n3221;
  wire [7:0] n3222;
  wire [2:0] n3224;
  wire [7:0] n3225;
  wire [7:0] n3226;
  assign mmsu = n3198; //(module output)
  assign mmmq = n3201; //(module output)
  /*# generated.vhdl:4090:16 */
  assign s = n3212; // (signal)
  /*# generated.vhdl:4090:19 */
  assign sn = n2910; // (signal)
  /*# generated.vhdl:4093:16 */
  assign q = n3204; // (signal)
  /*# generated.vhdl:4093:19 */
  assign qff = n3213; // (signal)
  /*# generated.vhdl:4094:16 */
  assign x = n3206; // (signal)
  /*# generated.vhdl:4094:19 */
  assign xff = n3214; // (signal)
  /*# generated.vhdl:4095:16 */
  assign a = n3208; // (signal)
  /*# generated.vhdl:4095:19 */
  assign aff = n3215; // (signal)
  /*# generated.vhdl:4096:16 */
  assign b = n3210; // (signal)
  /*# generated.vhdl:4096:19 */
  assign bff = n3216; // (signal)
  /*# generated.vhdl:4121:17 */
  assign n2896 = s == 2'b00;
  /*# generated.vhdl:4122:38 */
  assign n2898 = mmmu ? 2'b10 : 2'b01;
  /*# generated.vhdl:4122:17 */
  assign n2901 = s == 2'b01;
  /*# generated.vhdl:4123:17 */
  assign n2903 = s == 2'b10;
  /*# generated.vhdl:4124:17 */
  assign n2905 = s == 2'b11;
  /*# generated.vhdl:4120:13 */
  assign n2906 = {n2905, n2903, n2901, n2896};
  /*# generated.vhdl:4120:13 */
  always @*
    case (n2906)
      4'b1000: n2910 = 2'b00;
      4'b0100: n2910 = 2'b11;
      4'b0010: n2910 = n2898;
      4'b0001: n2910 = 2'b01;
      default: n2910 = s;
    endcase
  /*# generated.vhdl:4141:17 */
  assign n2914 = s == 2'b00;
  /*# generated.vhdl:4146:17 */
  assign n2916 = s == 2'b01;
  /*# generated.vhdl:4153:48 */
  assign n2917 = aff & bff;
  /*# generated.vhdl:4153:25 */
  assign n2919 = xff == 8'b00000000;
  /*# generated.vhdl:4154:48 */
  assign n2920 = aff | bff;
  /*# generated.vhdl:4154:25 */
  assign n2922 = xff == 8'b00000001;
  /*# generated.vhdl:4155:48 */
  assign n2923 = aff ^ bff;
  /*# generated.vhdl:4155:25 */
  assign n2925 = xff == 8'b00000010;
  /*# generated.vhdl:4156:44 */
  assign n2926 = ~aff;
  /*# generated.vhdl:4156:25 */
  assign n2928 = xff == 8'b00000011;
  /*# generated.vhdl:4157:53 */
  assign n2929 = aff & bff;
  /*# generated.vhdl:4157:44 */
  assign n2930 = ~n2929;
  /*# generated.vhdl:4157:25 */
  assign n2932 = xff == 8'b00000100;
  /*# generated.vhdl:4158:53 */
  assign n2933 = aff | bff;
  /*# generated.vhdl:4158:44 */
  assign n2934 = ~n2933;
  /*# generated.vhdl:4158:25 */
  assign n2936 = xff == 8'b00000101;
  /*# generated.vhdl:4159:53 */
  assign n2937 = aff ^ bff;
  /*# generated.vhdl:4159:44 */
  assign n2938 = ~n2937;
  /*# generated.vhdl:4159:25 */
  assign n2940 = xff == 8'b00000110;
  /*# generated.vhdl:4160:44 */
  assign n2941 = ~bff;
  /*# generated.vhdl:4160:25 */
  assign n2943 = xff == 8'b00000111;
  /*# generated.vhdl:4161:52 */
  assign n2944 = ~bff;
  /*# generated.vhdl:4161:48 */
  assign n2945 = aff & n2944;
  /*# generated.vhdl:4161:25 */
  assign n2947 = xff == 8'b00001000;
  /*# generated.vhdl:4166:82 */
  assign n2948 = bff[2:0]; // extract
  /*# generated.vhdl:4166:59 */
  assign n2949 = {28'b0, n2948};  // uext
  /*# generated.vhdl:4166:33 */
  assign n2950 = aff << n2949;
  /*# generated.vhdl:4164:25 */
  assign n2952 = xff == 8'b00001001;
  /*# generated.vhdl:4170:83 */
  assign n2953 = bff[2:0]; // extract
  /*# generated.vhdl:4170:60 */
  assign n2954 = {28'b0, n2953};  // uext
  /*# generated.vhdl:4170:33 */
  assign n2955 = aff >> n2954;
  /*# generated.vhdl:4168:25 */
  assign n2957 = xff == 8'b00001010;
  /*# generated.vhdl:4174:83 */
  assign n2958 = bff[2:0]; // extract
  /*# generated.vhdl:4174:60 */
  assign n2959 = {28'b0, n2958};  // uext
  /*# generated.vhdl:4172:25 */
  assign n2962 = xff == 8'b00001011;
  /*# generated.vhdl:4178:84 */
  assign n2963 = bff[2:0]; // extract
  /*# generated.vhdl:4178:61 */
  assign n2964 = {28'b0, n2963};  // uext
  /*# generated.vhdl:4176:25 */
  assign n2967 = xff == 8'b00001100;
  /*# generated.vhdl:4182:81 */
  assign n2968 = bff[2:0]; // extract
  /*# generated.vhdl:4182:58 */
  assign n2969 = {28'b0, n2968};  // uext
  /*# generated.vhdl:4182:33 */
  assign n2970 = $signed(aff) >>> n2969;
  /*# generated.vhdl:4180:25 */
  assign n2972 = xff == 8'b00001101;
  /*# generated.vhdl:4186:45 */
  assign n2973 = |(aff);
  /*# generated.vhdl:4185:49 */
  assign n2975 = {2'b00, n2973};
  /*# generated.vhdl:4187:45 */
  assign n2976 = &(aff);
  /*# generated.vhdl:4186:53 */
  assign n2977 = {n2975, n2976};
  /*# generated.vhdl:4188:45 */
  assign n2978 = ^(aff);
  /*# generated.vhdl:4187:54 */
  assign n2979 = {n2977, n2978};
  /*# generated.vhdl:4189:50 */
  assign n2980 = |(aff);
  /*# generated.vhdl:4189:45 */
  assign n2981 = ~n2980;
  /*# generated.vhdl:4188:54 */
  assign n2982 = {n2979, n2981};
  /*# generated.vhdl:4190:50 */
  assign n2983 = &(aff);
  /*# generated.vhdl:4190:45 */
  assign n2984 = ~n2983;
  /*# generated.vhdl:4189:59 */
  assign n2985 = {n2982, n2984};
  /*# generated.vhdl:4191:50 */
  assign n2986 = ^(aff);
  /*# generated.vhdl:4191:45 */
  assign n2987 = ~n2986;
  /*# generated.vhdl:4190:60 */
  assign n2988 = {n2985, n2987};
  /*# generated.vhdl:4185:25 */
  assign n2990 = xff == 8'b00001110;
  /*# generated.vhdl:4195:35 */
  assign n2991 = aff[7]; // extract
  /*# generated.vhdl:4196:38 */
  assign n2992 = aff[6]; // extract
  /*# generated.vhdl:4197:38 */
  assign n2993 = aff[5]; // extract
  /*# generated.vhdl:4198:38 */
  assign n2994 = aff[4]; // extract
  /*# generated.vhdl:4199:38 */
  assign n2995 = aff[3]; // extract
  /*# generated.vhdl:4200:38 */
  assign n2996 = aff[2]; // extract
  /*# generated.vhdl:4201:38 */
  assign n2997 = aff[1]; // extract
  /*# generated.vhdl:4202:38 */
  assign n2998 = aff[0]; // extract
  /*# generated.vhdl:4202:29 */
  assign n3001 = n2998 ? 8'b00000111 : 8'b00001000;
  /*# generated.vhdl:4201:29 */
  assign n3003 = n2997 ? 8'b00000110 : n3001;
  /*# generated.vhdl:4200:29 */
  assign n3005 = n2996 ? 8'b00000101 : n3003;
  /*# generated.vhdl:4199:29 */
  assign n3007 = n2995 ? 8'b00000100 : n3005;
  /*# generated.vhdl:4198:29 */
  assign n3009 = n2994 ? 8'b00000011 : n3007;
  /*# generated.vhdl:4197:29 */
  assign n3011 = n2993 ? 8'b00000010 : n3009;
  /*# generated.vhdl:4196:29 */
  assign n3013 = n2992 ? 8'b00000001 : n3011;
  /*# generated.vhdl:4195:29 */
  assign n3015 = n2991 ? 8'b00000000 : n3013;
  /*# generated.vhdl:4194:25 */
  assign n3017 = xff == 8'b00001111;
  /*# generated.vhdl:4208:35 */
  assign n3018 = aff[0]; // extract
  /*# generated.vhdl:4209:38 */
  assign n3019 = aff[1]; // extract
  /*# generated.vhdl:4210:38 */
  assign n3020 = aff[2]; // extract
  /*# generated.vhdl:4211:38 */
  assign n3021 = aff[3]; // extract
  /*# generated.vhdl:4212:38 */
  assign n3022 = aff[4]; // extract
  /*# generated.vhdl:4213:38 */
  assign n3023 = aff[5]; // extract
  /*# generated.vhdl:4214:38 */
  assign n3024 = aff[6]; // extract
  /*# generated.vhdl:4215:38 */
  assign n3025 = aff[7]; // extract
  /*# generated.vhdl:4215:29 */
  assign n3028 = n3025 ? 8'b00000111 : 8'b00001000;
  /*# generated.vhdl:4214:29 */
  assign n3030 = n3024 ? 8'b00000110 : n3028;
  /*# generated.vhdl:4213:29 */
  assign n3032 = n3023 ? 8'b00000101 : n3030;
  /*# generated.vhdl:4212:29 */
  assign n3034 = n3022 ? 8'b00000100 : n3032;
  /*# generated.vhdl:4211:29 */
  assign n3036 = n3021 ? 8'b00000011 : n3034;
  /*# generated.vhdl:4210:29 */
  assign n3038 = n3020 ? 8'b00000010 : n3036;
  /*# generated.vhdl:4209:29 */
  assign n3040 = n3019 ? 8'b00000001 : n3038;
  /*# generated.vhdl:4208:29 */
  assign n3042 = n3018 ? 8'b00000000 : n3040;
  /*# generated.vhdl:4207:25 */
  assign n3044 = xff == 8'b00010000;
  /*# generated.vhdl:4222:65 */
  assign n3045 = aff[0]; // extract
  /*# generated.vhdl:4222:60 */
  assign n3047 = {7'b0000000, n3045};
  /*# generated.vhdl:4223:65 */
  assign n3048 = aff[1]; // extract
  /*# generated.vhdl:4223:60 */
  assign n3050 = {7'b0000000, n3048};
  /*# generated.vhdl:4222:74 */
  assign n3051 = n3047 + n3050;
  /*# generated.vhdl:4224:65 */
  assign n3052 = aff[2]; // extract
  /*# generated.vhdl:4224:60 */
  assign n3054 = {7'b0000000, n3052};
  /*# generated.vhdl:4223:74 */
  assign n3055 = n3051 + n3054;
  /*# generated.vhdl:4225:65 */
  assign n3056 = aff[3]; // extract
  /*# generated.vhdl:4225:60 */
  assign n3058 = {7'b0000000, n3056};
  /*# generated.vhdl:4224:74 */
  assign n3059 = n3055 + n3058;
  /*# generated.vhdl:4226:65 */
  assign n3060 = aff[4]; // extract
  /*# generated.vhdl:4226:60 */
  assign n3062 = {7'b0000000, n3060};
  /*# generated.vhdl:4225:74 */
  assign n3063 = n3059 + n3062;
  /*# generated.vhdl:4227:65 */
  assign n3064 = aff[5]; // extract
  /*# generated.vhdl:4227:60 */
  assign n3066 = {7'b0000000, n3064};
  /*# generated.vhdl:4226:74 */
  assign n3067 = n3063 + n3066;
  /*# generated.vhdl:4228:65 */
  assign n3068 = aff[6]; // extract
  /*# generated.vhdl:4228:60 */
  assign n3070 = {7'b0000000, n3068};
  /*# generated.vhdl:4227:74 */
  assign n3071 = n3067 + n3070;
  /*# generated.vhdl:4229:65 */
  assign n3072 = aff[7]; // extract
  /*# generated.vhdl:4229:60 */
  assign n3074 = {7'b0000000, n3072};
  /*# generated.vhdl:4228:74 */
  assign n3075 = n3071 + n3074;
  /*# generated.vhdl:4220:25 */
  assign n3077 = xff == 8'b00010001;
  /*# generated.vhdl:4233:37 */
  assign n3078 = aff[0]; // extract
  /*# generated.vhdl:4233:46 */
  assign n3079 = aff[1]; // extract
  /*# generated.vhdl:4233:41 */
  assign n3080 = {n3078, n3079};
  /*# generated.vhdl:4233:55 */
  assign n3081 = aff[2]; // extract
  /*# generated.vhdl:4233:50 */
  assign n3082 = {n3080, n3081};
  /*# generated.vhdl:4233:64 */
  assign n3083 = aff[3]; // extract
  /*# generated.vhdl:4233:59 */
  assign n3084 = {n3082, n3083};
  /*# generated.vhdl:4234:36 */
  assign n3085 = aff[4]; // extract
  /*# generated.vhdl:4233:68 */
  assign n3086 = {n3084, n3085};
  /*# generated.vhdl:4234:45 */
  assign n3087 = aff[5]; // extract
  /*# generated.vhdl:4234:40 */
  assign n3088 = {n3086, n3087};
  /*# generated.vhdl:4234:54 */
  assign n3089 = aff[6]; // extract
  /*# generated.vhdl:4234:49 */
  assign n3090 = {n3088, n3089};
  /*# generated.vhdl:4234:63 */
  assign n3091 = aff[7]; // extract
  /*# generated.vhdl:4234:58 */
  assign n3092 = {n3090, n3091};
  /*# generated.vhdl:4232:25 */
  assign n3094 = xff == 8'b00010010;
  /*# generated.vhdl:4238:37 */
  assign n3095 = aff[3:0]; // extract
  /*# generated.vhdl:4238:55 */
  assign n3096 = aff[7:4]; // extract
  /*# generated.vhdl:4238:50 */
  assign n3097 = {n3095, n3096};
  /*# generated.vhdl:4237:25 */
  assign n3099 = xff == 8'b00010011;
  /*# generated.vhdl:4242:48 */
  assign n3100 = aff[7]; // extract
  /*# generated.vhdl:4242:48 */
  assign n3101 = aff[7]; // extract
  /*# generated.vhdl:4242:48 */
  assign n3102 = aff[7]; // extract
  /*# generated.vhdl:4242:48 */
  assign n3103 = aff[7]; // extract
  /*# generated.vhdl:4242:48 */
  assign n3104 = aff[7]; // extract
  /*# generated.vhdl:4242:48 */
  assign n3105 = aff[7]; // extract
  /*# generated.vhdl:4242:48 */
  assign n3106 = aff[7]; // extract
  /*# generated.vhdl:4242:48 */
  assign n3107 = aff[7]; // extract
  /*# generated.vhdl:4242:34 */
  assign n3108 = {n3100, n3101, n3102, n3103, n3104, n3105, n3106, n3107};
  /*# generated.vhdl:4241:25 */
  assign n3110 = xff == 8'b00010100;
  /*# generated.vhdl:4246:35 */
  assign n3111 = aff[6]; // extract
  /*# generated.vhdl:4246:45 */
  assign n3112 = aff[7]; // extract
  /*# generated.vhdl:4246:39 */
  assign n3113 = n3111 != n3112;
  /*# generated.vhdl:4247:38 */
  assign n3114 = aff[5]; // extract
  /*# generated.vhdl:4247:48 */
  assign n3115 = aff[7]; // extract
  /*# generated.vhdl:4247:42 */
  assign n3116 = n3114 != n3115;
  /*# generated.vhdl:4248:38 */
  assign n3117 = aff[4]; // extract
  /*# generated.vhdl:4248:48 */
  assign n3118 = aff[7]; // extract
  /*# generated.vhdl:4248:42 */
  assign n3119 = n3117 != n3118;
  /*# generated.vhdl:4249:38 */
  assign n3120 = aff[3]; // extract
  /*# generated.vhdl:4249:48 */
  assign n3121 = aff[7]; // extract
  /*# generated.vhdl:4249:42 */
  assign n3122 = n3120 != n3121;
  /*# generated.vhdl:4250:38 */
  assign n3123 = aff[2]; // extract
  /*# generated.vhdl:4250:48 */
  assign n3124 = aff[7]; // extract
  /*# generated.vhdl:4250:42 */
  assign n3125 = n3123 != n3124;
  /*# generated.vhdl:4251:38 */
  assign n3126 = aff[1]; // extract
  /*# generated.vhdl:4251:48 */
  assign n3127 = aff[7]; // extract
  /*# generated.vhdl:4251:42 */
  assign n3128 = n3126 != n3127;
  /*# generated.vhdl:4252:38 */
  assign n3129 = aff[0]; // extract
  /*# generated.vhdl:4252:48 */
  assign n3130 = aff[7]; // extract
  /*# generated.vhdl:4252:42 */
  assign n3131 = n3129 != n3130;
  /*# generated.vhdl:4252:29 */
  assign n3134 = n3131 ? 8'b00000110 : 8'b00000111;
  /*# generated.vhdl:4251:29 */
  assign n3136 = n3128 ? 8'b00000101 : n3134;
  /*# generated.vhdl:4250:29 */
  assign n3138 = n3125 ? 8'b00000100 : n3136;
  /*# generated.vhdl:4249:29 */
  assign n3140 = n3122 ? 8'b00000011 : n3138;
  /*# generated.vhdl:4248:29 */
  assign n3142 = n3119 ? 8'b00000010 : n3140;
  /*# generated.vhdl:4247:29 */
  assign n3144 = n3116 ? 8'b00000001 : n3142;
  /*# generated.vhdl:4246:29 */
  assign n3146 = n3113 ? 8'b00000000 : n3144;
  /*# generated.vhdl:4245:25 */
  assign n3148 = xff == 8'b00010101;
  /*# generated.vhdl:4258:46 */
  assign n3149 = $unsigned(aff) < $unsigned(bff);
  /*# generated.vhdl:4258:29 */
  assign n3151 = n3149 ? 8'b00000001 : qff;
  /*# generated.vhdl:4257:25 */
  assign n3153 = xff == 8'b00010110;
  /*# generated.vhdl:4261:46 */
  assign n3154 = $unsigned(aff) > $unsigned(bff);
  /*# generated.vhdl:4261:29 */
  assign n3156 = n3154 ? 8'b00000001 : qff;
  /*# generated.vhdl:4260:25 */
  assign n3158 = xff == 8'b00010111;
  /*# generated.vhdl:4264:46 */
  assign n3159 = $unsigned(aff) <= $unsigned(bff);
  /*# generated.vhdl:4264:29 */
  assign n3161 = n3159 ? 8'b00000001 : qff;
  /*# generated.vhdl:4263:25 */
  assign n3163 = xff == 8'b00011000;
  /*# generated.vhdl:4267:46 */
  assign n3164 = $unsigned(aff) >= $unsigned(bff);
  /*# generated.vhdl:4267:29 */
  assign n3166 = n3164 ? 8'b00000001 : qff;
  /*# generated.vhdl:4266:25 */
  assign n3168 = xff == 8'b00011001;
  /*# generated.vhdl:4271:44 */
  assign n3169 = $signed(aff) < $signed(bff);
  /*# generated.vhdl:4271:29 */
  assign n3171 = n3169 ? 8'b00000001 : qff;
  /*# generated.vhdl:4270:25 */
  assign n3173 = xff == 8'b00011010;
  /*# generated.vhdl:4274:44 */
  assign n3174 = $signed(aff) > $signed(bff);
  /*# generated.vhdl:4274:29 */
  assign n3176 = n3174 ? 8'b00000001 : qff;
  /*# generated.vhdl:4273:25 */
  assign n3178 = xff == 8'b00011011;
  /*# generated.vhdl:4277:44 */
  assign n3179 = $signed(aff) <= $signed(bff);
  /*# generated.vhdl:4277:29 */
  assign n3181 = n3179 ? 8'b00000001 : qff;
  /*# generated.vhdl:4276:25 */
  assign n3183 = xff == 8'b00011100;
  /*# generated.vhdl:4280:44 */
  assign n3184 = $signed(aff) >= $signed(bff);
  /*# generated.vhdl:4280:29 */
  assign n3186 = n3184 ? 8'b00000001 : qff;
  /*# generated.vhdl:4279:25 */
  assign n3188 = xff == 8'b00011101;
  /*# generated.vhdl:4151:21 */
  assign n3189 = {n3188, n3183, n3178, n3173, n3168, n3163, n3158, n3153, n3148, n3110, n3099, n3094, n3077, n3044, n3017, n2990, n2972, n2967, n2962, n2957, n2952, n2947, n2943, n2940, n2936, n2932, n2928, n2925, n2922, n2919};
  /*# generated.vhdl:4151:21 */
  always @*
    case (n3189)
      30'b100000000000000000000000000000: n3190 = n3186;
      30'b010000000000000000000000000000: n3190 = n3181;
      30'b001000000000000000000000000000: n3190 = n3176;
      30'b000100000000000000000000000000: n3190 = n3171;
      30'b000010000000000000000000000000: n3190 = n3166;
      30'b000001000000000000000000000000: n3190 = n3161;
      30'b000000100000000000000000000000: n3190 = n3156;
      30'b000000010000000000000000000000: n3190 = n3151;
      30'b000000001000000000000000000000: n3190 = n3146;
      30'b000000000100000000000000000000: n3190 = n3108;
      30'b000000000010000000000000000000: n3190 = n3097;
      30'b000000000001000000000000000000: n3190 = n3092;
      30'b000000000000100000000000000000: n3190 = n3075;
      30'b000000000000010000000000000000: n3190 = n3042;
      30'b000000000000001000000000000000: n3190 = n3015;
      30'b000000000000000100000000000000: n3190 = n2988;
      30'b000000000000000010000000000000: n3190 = n2970;
      30'b000000000000000001000000000000: n3190 = n3226;
      30'b000000000000000000100000000000: n3190 = n3221;
      30'b000000000000000000010000000000: n3190 = n2955;
      30'b000000000000000000001000000000: n3190 = n2950;
      30'b000000000000000000000100000000: n3190 = n2945;
      30'b000000000000000000000010000000: n3190 = n2941;
      30'b000000000000000000000001000000: n3190 = n2938;
      30'b000000000000000000000000100000: n3190 = n2934;
      30'b000000000000000000000000010000: n3190 = n2930;
      30'b000000000000000000000000001000: n3190 = n2926;
      30'b000000000000000000000000000100: n3190 = n2923;
      30'b000000000000000000000000000010: n3190 = n2920;
      30'b000000000000000000000000000001: n3190 = n2917;
      default: n3190 = qff;
    endcase
  /*# generated.vhdl:4150:17 */
  assign n3192 = s == 2'b10;
  /*# generated.vhdl:4283:17 */
  assign n3194 = s == 2'b11;
  /*# generated.vhdl:4140:13 */
  assign n3195 = {n3194, n3192, n2916, n2914};
  /*# generated.vhdl:4140:13 */
  always @*
    case (n3195)
      4'b1000: n3198 = 1'b1;
      4'b0100: n3198 = 1'b0;
      4'b0010: n3198 = 1'b0;
      4'b0001: n3198 = 1'b0;
      default: n3198 = 1'b0;
    endcase
  /*# generated.vhdl:4140:13 */
  always @*
    case (n3195)
      4'b1000: n3201 = qff;
      4'b0100: n3201 = 8'b00000000;
      4'b0010: n3201 = 8'b00000000;
      4'b0001: n3201 = 8'b00000000;
      default: n3201 = 8'b00000000;
    endcase
  /*# generated.vhdl:4140:13 */
  always @*
    case (n3195)
      4'b1000: n3204 = qff;
      4'b0100: n3204 = n3190;
      4'b0010: n3204 = qff;
      4'b0001: n3204 = 8'b00000000;
      default: n3204 = qff;
    endcase
  /*# generated.vhdl:4140:13 */
  always @*
    case (n3195)
      4'b1000: n3206 = xff;
      4'b0100: n3206 = xff;
      4'b0010: n3206 = mmmx;
      4'b0001: n3206 = 8'b00000000;
      default: n3206 = xff;
    endcase
  /*# generated.vhdl:4140:13 */
  always @*
    case (n3195)
      4'b1000: n3208 = aff;
      4'b0100: n3208 = aff;
      4'b0010: n3208 = mmma;
      4'b0001: n3208 = 8'b00000000;
      default: n3208 = aff;
    endcase
  /*# generated.vhdl:4140:13 */
  always @*
    case (n3195)
      4'b1000: n3210 = bff;
      4'b0100: n3210 = bff;
      4'b0010: n3210 = mmmb;
      4'b0001: n3210 = 8'b00000000;
      default: n3210 = bff;
    endcase
  /*# generated.vhdl:4108:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3212 <= 2'b00;
    else
      n3212 <= sn;
  /*# generated.vhdl:4108:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3213 <= 8'b00000000;
    else
      n3213 <= q;
  /*# generated.vhdl:4108:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3214 <= 8'b00000000;
    else
      n3214 <= x;
  /*# generated.vhdl:4108:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3215 <= 8'b00000000;
    else
      n3215 <= a;
  /*# generated.vhdl:4108:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n3216 <= 8'b00000000;
    else
      n3216 <= b;
  /*# generated.vhdl:4174:33 */
  assign n3217 = aff << n2959;
  /*# generated.vhdl:4174:33 */
  assign n3219 = 3'b000 - n2958;
  /*# generated.vhdl:4174:33 */
  assign n3220 = aff >> n3219;
  /*# generated.vhdl:4174:33 */
  assign n3221 = n3217 | n3220;
  /*# generated.vhdl:4178:33 */
  assign n3222 = aff >> n2964;
  /*# generated.vhdl:4178:33 */
  assign n3224 = 3'b000 - n2963;
  /*# generated.vhdl:4178:33 */
  assign n3225 = aff << n3224;
  /*# generated.vhdl:4178:33 */
  assign n3226 = n3222 | n3225;
endmodule

module mmiobankif_Brtl_cc92828180ac9519547c9760317e014c3142fa1f
  (input  clk,
   input  rst,
   input  [1:0] rw,
   input  [4:0] addr,
   input  [7:0] mmmi,
   output [7:0] mmmo,
   input  [255:0] mm_i,
   input  [31:0] mmui,
   output [255:0] mm_o,
   output [31:0] mmuo,
   input  [4:0] mmapa,
   output [7:0] mmapo,
   input  [4:0] mmbpa,
   output [7:0] mmbpo);
  wire [255:0] mm;
  wire n1693;
  wire [4:0] n1696;
  wire [7:0] n1700;
  wire [4:0] n1704;
  wire [4:0] n1709;
  wire n1726;
  wire [7:0] n1727;
  wire n1731;
  wire [30:0] n1732;
  wire [31:0] n1733;
  wire n1735;
  wire n1736;
  wire n1739;
  wire n1756;
  wire [7:0] n1757;
  wire n1761;
  wire [30:0] n1762;
  wire [31:0] n1763;
  wire n1765;
  wire n1766;
  wire n1769;
  wire n1786;
  wire [7:0] n1787;
  wire n1791;
  wire [30:0] n1792;
  wire [31:0] n1793;
  wire n1795;
  wire n1796;
  wire n1799;
  wire n1816;
  wire [7:0] n1817;
  wire n1821;
  wire [30:0] n1822;
  wire [31:0] n1823;
  wire n1825;
  wire n1826;
  wire n1829;
  wire n1846;
  wire [7:0] n1847;
  wire n1851;
  wire [30:0] n1852;
  wire [31:0] n1853;
  wire n1855;
  wire n1856;
  wire n1859;
  wire n1876;
  wire [7:0] n1877;
  wire n1881;
  wire [30:0] n1882;
  wire [31:0] n1883;
  wire n1885;
  wire n1886;
  wire n1889;
  wire n1906;
  wire [30:0] n1907;
  wire [31:0] n1908;
  wire n1910;
  wire n1911;
  wire n1916;
  wire n1935;
  wire [7:0] n1936;
  wire n1940;
  wire [30:0] n1941;
  wire [31:0] n1942;
  wire n1944;
  wire n1945;
  wire n1948;
  wire n1965;
  wire [30:0] n1966;
  wire [31:0] n1967;
  wire n1969;
  wire n1970;
  wire n1975;
  wire n1994;
  wire [30:0] n1995;
  wire [31:0] n1996;
  wire n1998;
  wire n1999;
  wire n2004;
  wire n2023;
  wire [30:0] n2024;
  wire [31:0] n2025;
  wire n2027;
  wire n2028;
  wire n2033;
  wire n2052;
  wire [30:0] n2053;
  wire [31:0] n2054;
  wire n2056;
  wire n2057;
  wire n2062;
  wire n2081;
  wire [30:0] n2082;
  wire [31:0] n2083;
  wire n2085;
  wire n2086;
  wire n2091;
  wire n2110;
  wire [30:0] n2111;
  wire [31:0] n2112;
  wire n2114;
  wire n2115;
  wire n2120;
  wire n2139;
  wire [30:0] n2140;
  wire [31:0] n2141;
  wire n2143;
  wire n2144;
  wire n2149;
  wire n2168;
  wire [30:0] n2169;
  wire [31:0] n2170;
  wire n2172;
  wire n2173;
  wire n2178;
  wire n2197;
  wire [30:0] n2198;
  wire [31:0] n2199;
  wire n2201;
  wire n2202;
  wire n2207;
  wire n2226;
  wire [30:0] n2227;
  wire [31:0] n2228;
  wire n2230;
  wire n2231;
  wire n2236;
  wire n2255;
  wire [7:0] n2256;
  wire n2260;
  wire [30:0] n2261;
  wire [31:0] n2262;
  wire n2264;
  wire n2265;
  wire n2268;
  wire n2285;
  wire [30:0] n2286;
  wire [31:0] n2287;
  wire n2289;
  wire n2290;
  wire n2295;
  wire n2314;
  wire [30:0] n2315;
  wire [31:0] n2316;
  wire n2318;
  wire n2319;
  wire n2324;
  wire n2343;
  wire [30:0] n2344;
  wire [31:0] n2345;
  wire n2347;
  wire n2348;
  wire n2353;
  wire n2372;
  wire [7:0] n2373;
  wire n2377;
  wire [30:0] n2378;
  wire [31:0] n2379;
  wire n2381;
  wire n2382;
  wire n2385;
  wire n2402;
  wire [30:0] n2403;
  wire [31:0] n2404;
  wire n2406;
  wire n2407;
  wire n2412;
  wire n2431;
  wire [30:0] n2432;
  wire [31:0] n2433;
  wire n2435;
  wire n2436;
  wire n2441;
  wire n2460;
  wire [30:0] n2461;
  wire [31:0] n2462;
  wire n2464;
  wire n2465;
  wire n2470;
  wire n2489;
  wire [30:0] n2490;
  wire [31:0] n2491;
  wire n2493;
  wire n2494;
  wire n2499;
  wire n2518;
  wire [7:0] n2519;
  wire n2523;
  wire [30:0] n2524;
  wire [31:0] n2525;
  wire n2527;
  wire n2528;
  wire n2531;
  wire n2548;
  wire [30:0] n2549;
  wire [31:0] n2550;
  wire n2552;
  wire n2553;
  wire n2558;
  wire n2577;
  wire [30:0] n2578;
  wire [31:0] n2579;
  wire n2581;
  wire n2582;
  wire n2587;
  wire n2606;
  wire [7:0] n2607;
  wire n2611;
  wire [30:0] n2612;
  wire [31:0] n2613;
  wire n2615;
  wire n2616;
  wire n2619;
  wire n2636;
  wire [30:0] n2637;
  wire [31:0] n2638;
  wire n2640;
  wire n2641;
  wire n2646;
  wire [255:0] n2659;
  wire [255:0] n2660;
  wire [31:0] n2661;
  reg [7:0] n2662;
  reg [7:0] n2663;
  reg [7:0] n2664;
  reg [7:0] n2665;
  reg [7:0] n2666;
  reg [7:0] n2667;
  reg [7:0] n2668;
  wire [7:0] n2669;
  wire [7:0] n2670;
  reg [7:0] n2671;
  reg [7:0] n2672;
  wire [7:0] n2673;
  wire [7:0] n2674;
  reg [7:0] n2675;
  wire [7:0] n2676;
  wire [7:0] n2677;
  reg [7:0] n2678;
  wire [7:0] n2679;
  wire [7:0] n2680;
  reg [7:0] n2681;
  wire [7:0] n2682;
  wire [7:0] n2683;
  reg [7:0] n2684;
  wire [7:0] n2685;
  wire [7:0] n2686;
  reg [7:0] n2687;
  wire [7:0] n2688;
  wire [7:0] n2689;
  reg [7:0] n2690;
  wire [7:0] n2691;
  wire [7:0] n2692;
  reg [7:0] n2693;
  wire [7:0] n2694;
  wire [7:0] n2695;
  reg [7:0] n2696;
  wire [7:0] n2697;
  wire [7:0] n2698;
  reg [7:0] n2699;
  wire [7:0] n2700;
  wire [7:0] n2701;
  reg [7:0] n2702;
  reg [7:0] n2703;
  wire [7:0] n2704;
  wire [7:0] n2705;
  reg [7:0] n2706;
  wire [7:0] n2707;
  wire [7:0] n2708;
  reg [7:0] n2709;
  wire [7:0] n2710;
  wire [7:0] n2711;
  reg [7:0] n2712;
  reg [7:0] n2713;
  wire [7:0] n2714;
  wire [7:0] n2715;
  reg [7:0] n2716;
  wire [7:0] n2717;
  wire [7:0] n2718;
  reg [7:0] n2719;
  wire [7:0] n2720;
  wire [7:0] n2721;
  reg [7:0] n2722;
  wire [7:0] n2723;
  wire [7:0] n2724;
  reg [7:0] n2725;
  reg [7:0] n2726;
  wire [7:0] n2727;
  wire [7:0] n2728;
  reg [7:0] n2729;
  wire [7:0] n2730;
  wire [7:0] n2731;
  reg [7:0] n2732;
  reg [7:0] n2733;
  wire [7:0] n2734;
  wire [7:0] n2735;
  reg [7:0] n2736;
  reg n2737;
  reg n2738;
  reg n2739;
  reg n2740;
  reg n2741;
  reg n2742;
  reg n2743;
  reg n2744;
  reg n2745;
  reg n2746;
  reg n2747;
  reg n2748;
  reg n2749;
  reg n2750;
  reg n2751;
  reg n2752;
  reg n2753;
  reg n2754;
  reg n2755;
  reg n2756;
  reg n2757;
  reg n2758;
  reg n2759;
  reg n2760;
  reg n2761;
  reg n2762;
  reg n2763;
  reg n2764;
  reg n2765;
  reg n2766;
  reg n2767;
  reg n2768;
  wire n2769;
  wire [7:0] n2770;
  reg [7:0] n2771;
  wire n2772;
  wire [7:0] n2773;
  reg [7:0] n2774;
  wire [7:0] n2775;
  wire [7:0] n2776;
  reg [7:0] n2777;
  wire [7:0] n2778;
  wire [7:0] n2779;
  reg [7:0] n2780;
  wire [7:0] n2781;
  wire [7:0] n2782;
  reg [7:0] n2783;
  wire [7:0] n2784;
  wire [7:0] n2785;
  reg [7:0] n2786;
  wire [7:0] n2787;
  wire [7:0] n2788;
  reg [7:0] n2789;
  wire [7:0] n2790;
  wire [7:0] n2791;
  reg [7:0] n2792;
  wire [7:0] n2793;
  wire [7:0] n2794;
  reg [7:0] n2795;
  wire [7:0] n2796;
  wire [7:0] n2797;
  reg [7:0] n2798;
  wire [7:0] n2799;
  wire [7:0] n2800;
  reg [7:0] n2801;
  wire [7:0] n2802;
  wire [7:0] n2803;
  reg [7:0] n2804;
  wire [7:0] n2805;
  wire [7:0] n2806;
  reg [7:0] n2807;
  wire [7:0] n2808;
  wire [7:0] n2809;
  reg [7:0] n2810;
  wire [7:0] n2811;
  wire [7:0] n2812;
  reg [7:0] n2813;
  wire [7:0] n2814;
  wire [7:0] n2815;
  reg [7:0] n2816;
  wire [7:0] n2817;
  wire [7:0] n2818;
  reg [7:0] n2819;
  wire [7:0] n2820;
  wire [7:0] n2821;
  reg [7:0] n2822;
  wire [7:0] n2823;
  wire [7:0] n2824;
  reg [7:0] n2825;
  wire [7:0] n2826;
  wire [7:0] n2827;
  reg [7:0] n2828;
  wire [7:0] n2829;
  wire [7:0] n2830;
  reg [7:0] n2831;
  wire [7:0] n2832;
  wire [7:0] n2833;
  reg [7:0] n2834;
  wire [7:0] n2835;
  wire [7:0] n2836;
  reg [7:0] n2837;
  wire [7:0] n2838;
  wire [7:0] n2839;
  reg [7:0] n2840;
  wire [7:0] n2841;
  wire [7:0] n2842;
  reg [7:0] n2843;
  wire [7:0] n2844;
  wire [7:0] n2845;
  reg [7:0] n2846;
  wire [7:0] n2847;
  wire [7:0] n2848;
  reg [7:0] n2849;
  wire [7:0] n2850;
  wire [7:0] n2851;
  reg [7:0] n2852;
  wire [7:0] n2853;
  wire [7:0] n2854;
  reg [7:0] n2855;
  wire [7:0] n2856;
  wire [7:0] n2857;
  reg [7:0] n2858;
  wire [7:0] n2859;
  wire [7:0] n2860;
  reg [7:0] n2861;
  wire [7:0] n2862;
  wire [7:0] n2863;
  reg [7:0] n2864;
  wire [7:0] n2865;
  wire [7:0] n2866;
  reg [7:0] n2867;
  wire [7:0] n2868;
  wire [7:0] n2869;
  reg [7:0] n2870;
  wire [7:0] n2871;
  wire [7:0] n2872;
  wire [7:0] n2873;
  assign mmmo = n2662; //(module output)
  assign mm_o = n2660; //(module output)
  assign mmuo = n2661; //(module output)
  assign mmapo = n2771; //(module output)
  assign mmbpo = n2774; //(module output)
  /*# generated.vhdl:3618:12 */
  assign mm = n2659; // (signal)
  /*# generated.vhdl:3627:19 */
  assign n1693 = rw == 2'b10;
  /*# generated.vhdl:3628:28 */
  assign n1696 = 5'b11111 - addr;
  /*# generated.vhdl:3627:13 */
  assign n1700 = n1693 ? n2871 : 8'b00000000;
  /*# generated.vhdl:3631:25 */
  assign n1704 = 5'b11111 - mmapa;
  /*# generated.vhdl:3632:25 */
  assign n1709 = 5'b11111 - mmbpa;
  /*# generated.vhdl:3664:28 */
  assign n1726 = mmui[0]; // extract
  /*# generated.vhdl:3665:38 */
  assign n1727 = mm_i[255:248]; // extract
  /*# generated.vhdl:3668:27 */
  assign n1731 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n1732 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1733 = {1'b0, n1732};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1735 = n1733 == 32'b00000000000000000000000000000000;
  /*# generated.vhdl:3668:34 */
  assign n1736 = n1735 & n1731;
  /*# generated.vhdl:3668:21 */
  assign n1739 = n1736 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3664:28 */
  assign n1756 = mmui[1]; // extract
  /*# generated.vhdl:3665:38 */
  assign n1757 = mm_i[247:240]; // extract
  /*# generated.vhdl:3668:27 */
  assign n1761 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n1762 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1763 = {1'b0, n1762};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1765 = n1763 == 32'b00000000000000000000000000000001;
  /*# generated.vhdl:3668:34 */
  assign n1766 = n1765 & n1761;
  /*# generated.vhdl:3668:21 */
  assign n1769 = n1766 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3664:28 */
  assign n1786 = mmui[2]; // extract
  /*# generated.vhdl:3665:38 */
  assign n1787 = mm_i[239:232]; // extract
  /*# generated.vhdl:3668:27 */
  assign n1791 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n1792 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1793 = {1'b0, n1792};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1795 = n1793 == 32'b00000000000000000000000000000010;
  /*# generated.vhdl:3668:34 */
  assign n1796 = n1795 & n1791;
  /*# generated.vhdl:3668:21 */
  assign n1799 = n1796 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3664:28 */
  assign n1816 = mmui[3]; // extract
  /*# generated.vhdl:3665:38 */
  assign n1817 = mm_i[231:224]; // extract
  /*# generated.vhdl:3668:27 */
  assign n1821 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n1822 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1823 = {1'b0, n1822};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1825 = n1823 == 32'b00000000000000000000000000000011;
  /*# generated.vhdl:3668:34 */
  assign n1826 = n1825 & n1821;
  /*# generated.vhdl:3668:21 */
  assign n1829 = n1826 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3664:28 */
  assign n1846 = mmui[4]; // extract
  /*# generated.vhdl:3665:38 */
  assign n1847 = mm_i[223:216]; // extract
  /*# generated.vhdl:3668:27 */
  assign n1851 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n1852 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1853 = {1'b0, n1852};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1855 = n1853 == 32'b00000000000000000000000000000100;
  /*# generated.vhdl:3668:34 */
  assign n1856 = n1855 & n1851;
  /*# generated.vhdl:3668:21 */
  assign n1859 = n1856 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3664:28 */
  assign n1876 = mmui[5]; // extract
  /*# generated.vhdl:3665:38 */
  assign n1877 = mm_i[215:208]; // extract
  /*# generated.vhdl:3668:27 */
  assign n1881 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n1882 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1883 = {1'b0, n1882};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1885 = n1883 == 32'b00000000000000000000000000000101;
  /*# generated.vhdl:3668:34 */
  assign n1886 = n1885 & n1881;
  /*# generated.vhdl:3668:21 */
  assign n1889 = n1886 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n1906 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n1907 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n1908 = {1'b0, n1907};  // uext
  /*# generated.vhdl:3645:55 */
  assign n1910 = n1908 == 32'b00000000000000000000000000000110;
  /*# generated.vhdl:3645:34 */
  assign n1911 = n1910 & n1906;
  /*# generated.vhdl:3645:21 */
  assign n1916 = n1911 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3664:28 */
  assign n1935 = mmui[7]; // extract
  /*# generated.vhdl:3665:38 */
  assign n1936 = mm_i[199:192]; // extract
  /*# generated.vhdl:3668:27 */
  assign n1940 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n1941 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1942 = {1'b0, n1941};  // uext
  /*# generated.vhdl:3668:55 */
  assign n1944 = n1942 == 32'b00000000000000000000000000000111;
  /*# generated.vhdl:3668:34 */
  assign n1945 = n1944 & n1940;
  /*# generated.vhdl:3668:21 */
  assign n1948 = n1945 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n1965 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n1966 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n1967 = {1'b0, n1966};  // uext
  /*# generated.vhdl:3645:55 */
  assign n1969 = n1967 == 32'b00000000000000000000000000001000;
  /*# generated.vhdl:3645:34 */
  assign n1970 = n1969 & n1965;
  /*# generated.vhdl:3645:21 */
  assign n1975 = n1970 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n1994 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n1995 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n1996 = {1'b0, n1995};  // uext
  /*# generated.vhdl:3645:55 */
  assign n1998 = n1996 == 32'b00000000000000000000000000001001;
  /*# generated.vhdl:3645:34 */
  assign n1999 = n1998 & n1994;
  /*# generated.vhdl:3645:21 */
  assign n2004 = n1999 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2023 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2024 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2025 = {1'b0, n2024};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2027 = n2025 == 32'b00000000000000000000000000001010;
  /*# generated.vhdl:3645:34 */
  assign n2028 = n2027 & n2023;
  /*# generated.vhdl:3645:21 */
  assign n2033 = n2028 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2052 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2053 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2054 = {1'b0, n2053};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2056 = n2054 == 32'b00000000000000000000000000001011;
  /*# generated.vhdl:3645:34 */
  assign n2057 = n2056 & n2052;
  /*# generated.vhdl:3645:21 */
  assign n2062 = n2057 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2081 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2082 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2083 = {1'b0, n2082};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2085 = n2083 == 32'b00000000000000000000000000001100;
  /*# generated.vhdl:3645:34 */
  assign n2086 = n2085 & n2081;
  /*# generated.vhdl:3645:21 */
  assign n2091 = n2086 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2110 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2111 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2112 = {1'b0, n2111};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2114 = n2112 == 32'b00000000000000000000000000001101;
  /*# generated.vhdl:3645:34 */
  assign n2115 = n2114 & n2110;
  /*# generated.vhdl:3645:21 */
  assign n2120 = n2115 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2139 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2140 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2141 = {1'b0, n2140};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2143 = n2141 == 32'b00000000000000000000000000001110;
  /*# generated.vhdl:3645:34 */
  assign n2144 = n2143 & n2139;
  /*# generated.vhdl:3645:21 */
  assign n2149 = n2144 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2168 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2169 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2170 = {1'b0, n2169};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2172 = n2170 == 32'b00000000000000000000000000001111;
  /*# generated.vhdl:3645:34 */
  assign n2173 = n2172 & n2168;
  /*# generated.vhdl:3645:21 */
  assign n2178 = n2173 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2197 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2198 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2199 = {1'b0, n2198};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2201 = n2199 == 32'b00000000000000000000000000010000;
  /*# generated.vhdl:3645:34 */
  assign n2202 = n2201 & n2197;
  /*# generated.vhdl:3645:21 */
  assign n2207 = n2202 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2226 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2227 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2228 = {1'b0, n2227};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2230 = n2228 == 32'b00000000000000000000000000010001;
  /*# generated.vhdl:3645:34 */
  assign n2231 = n2230 & n2226;
  /*# generated.vhdl:3645:21 */
  assign n2236 = n2231 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3664:28 */
  assign n2255 = mmui[18]; // extract
  /*# generated.vhdl:3665:38 */
  assign n2256 = mm_i[111:104]; // extract
  /*# generated.vhdl:3668:27 */
  assign n2260 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n2261 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n2262 = {1'b0, n2261};  // uext
  /*# generated.vhdl:3668:55 */
  assign n2264 = n2262 == 32'b00000000000000000000000000010010;
  /*# generated.vhdl:3668:34 */
  assign n2265 = n2264 & n2260;
  /*# generated.vhdl:3668:21 */
  assign n2268 = n2265 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2285 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2286 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2287 = {1'b0, n2286};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2289 = n2287 == 32'b00000000000000000000000000010011;
  /*# generated.vhdl:3645:34 */
  assign n2290 = n2289 & n2285;
  /*# generated.vhdl:3645:21 */
  assign n2295 = n2290 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2314 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2315 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2316 = {1'b0, n2315};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2318 = n2316 == 32'b00000000000000000000000000010100;
  /*# generated.vhdl:3645:34 */
  assign n2319 = n2318 & n2314;
  /*# generated.vhdl:3645:21 */
  assign n2324 = n2319 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2343 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2344 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2345 = {1'b0, n2344};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2347 = n2345 == 32'b00000000000000000000000000010101;
  /*# generated.vhdl:3645:34 */
  assign n2348 = n2347 & n2343;
  /*# generated.vhdl:3645:21 */
  assign n2353 = n2348 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3664:28 */
  assign n2372 = mmui[22]; // extract
  /*# generated.vhdl:3665:38 */
  assign n2373 = mm_i[79:72]; // extract
  /*# generated.vhdl:3668:27 */
  assign n2377 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n2378 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n2379 = {1'b0, n2378};  // uext
  /*# generated.vhdl:3668:55 */
  assign n2381 = n2379 == 32'b00000000000000000000000000010110;
  /*# generated.vhdl:3668:34 */
  assign n2382 = n2381 & n2377;
  /*# generated.vhdl:3668:21 */
  assign n2385 = n2382 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2402 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2403 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2404 = {1'b0, n2403};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2406 = n2404 == 32'b00000000000000000000000000010111;
  /*# generated.vhdl:3645:34 */
  assign n2407 = n2406 & n2402;
  /*# generated.vhdl:3645:21 */
  assign n2412 = n2407 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2431 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2432 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2433 = {1'b0, n2432};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2435 = n2433 == 32'b00000000000000000000000000011000;
  /*# generated.vhdl:3645:34 */
  assign n2436 = n2435 & n2431;
  /*# generated.vhdl:3645:21 */
  assign n2441 = n2436 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2460 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2461 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2462 = {1'b0, n2461};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2464 = n2462 == 32'b00000000000000000000000000011001;
  /*# generated.vhdl:3645:34 */
  assign n2465 = n2464 & n2460;
  /*# generated.vhdl:3645:21 */
  assign n2470 = n2465 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2489 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2490 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2491 = {1'b0, n2490};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2493 = n2491 == 32'b00000000000000000000000000011010;
  /*# generated.vhdl:3645:34 */
  assign n2494 = n2493 & n2489;
  /*# generated.vhdl:3645:21 */
  assign n2499 = n2494 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3664:28 */
  assign n2518 = mmui[27]; // extract
  /*# generated.vhdl:3665:38 */
  assign n2519 = mm_i[39:32]; // extract
  /*# generated.vhdl:3668:27 */
  assign n2523 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n2524 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n2525 = {1'b0, n2524};  // uext
  /*# generated.vhdl:3668:55 */
  assign n2527 = n2525 == 32'b00000000000000000000000000011011;
  /*# generated.vhdl:3668:34 */
  assign n2528 = n2527 & n2523;
  /*# generated.vhdl:3668:21 */
  assign n2531 = n2528 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2548 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2549 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2550 = {1'b0, n2549};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2552 = n2550 == 32'b00000000000000000000000000011100;
  /*# generated.vhdl:3645:34 */
  assign n2553 = n2552 & n2548;
  /*# generated.vhdl:3645:21 */
  assign n2558 = n2553 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2577 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2578 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2579 = {1'b0, n2578};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2581 = n2579 == 32'b00000000000000000000000000011101;
  /*# generated.vhdl:3645:34 */
  assign n2582 = n2581 & n2577;
  /*# generated.vhdl:3645:21 */
  assign n2587 = n2582 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3664:28 */
  assign n2606 = mmui[30]; // extract
  /*# generated.vhdl:3665:38 */
  assign n2607 = mm_i[15:8]; // extract
  /*# generated.vhdl:3668:27 */
  assign n2611 = rw == 2'b01;
  /*# generated.vhdl:3668:38 */
  assign n2612 = {26'b0, addr};  // uext
  /*# generated.vhdl:3668:55 */
  assign n2613 = {1'b0, n2612};  // uext
  /*# generated.vhdl:3668:55 */
  assign n2615 = n2613 == 32'b00000000000000000000000000011110;
  /*# generated.vhdl:3668:34 */
  assign n2616 = n2615 & n2611;
  /*# generated.vhdl:3668:21 */
  assign n2619 = n2616 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3645:27 */
  assign n2636 = rw == 2'b01;
  /*# generated.vhdl:3645:38 */
  assign n2637 = {26'b0, addr};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2638 = {1'b0, n2637};  // uext
  /*# generated.vhdl:3645:55 */
  assign n2640 = n2638 == 32'b00000000000000000000000000011111;
  /*# generated.vhdl:3645:34 */
  assign n2641 = n2640 & n2636;
  /*# generated.vhdl:3645:21 */
  assign n2646 = n2641 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3618:12 */
  assign n2659 = {n2777, n2780, n2783, n2786, n2789, n2792, n2795, n2798, n2801, n2804, n2807, n2810, n2813, n2816, n2819, n2822, n2825, n2828, n2831, n2834, n2837, n2840, n2843, n2846, n2849, n2852, n2855, n2858, n2861, n2864, n2867, n2870};
  /*# generated.vhdl:3605:9 */
  assign n2660 = {n2663, n2664, n2665, n2666, n2667, n2668, n2671, n2672, n2675, n2678, n2681, n2684, n2687, n2690, n2693, n2696, n2699, n2702, n2703, n2706, n2709, n2712, n2713, n2716, n2719, n2722, n2725, n2726, n2729, n2732, n2733, n2736};
  /*# generated.vhdl:3606:9 */
  assign n2661 = {n2737, n2738, n2739, n2740, n2741, n2742, n2743, n2744, n2745, n2746, n2747, n2748, n2749, n2750, n2751, n2752, n2753, n2754, n2755, n2756, n2757, n2758, n2759, n2760, n2761, n2762, n2763, n2764, n2765, n2766, n2767, n2768};
  /*# generated.vhdl:3624:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2662 <= 8'b00000000;
    else
      n2662 <= n1700;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2663 <= 8'b00000000;
    else
      n2663 <= 8'b00000000;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2664 <= 8'b00000000;
    else
      n2664 <= 8'b00000000;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2665 <= 8'b00000000;
    else
      n2665 <= 8'b00000000;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2666 <= 8'b00000000;
    else
      n2666 <= 8'b00000000;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2667 <= 8'b00000000;
    else
      n2667 <= 8'b00000000;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2668 <= 8'b00000000;
    else
      n2668 <= 8'b00000000;
  /*# generated.vhdl:3644:17 */
  assign n2669 = n2660[207:200]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2670 = n1911 ? mmmi : n2669;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2671 <= 8'b00000000;
    else
      n2671 <= n2670;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2672 <= 8'b00000000;
    else
      n2672 <= 8'b00000000;
  /*# generated.vhdl:3644:17 */
  assign n2673 = n2660[191:184]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2674 = n1970 ? mmmi : n2673;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2675 <= 8'b00000000;
    else
      n2675 <= n2674;
  /*# generated.vhdl:3644:17 */
  assign n2676 = n2660[183:176]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2677 = n1999 ? mmmi : n2676;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2678 <= 8'b00000000;
    else
      n2678 <= n2677;
  /*# generated.vhdl:3644:17 */
  assign n2679 = n2660[175:168]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2680 = n2028 ? mmmi : n2679;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2681 <= 8'b00000000;
    else
      n2681 <= n2680;
  /*# generated.vhdl:3644:17 */
  assign n2682 = n2660[167:160]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2683 = n2057 ? mmmi : n2682;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2684 <= 8'b00000000;
    else
      n2684 <= n2683;
  /*# generated.vhdl:3644:17 */
  assign n2685 = n2660[159:152]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2686 = n2086 ? mmmi : n2685;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2687 <= 8'b00000000;
    else
      n2687 <= n2686;
  /*# generated.vhdl:3644:17 */
  assign n2688 = n2660[151:144]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2689 = n2115 ? mmmi : n2688;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2690 <= 8'b00000000;
    else
      n2690 <= n2689;
  /*# generated.vhdl:3644:17 */
  assign n2691 = n2660[143:136]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2692 = n2144 ? mmmi : n2691;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2693 <= 8'b00000000;
    else
      n2693 <= n2692;
  /*# generated.vhdl:3644:17 */
  assign n2694 = n2660[135:128]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2695 = n2173 ? mmmi : n2694;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2696 <= 8'b00000000;
    else
      n2696 <= n2695;
  /*# generated.vhdl:3644:17 */
  assign n2697 = n2660[127:120]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2698 = n2202 ? mmmi : n2697;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2699 <= 8'b00000000;
    else
      n2699 <= n2698;
  /*# generated.vhdl:3644:17 */
  assign n2700 = n2660[119:112]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2701 = n2231 ? mmmi : n2700;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2702 <= 8'b00000000;
    else
      n2702 <= n2701;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2703 <= 8'b00000000;
    else
      n2703 <= 8'b00000000;
  /*# generated.vhdl:3644:17 */
  assign n2704 = n2660[103:96]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2705 = n2290 ? mmmi : n2704;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2706 <= 8'b00000000;
    else
      n2706 <= n2705;
  /*# generated.vhdl:3644:17 */
  assign n2707 = n2660[95:88]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2708 = n2319 ? mmmi : n2707;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2709 <= 8'b00000000;
    else
      n2709 <= n2708;
  /*# generated.vhdl:3644:17 */
  assign n2710 = n2660[87:80]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2711 = n2348 ? mmmi : n2710;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2712 <= 8'b00000000;
    else
      n2712 <= n2711;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2713 <= 8'b00000000;
    else
      n2713 <= 8'b00000000;
  /*# generated.vhdl:3644:17 */
  assign n2714 = n2660[71:64]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2715 = n2407 ? mmmi : n2714;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2716 <= 8'b00000000;
    else
      n2716 <= n2715;
  /*# generated.vhdl:3644:17 */
  assign n2717 = n2660[63:56]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2718 = n2436 ? mmmi : n2717;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2719 <= 8'b00000000;
    else
      n2719 <= n2718;
  /*# generated.vhdl:3644:17 */
  assign n2720 = n2660[55:48]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2721 = n2465 ? mmmi : n2720;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2722 <= 8'b00000000;
    else
      n2722 <= n2721;
  /*# generated.vhdl:3644:17 */
  assign n2723 = n2660[47:40]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2724 = n2494 ? mmmi : n2723;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2725 <= 8'b00000000;
    else
      n2725 <= n2724;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2726 <= 8'b00000000;
    else
      n2726 <= 8'b00000000;
  /*# generated.vhdl:3644:17 */
  assign n2727 = n2660[31:24]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2728 = n2553 ? mmmi : n2727;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2729 <= 8'b00000000;
    else
      n2729 <= n2728;
  /*# generated.vhdl:3644:17 */
  assign n2730 = n2660[23:16]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2731 = n2582 ? mmmi : n2730;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2732 <= 8'b00000000;
    else
      n2732 <= n2731;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2733 <= 8'b00000000;
    else
      n2733 <= 8'b00000000;
  /*# generated.vhdl:3644:17 */
  assign n2734 = n2660[7:0]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2735 = n2641 ? mmmi : n2734;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2736 <= 8'b00000000;
    else
      n2736 <= n2735;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2737 <= 1'b0;
    else
      n2737 <= n2646;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2738 <= 1'b0;
    else
      n2738 <= n2619;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2739 <= 1'b0;
    else
      n2739 <= n2587;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2740 <= 1'b0;
    else
      n2740 <= n2558;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2741 <= 1'b0;
    else
      n2741 <= n2531;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2742 <= 1'b0;
    else
      n2742 <= n2499;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2743 <= 1'b0;
    else
      n2743 <= n2470;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2744 <= 1'b0;
    else
      n2744 <= n2441;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2745 <= 1'b0;
    else
      n2745 <= n2412;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2746 <= 1'b0;
    else
      n2746 <= n2385;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2747 <= 1'b0;
    else
      n2747 <= n2353;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2748 <= 1'b0;
    else
      n2748 <= n2324;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2749 <= 1'b0;
    else
      n2749 <= n2295;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2750 <= 1'b0;
    else
      n2750 <= n2268;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2751 <= 1'b0;
    else
      n2751 <= n2236;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2752 <= 1'b0;
    else
      n2752 <= n2207;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2753 <= 1'b0;
    else
      n2753 <= n2178;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2754 <= 1'b0;
    else
      n2754 <= n2149;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2755 <= 1'b0;
    else
      n2755 <= n2120;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2756 <= 1'b0;
    else
      n2756 <= n2091;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2757 <= 1'b0;
    else
      n2757 <= n2062;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2758 <= 1'b0;
    else
      n2758 <= n2033;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2759 <= 1'b0;
    else
      n2759 <= n2004;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2760 <= 1'b0;
    else
      n2760 <= n1975;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2761 <= 1'b0;
    else
      n2761 <= n1948;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2762 <= 1'b0;
    else
      n2762 <= n1916;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2763 <= 1'b0;
    else
      n2763 <= n1889;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2764 <= 1'b0;
    else
      n2764 <= n1859;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2765 <= 1'b0;
    else
      n2765 <= n1829;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2766 <= 1'b0;
    else
      n2766 <= n1799;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2767 <= 1'b0;
    else
      n2767 <= n1769;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2768 <= 1'b0;
    else
      n2768 <= n1739;
  /*# generated.vhdl:3610:9 */
  assign n2769 = ~rst;
  /*# generated.vhdl:3624:9 */
  assign n2770 = n2769 ? n2872 : n2771;
  /*# generated.vhdl:3624:9 */
  always @(posedge clk)
    n2771 <= n2770;
  /*# generated.vhdl:3613:9 */
  assign n2772 = ~rst;
  /*# generated.vhdl:3624:9 */
  assign n2773 = n2772 ? n2873 : n2774;
  /*# generated.vhdl:3624:9 */
  always @(posedge clk)
    n2774 <= n2773;
  /*# generated.vhdl:3661:17 */
  assign n2775 = mm[255:248]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2776 = n1726 ? n1727 : n2775;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2777 <= 8'b00000000;
    else
      n2777 <= n2776;
  /*# generated.vhdl:3661:17 */
  assign n2778 = mm[247:240]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2779 = n1756 ? n1757 : n2778;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2780 <= 8'b00000000;
    else
      n2780 <= n2779;
  /*# generated.vhdl:3661:17 */
  assign n2781 = mm[239:232]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2782 = n1786 ? n1787 : n2781;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2783 <= 8'b00000000;
    else
      n2783 <= n2782;
  /*# generated.vhdl:3661:17 */
  assign n2784 = mm[231:224]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2785 = n1816 ? n1817 : n2784;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2786 <= 8'b00000000;
    else
      n2786 <= n2785;
  /*# generated.vhdl:3661:17 */
  assign n2787 = mm[223:216]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2788 = n1846 ? n1847 : n2787;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2789 <= 8'b00000000;
    else
      n2789 <= n2788;
  /*# generated.vhdl:3661:17 */
  assign n2790 = mm[215:208]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2791 = n1876 ? n1877 : n2790;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2792 <= 8'b00000000;
    else
      n2792 <= n2791;
  /*# generated.vhdl:3644:17 */
  assign n2793 = mm[207:200]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2794 = n1911 ? mmmi : n2793;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2795 <= 8'b00000000;
    else
      n2795 <= n2794;
  /*# generated.vhdl:3661:17 */
  assign n2796 = mm[199:192]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2797 = n1935 ? n1936 : n2796;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2798 <= 8'b00000000;
    else
      n2798 <= n2797;
  /*# generated.vhdl:3644:17 */
  assign n2799 = mm[191:184]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2800 = n1970 ? mmmi : n2799;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2801 <= 8'b00000000;
    else
      n2801 <= n2800;
  /*# generated.vhdl:3644:17 */
  assign n2802 = mm[183:176]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2803 = n1999 ? mmmi : n2802;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2804 <= 8'b00000000;
    else
      n2804 <= n2803;
  /*# generated.vhdl:3644:17 */
  assign n2805 = mm[175:168]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2806 = n2028 ? mmmi : n2805;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2807 <= 8'b00000000;
    else
      n2807 <= n2806;
  /*# generated.vhdl:3644:17 */
  assign n2808 = mm[167:160]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2809 = n2057 ? mmmi : n2808;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2810 <= 8'b00000000;
    else
      n2810 <= n2809;
  /*# generated.vhdl:3644:17 */
  assign n2811 = mm[159:152]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2812 = n2086 ? mmmi : n2811;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2813 <= 8'b00000000;
    else
      n2813 <= n2812;
  /*# generated.vhdl:3644:17 */
  assign n2814 = mm[151:144]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2815 = n2115 ? mmmi : n2814;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2816 <= 8'b00000000;
    else
      n2816 <= n2815;
  /*# generated.vhdl:3644:17 */
  assign n2817 = mm[143:136]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2818 = n2144 ? mmmi : n2817;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2819 <= 8'b00000000;
    else
      n2819 <= n2818;
  /*# generated.vhdl:3644:17 */
  assign n2820 = mm[135:128]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2821 = n2173 ? mmmi : n2820;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2822 <= 8'b00000000;
    else
      n2822 <= n2821;
  /*# generated.vhdl:3644:17 */
  assign n2823 = mm[127:120]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2824 = n2202 ? mmmi : n2823;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2825 <= 8'b00000000;
    else
      n2825 <= n2824;
  /*# generated.vhdl:3644:17 */
  assign n2826 = mm[119:112]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2827 = n2231 ? mmmi : n2826;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2828 <= 8'b00000000;
    else
      n2828 <= n2827;
  /*# generated.vhdl:3661:17 */
  assign n2829 = mm[111:104]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2830 = n2255 ? n2256 : n2829;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2831 <= 8'b00000000;
    else
      n2831 <= n2830;
  /*# generated.vhdl:3644:17 */
  assign n2832 = mm[103:96]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2833 = n2290 ? mmmi : n2832;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2834 <= 8'b00000000;
    else
      n2834 <= n2833;
  /*# generated.vhdl:3644:17 */
  assign n2835 = mm[95:88]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2836 = n2319 ? mmmi : n2835;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2837 <= 8'b00000000;
    else
      n2837 <= n2836;
  /*# generated.vhdl:3644:17 */
  assign n2838 = mm[87:80]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2839 = n2348 ? mmmi : n2838;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2840 <= 8'b00000000;
    else
      n2840 <= n2839;
  /*# generated.vhdl:3661:17 */
  assign n2841 = mm[79:72]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2842 = n2372 ? n2373 : n2841;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2843 <= 8'b00000000;
    else
      n2843 <= n2842;
  /*# generated.vhdl:3644:17 */
  assign n2844 = mm[71:64]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2845 = n2407 ? mmmi : n2844;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2846 <= 8'b00000000;
    else
      n2846 <= n2845;
  /*# generated.vhdl:3644:17 */
  assign n2847 = mm[63:56]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2848 = n2436 ? mmmi : n2847;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2849 <= 8'b00000000;
    else
      n2849 <= n2848;
  /*# generated.vhdl:3644:17 */
  assign n2850 = mm[55:48]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2851 = n2465 ? mmmi : n2850;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2852 <= 8'b00000000;
    else
      n2852 <= n2851;
  /*# generated.vhdl:3644:17 */
  assign n2853 = mm[47:40]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2854 = n2494 ? mmmi : n2853;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2855 <= 8'b00000000;
    else
      n2855 <= n2854;
  /*# generated.vhdl:3661:17 */
  assign n2856 = mm[39:32]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2857 = n2518 ? n2519 : n2856;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2858 <= 8'b00000000;
    else
      n2858 <= n2857;
  /*# generated.vhdl:3644:17 */
  assign n2859 = mm[31:24]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2860 = n2553 ? mmmi : n2859;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2861 <= 8'b00000000;
    else
      n2861 <= n2860;
  /*# generated.vhdl:3644:17 */
  assign n2862 = mm[23:16]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2863 = n2582 ? mmmi : n2862;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2864 <= 8'b00000000;
    else
      n2864 <= n2863;
  /*# generated.vhdl:3661:17 */
  assign n2865 = mm[15:8]; // extract
  /*# generated.vhdl:3661:17 */
  assign n2866 = n2606 ? n2607 : n2865;
  /*# generated.vhdl:3661:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2867 <= 8'b00000000;
    else
      n2867 <= n2866;
  /*# generated.vhdl:3644:17 */
  assign n2868 = mm[7:0]; // extract
  /*# generated.vhdl:3644:17 */
  assign n2869 = n2641 ? mmmi : n2868;
  /*# generated.vhdl:3644:17 */
  always @(posedge clk or posedge rst)
    if (rst)
      n2870 <= 8'b00000000;
    else
      n2870 <= n2869;
  /*# generated.vhdl:3628:28 */
  assign n2871 = mm[n1696 * 8 +: 8]; //(Bmux)
  /*# generated.vhdl:3631:25 */
  assign n2872 = mm[n1704 * 8 +: 8]; //(Bmux)
  /*# generated.vhdl:3632:25 */
  assign n2873 = mm[n1709 * 8 +: 8]; //(Bmux)
endmodule

module registerbank_Brtl
  (input  clk,
   input  rst,
   input  [1:0] \phase[o] ,
   input  [1:0] \phase[advp] ,
   input  \phase[adv] ,
   input  rotate,
   input  [1:0] rw,
   input  [7:0] addr,
   input  [7:0] din,
   output [7:0] dout,
   input  [7:0] addr_a,
   output [7:0] dout_a,
   input  [7:0] addr_b,
   output [7:0] dout_b,
   input  mmmu,
   input  [2:0] mmsc,
   input  [7:0] mmsa,
   input  [7:0] mmsi,
   output [7:0] mmso,
   output mmsu,
   input  [2:0] exc,
   input  [7:0] exa,
   input  [7:0] exi,
   output [7:0] exo,
   output [1:0] mmmc,
   output [4:0] mmma,
   output [7:0] mmmi,
   input  [7:0] mmmo,
   output [4:0] mmapa,
   input  [7:0] mmapo,
   output [4:0] mmbpa,
   input  [7:0] mmbpo,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   input  [7:0] ms0o0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   input  [7:0] ms0o1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   input  [7:0] ms1o0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   input  [7:0] ms1o1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   input  [7:0] ss0o0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   input  [7:0] ss0o1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   input  [7:0] ss1o0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1,
   input  [7:0] ss1o1);
  wire [4:0] n1258;
  wire [2:0] ss;
  wire [2:0] ssn;
  wire phasef;
  wire phasestillf;
  wire m0w;
  wire [7:0] m0a;
  wire [7:0] m0i;
  wire [7:0] m0o;
  wire m1w;
  wire [7:0] m1a;
  wire [7:0] m1i;
  wire [7:0] m1o;
  wire s0w;
  wire [7:0] s0a;
  wire [7:0] s0i;
  wire [7:0] s0o;
  wire s1w;
  wire [7:0] s1a;
  wire [7:0] s1i;
  wire [7:0] s1o;
  wire maw;
  wire [7:0] maa;
  wire [7:0] mai;
  wire [7:0] mao;
  wire mbw;
  wire [7:0] mba;
  wire [7:0] mbi;
  wire [7:0] mbo;
  wire saw;
  wire [7:0] saa;
  wire [7:0] sai;
  wire [7:0] sao;
  wire sbw;
  wire [7:0] sba;
  wire [7:0] sbi;
  wire [2:0] sc;
  wire [2:0] scff;
  wire [7:0] sa;
  wire [7:0] saff;
  wire [7:0] si;
  wire [7:0] siff;
  wire [7:0] so;
  wire [7:0] soff;
  wire [2:0] isc;
  wire [7:0] isa;
  wire [7:0] isi;
  wire [7:0] iso;
  wire rotint;
  wire amms;
  wire bmms;
  wire amma;
  wire bmma;
  wire ammi;
  wire bmmi;
  wire mmasliceff;
  wire n1296;
  wire [1:0] n1297;
  wire n1299;
  wire n1300;
  wire n1301;
  wire [2:0] n1323;
  wire n1324;
  wire n1349;
  wire [1:0] n1351;
  wire n1352;
  wire n1353;
  wire [2:0] n1354;
  wire n1357;
  wire n1359;
  wire [1:0] n1361;
  wire n1363;
  wire n1364;
  wire [2:0] n1365;
  wire n1368;
  wire [1:0] n1370;
  wire n1372;
  wire [2:0] n1373;
  wire [1:0] n1375;
  wire n1377;
  wire [2:0] n1378;
  wire n1381;
  wire n1383;
  wire n1385;
  wire n1387;
  wire [7:0] n1388;
  reg [2:0] n1394;
  wire n1398;
  wire n1400;
  wire n1402;
  wire n1404;
  wire n1406;
  wire n1408;
  wire n1410;
  wire [1:0] n1411;
  wire n1413;
  wire [7:0] n1415;
  wire n1417;
  wire [7:0] n1418;
  reg [7:0] n1420;
  reg n1424;
  reg [2:0] n1427;
  reg [7:0] n1429;
  reg [7:0] n1431;
  reg [7:0] n1433;
  reg [2:0] n1435;
  reg [7:0] n1438;
  reg [7:0] n1441;
  wire \mergem0.s0w ;
  wire [6:0] \mergem0.s0a ;
  wire [7:0] \mergem0.s0i ;
  wire \mergem0.s1w ;
  wire [6:0] \mergem0.s1a ;
  wire [7:0] \mergem0.s1i ;
  wire \mergem1.s0w ;
  wire [6:0] \mergem1.s0a ;
  wire [7:0] \mergem1.s0i ;
  wire \mergem1.s1w ;
  wire [6:0] \mergem1.s1a ;
  wire [7:0] \mergem1.s1i ;
  wire \merges0.s0w ;
  wire [6:0] \merges0.s0a ;
  wire [7:0] \merges0.s0i ;
  wire \merges0.s1w ;
  wire [6:0] \merges0.s1a ;
  wire [7:0] \merges0.s1i ;
  wire \merges1.s0w ;
  wire [6:0] \merges1.s0a ;
  wire [7:0] \merges1.s0i ;
  wire \merges1.s1w ;
  wire [6:0] \merges1.s1a ;
  wire [7:0] \merges1.s1i ;
  wire [7:0] \muxifb.tbo ;
  wire [1:0] n1491;
  wire [2:0] n1492;
  wire n1493;
  wire [2:0] n1494;
  wire n1495;
  wire [4:0] n1496;
  wire n1497;
  wire [7:0] n1498;
  wire [7:0] n1500;
  wire [4:0] n1501;
  wire n1502;
  wire [7:0] n1503;
  wire [7:0] n1505;
  wire n1507;
  wire [2:0] n1508;
  wire n1509;
  wire n1510;
  wire [4:0] n1511;
  wire n1514;
  wire n1515;
  wire [7:0] n1517;
  wire [1:0] n1519;
  wire [4:0] n1521;
  wire [7:0] n1523;
  wire n1525;
  wire [7:0] n1527;
  wire [7:0] n1529;
  wire n1531;
  wire n1532;
  wire [1:0] n1534;
  wire n1536;
  wire n1537;
  wire [1:0] n1540;
  wire n1542;
  wire n1543;
  wire n1546;
  wire [7:0] n1548;
  wire [7:0] n1550;
  wire n1552;
  wire [7:0] n1554;
  wire [7:0] n1556;
  wire [7:0] n1557;
  wire n1559;
  wire [2:0] n1560;
  wire n1561;
  wire n1562;
  wire [1:0] n1563;
  wire [4:0] n1564;
  wire [1:0] n1566;
  wire n1568;
  wire n1569;
  wire [7:0] n1571;
  wire [1:0] n1573;
  wire [4:0] n1575;
  wire [7:0] n1577;
  wire n1579;
  wire [7:0] n1581;
  wire [7:0] n1583;
  wire [1:0] n1585;
  wire n1587;
  wire n1588;
  wire [7:0] n1590;
  wire [1:0] n1592;
  wire [4:0] n1594;
  wire [7:0] n1596;
  wire n1598;
  wire [7:0] n1600;
  wire [7:0] n1602;
  wire n1604;
  wire [7:0] n1606;
  wire [7:0] n1608;
  wire [2:0] n1609;
  reg [7:0] n1611;
  reg [7:0] n1614;
  reg [7:0] n1617;
  reg [7:0] n1620;
  reg [1:0] n1623;
  reg [4:0] n1626;
  reg [7:0] n1629;
  reg [4:0] n1632;
  reg [4:0] n1635;
  reg n1638;
  reg [7:0] n1640;
  reg [7:0] n1643;
  reg [7:0] n1646;
  reg n1649;
  reg [7:0] n1652;
  reg [7:0] n1655;
  reg [7:0] n1658;
  reg n1661;
  reg n1664;
  reg [2:0] n1675;
  reg [2:0] n1676;
  reg [7:0] n1677;
  reg [7:0] n1678;
  reg [7:0] n1679;
  reg n1680;
  reg n1681;
  reg n1682;
  reg n1683;
  reg n1684;
  assign dout = n1611; //(module output)
  assign dout_a = n1614; //(module output)
  assign dout_b = n1617; //(module output)
  assign mmso = n1420; //(module output)
  assign mmsu = n1424; //(module output)
  assign exo = n1620; //(module output)
  assign mmmc = n1623; //(module output)
  assign mmma = n1626; //(module output)
  assign mmmi = n1629; //(module output)
  assign mmapa = n1632; //(module output)
  assign mmbpa = n1635; //(module output)
  assign ms0w0 = \mergem0.s0w ; //(module output)
  assign ms0a0 = \mergem0.s0a ; //(module output)
  assign ms0i0 = \mergem0.s0i ; //(module output)
  assign ms0w1 = \mergem1.s0w ; //(module output)
  assign ms0a1 = \mergem1.s0a ; //(module output)
  assign ms0i1 = \mergem1.s0i ; //(module output)
  assign ms1w0 = \mergem0.s1w ; //(module output)
  assign ms1a0 = \mergem0.s1a ; //(module output)
  assign ms1i0 = \mergem0.s1i ; //(module output)
  assign ms1w1 = \mergem1.s1w ; //(module output)
  assign ms1a1 = \mergem1.s1a ; //(module output)
  assign ms1i1 = \mergem1.s1i ; //(module output)
  assign ss0w0 = \merges0.s0w ; //(module output)
  assign ss0a0 = \merges0.s0a ; //(module output)
  assign ss0i0 = \merges0.s0i ; //(module output)
  assign ss0w1 = \merges1.s0w ; //(module output)
  assign ss0a1 = \merges1.s0a ; //(module output)
  assign ss0i1 = \merges1.s0i ; //(module output)
  assign ss1w0 = \merges0.s1w ; //(module output)
  assign ss1a0 = \merges0.s1a ; //(module output)
  assign ss1i0 = \merges0.s1i ; //(module output)
  assign ss1w1 = \merges1.s1w ; //(module output)
  assign ss1a1 = \merges1.s1a ; //(module output)
  assign ss1i1 = \merges1.s1i ; //(module output)
  /*# generated.vhdl:3056:8 */
  assign n1258 = {\phase[adv] , \phase[advp] , \phase[o] };
  /*# generated.vhdl:3152:16 */
  assign ss = n1675; // (signal)
  /*# generated.vhdl:3152:20 */
  assign ssn = n1394; // (signal)
  /*# generated.vhdl:3153:16 */
  assign phasef = n1301; // (signal)
  /*# generated.vhdl:3177:16 */
  assign maw = n1638; // (signal)
  /*# generated.vhdl:3178:16 */
  assign maa = n1640; // (signal)
  /*# generated.vhdl:3179:16 */
  assign mai = n1643; // (signal)
  /*# generated.vhdl:3182:16 */
  assign mbw = 1'b0; // (signal)
  /*# generated.vhdl:3183:16 */
  assign mba = n1646; // (signal)
  /*# generated.vhdl:3184:16 */
  assign mbi = 8'b00000000; // (signal)
  /*# generated.vhdl:3187:16 */
  assign saw = n1649; // (signal)
  /*# generated.vhdl:3188:16 */
  assign saa = n1652; // (signal)
  /*# generated.vhdl:3189:16 */
  assign sai = n1655; // (signal)
  /*# generated.vhdl:3192:16 */
  assign sbw = 1'bX; // (signal)
  /*# generated.vhdl:3193:16 */
  assign sba = 8'bX; // (signal)
  /*# generated.vhdl:3194:16 */
  assign sbi = 8'bX; // (signal)
  /*# generated.vhdl:3198:16 */
  assign sc = n1427; // (signal)
  /*# generated.vhdl:3198:20 */
  assign scff = n1676; // (signal)
  /*# generated.vhdl:3199:16 */
  assign sa = n1429; // (signal)
  /*# generated.vhdl:3199:20 */
  assign saff = n1677; // (signal)
  /*# generated.vhdl:3200:16 */
  assign si = n1431; // (signal)
  /*# generated.vhdl:3200:20 */
  assign siff = n1678; // (signal)
  /*# generated.vhdl:3201:16 */
  assign so = n1433; // (signal)
  /*# generated.vhdl:3201:20 */
  assign soff = n1679; // (signal)
  /*# generated.vhdl:3203:16 */
  assign isc = n1435; // (signal)
  /*# generated.vhdl:3204:16 */
  assign isa = n1438; // (signal)
  /*# generated.vhdl:3205:16 */
  assign isi = n1441; // (signal)
  /*# generated.vhdl:3206:16 */
  assign iso = n1658; // (signal)
  /*# generated.vhdl:3210:16 */
  assign amms = n1680; // (signal)
  /*# generated.vhdl:3210:22 */
  assign bmms = n1681; // (signal)
  /*# generated.vhdl:3211:16 */
  assign amma = n1661; // (signal)
  /*# generated.vhdl:3211:22 */
  assign bmma = n1664; // (signal)
  /*# generated.vhdl:3212:16 */
  assign ammi = n1682; // (signal)
  /*# generated.vhdl:3212:22 */
  assign bmmi = n1683; // (signal)
  /*# generated.vhdl:3213:16 */
  assign mmasliceff = n1684; // (signal)
  /*# generated.vhdl:3216:9 */
  n_delay_Bbhv_3 fdelay (
    .clk(clk),
    .rst(rst),
    .i(phasef),
    .o(phasestillf));
  /*# generated.vhdl:3225:37 */
  assign n1296 = n1258[4]; // extract
  /*# generated.vhdl:3225:57 */
  assign n1297 = n1258[3:2]; // extract
  /*# generated.vhdl:3225:62 */
  assign n1299 = n1297 == 2'b01;
  /*# generated.vhdl:3225:47 */
  assign n1300 = n1299 & n1296;
  /*# generated.vhdl:3225:26 */
  assign n1301 = n1300 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3241:63 */
  assign n1323 = addr[7:5]; // extract
  /*# generated.vhdl:3241:55 */
  assign n1324 = &(n1323);
  /*# generated.vhdl:3270:17 */
  assign n1349 = ss == 3'b000;
  /*# generated.vhdl:3271:68 */
  assign n1351 = mmsc[1:0]; // extract
  /*# generated.vhdl:3271:60 */
  assign n1352 = ^(n1351);
  /*# generated.vhdl:3271:55 */
  assign n1353 = n1352 & mmmu;
  /*# generated.vhdl:3271:39 */
  assign n1354 = n1353 ? 3'b010 : 3'b001;
  /*# generated.vhdl:3271:17 */
  assign n1357 = ss == 3'b001;
  /*# generated.vhdl:3272:17 */
  assign n1359 = ss == 3'b010;
  /*# generated.vhdl:3273:50 */
  assign n1361 = n1258[1:0]; // extract
  /*# generated.vhdl:3273:52 */
  assign n1363 = n1361 == 2'b00;
  /*# generated.vhdl:3273:56 */
  assign n1364 = n1363 | phasestillf;
  /*# generated.vhdl:3273:39 */
  assign n1365 = n1364 ? 3'b100 : 3'b011;
  /*# generated.vhdl:3273:17 */
  assign n1368 = ss == 3'b011;
  /*# generated.vhdl:3274:48 */
  assign n1370 = scff[1:0]; // extract
  /*# generated.vhdl:3274:61 */
  assign n1372 = n1370 == 2'b10;
  /*# generated.vhdl:3274:39 */
  assign n1373 = n1372 ? 3'b110 : n1378;
  /*# generated.vhdl:3275:48 */
  assign n1375 = scff[1:0]; // extract
  /*# generated.vhdl:3275:61 */
  assign n1377 = n1375 == 2'b01;
  /*# generated.vhdl:3275:31 */
  assign n1378 = n1377 ? 3'b101 : 3'b000;
  /*# generated.vhdl:3274:17 */
  assign n1381 = ss == 3'b100;
  /*# generated.vhdl:3277:17 */
  assign n1383 = ss == 3'b110;
  /*# generated.vhdl:3278:17 */
  assign n1385 = ss == 3'b101;
  /*# generated.vhdl:3279:17 */
  assign n1387 = ss == 3'b111;
  /*# generated.vhdl:3269:13 */
  assign n1388 = {n1387, n1385, n1383, n1381, n1368, n1359, n1357, n1349};
  /*# generated.vhdl:3269:13 */
  always @*
    case (n1388)
      8'b10000000: n1394 = 3'b000;
      8'b01000000: n1394 = 3'b111;
      8'b00100000: n1394 = 3'b111;
      8'b00010000: n1394 = n1373;
      8'b00001000: n1394 = n1365;
      8'b00000100: n1394 = 3'b011;
      8'b00000010: n1394 = n1354;
      8'b00000001: n1394 = 3'b001;
      default: n1394 = ss;
    endcase
  /*# generated.vhdl:3299:17 */
  assign n1398 = ss == 3'b000;
  /*# generated.vhdl:3305:17 */
  assign n1400 = ss == 3'b001;
  /*# generated.vhdl:3309:17 */
  assign n1402 = ss == 3'b010;
  /*# generated.vhdl:3310:17 */
  assign n1404 = ss == 3'b011;
  /*# generated.vhdl:3311:17 */
  assign n1406 = ss == 3'b100;
  /*# generated.vhdl:3315:17 */
  assign n1408 = ss == 3'b101;
  /*# generated.vhdl:3319:17 */
  assign n1410 = ss == 3'b110;
  /*# generated.vhdl:3323:43 */
  assign n1411 = scff[1:0]; // extract
  /*# generated.vhdl:3323:56 */
  assign n1413 = n1411 == 2'b10;
  /*# generated.vhdl:3323:21 */
  assign n1415 = n1413 ? soff : 8'b00000000;
  /*# generated.vhdl:3321:17 */
  assign n1417 = ss == 3'b111;
  /*# generated.vhdl:3298:13 */
  assign n1418 = {n1417, n1410, n1408, n1406, n1404, n1402, n1400, n1398};
  /*# generated.vhdl:3298:13 */
  always @*
    case (n1418)
      8'b10000000: n1420 = n1415;
      8'b01000000: n1420 = 8'b00000000;
      8'b00100000: n1420 = 8'b00000000;
      8'b00010000: n1420 = 8'b00000000;
      8'b00001000: n1420 = 8'b00000000;
      8'b00000100: n1420 = 8'b00000000;
      8'b00000010: n1420 = 8'b00000000;
      8'b00000001: n1420 = 8'b00000000;
      default: n1420 = 8'b00000000;
    endcase
  /*# generated.vhdl:3298:13 */
  always @*
    case (n1418)
      8'b10000000: n1424 = 1'b1;
      8'b01000000: n1424 = 1'b0;
      8'b00100000: n1424 = 1'b0;
      8'b00010000: n1424 = 1'b0;
      8'b00001000: n1424 = 1'b0;
      8'b00000100: n1424 = 1'b0;
      8'b00000010: n1424 = 1'b0;
      8'b00000001: n1424 = 1'b0;
      default: n1424 = 1'b0;
    endcase
  /*# generated.vhdl:3298:13 */
  always @*
    case (n1418)
      8'b10000000: n1427 = scff;
      8'b01000000: n1427 = scff;
      8'b00100000: n1427 = scff;
      8'b00010000: n1427 = scff;
      8'b00001000: n1427 = scff;
      8'b00000100: n1427 = scff;
      8'b00000010: n1427 = mmsc;
      8'b00000001: n1427 = 3'b000;
      default: n1427 = scff;
    endcase
  /*# generated.vhdl:3298:13 */
  always @*
    case (n1418)
      8'b10000000: n1429 = saff;
      8'b01000000: n1429 = saff;
      8'b00100000: n1429 = saff;
      8'b00010000: n1429 = saff;
      8'b00001000: n1429 = saff;
      8'b00000100: n1429 = saff;
      8'b00000010: n1429 = mmsa;
      8'b00000001: n1429 = 8'b00000000;
      default: n1429 = saff;
    endcase
  /*# generated.vhdl:3298:13 */
  always @*
    case (n1418)
      8'b10000000: n1431 = siff;
      8'b01000000: n1431 = siff;
      8'b00100000: n1431 = siff;
      8'b00010000: n1431 = siff;
      8'b00001000: n1431 = siff;
      8'b00000100: n1431 = siff;
      8'b00000010: n1431 = mmsi;
      8'b00000001: n1431 = 8'b00000000;
      default: n1431 = siff;
    endcase
  /*# generated.vhdl:3298:13 */
  always @*
    case (n1418)
      8'b10000000: n1433 = soff;
      8'b01000000: n1433 = iso;
      8'b00100000: n1433 = soff;
      8'b00010000: n1433 = soff;
      8'b00001000: n1433 = soff;
      8'b00000100: n1433 = soff;
      8'b00000010: n1433 = soff;
      8'b00000001: n1433 = 8'b00000000;
      default: n1433 = soff;
    endcase
  /*# generated.vhdl:3298:13 */
  always @*
    case (n1418)
      8'b10000000: n1435 = 3'b000;
      8'b01000000: n1435 = 3'b000;
      8'b00100000: n1435 = sc;
      8'b00010000: n1435 = sc;
      8'b00001000: n1435 = 3'b000;
      8'b00000100: n1435 = 3'b000;
      8'b00000010: n1435 = 3'b000;
      8'b00000001: n1435 = 3'b000;
      default: n1435 = 3'b000;
    endcase
  /*# generated.vhdl:3298:13 */
  always @*
    case (n1418)
      8'b10000000: n1438 = 8'b00000000;
      8'b01000000: n1438 = 8'b00000000;
      8'b00100000: n1438 = sa;
      8'b00010000: n1438 = sa;
      8'b00001000: n1438 = 8'b00000000;
      8'b00000100: n1438 = 8'b00000000;
      8'b00000010: n1438 = 8'b00000000;
      8'b00000001: n1438 = 8'b00000000;
      default: n1438 = 8'b00000000;
    endcase
  /*# generated.vhdl:3298:13 */
  always @*
    case (n1418)
      8'b10000000: n1441 = 8'b00000000;
      8'b01000000: n1441 = 8'b00000000;
      8'b00100000: n1441 = si;
      8'b00010000: n1441 = si;
      8'b00001000: n1441 = 8'b00000000;
      8'b00000100: n1441 = 8'b00000000;
      8'b00000010: n1441 = 8'b00000000;
      8'b00000001: n1441 = 8'b00000000;
      default: n1441 = 8'b00000000;
    endcase
  /*# generated.vhdl:3328:9 */
  srammergeif_Brtl mergem0 (
    .clk(clk),
    .rst(rst),
    .t_w(m0w),
    .t_a(m0a),
    .t_i(m0i),
    .s0o(ms0o0),
    .s1o(ms1o0),
    .t_o(m0o),
    .s0w(\mergem0.s0w ),
    .s0a(\mergem0.s0a ),
    .s0i(\mergem0.s0i ),
    .s1w(\mergem0.s1w ),
    .s1a(\mergem0.s1a ),
    .s1i(\mergem0.s1i ));
  /*# generated.vhdl:3345:9 */
  srammergeif_Brtl mergem1 (
    .clk(clk),
    .rst(rst),
    .t_w(m1w),
    .t_a(m1a),
    .t_i(m1i),
    .s0o(ms0o1),
    .s1o(ms1o1),
    .t_o(m1o),
    .s0w(\mergem1.s0w ),
    .s0a(\mergem1.s0a ),
    .s0i(\mergem1.s0i ),
    .s1w(\mergem1.s1w ),
    .s1a(\mergem1.s1a ),
    .s1i(\mergem1.s1i ));
  /*# generated.vhdl:3362:9 */
  srammergeif_Brtl merges0 (
    .clk(clk),
    .rst(rst),
    .t_w(s0w),
    .t_a(s0a),
    .t_i(s0i),
    .s0o(ss0o0),
    .s1o(ss1o0),
    .t_o(s0o),
    .s0w(\merges0.s0w ),
    .s0a(\merges0.s0a ),
    .s0i(\merges0.s0i ),
    .s1w(\merges0.s1w ),
    .s1a(\merges0.s1a ),
    .s1i(\merges0.s1i ));
  /*# generated.vhdl:3379:9 */
  srammergeif_Brtl merges1 (
    .clk(clk),
    .rst(rst),
    .t_w(s1w),
    .t_a(s1a),
    .t_i(s1i),
    .s0o(ss0o1),
    .s1o(ss1o1),
    .t_o(s1o),
    .s0w(\merges1.s0w ),
    .s0a(\merges1.s0a ),
    .s0i(\merges1.s0i ),
    .s1w(\merges1.s1w ),
    .s1a(\merges1.s1a ),
    .s1i(\merges1.s1i ));
  /*# generated.vhdl:3397:9 */
  sramcrossoverif_Brtl muxifa (
    .sel(rotint),
    .taw(maw),
    .taa(maa),
    .tai(mai),
    .tbw(saw),
    .tba(saa),
    .tbi(sai),
    .sao(m0o),
    .sbo(s0o),
    .tao(mao),
    .tbo(sao),
    .saw(m0w),
    .saa(m0a),
    .sai(m0i),
    .sbw(s0w),
    .sba(s0a),
    .sbi(s0i));
  /*# generated.vhdl:3420:9 */
  sramcrossoverif_Brtl muxifb (
    .sel(rotint),
    .taw(mbw),
    .taa(mba),
    .tai(mbi),
    .tbw(sbw),
    .tba(sba),
    .tbi(sbi),
    .sao(m1o),
    .sbo(s1o),
    .tao(mbo),
    .tbo(),
    .saw(m1w),
    .saa(m1a),
    .sai(m1i),
    .sbw(s1w),
    .sba(s1a),
    .sbi(s1i));
  /*# generated.vhdl:3444:9 */
  phasedupdateguardif_Brtl muxguard (
    .clk(clk),
    .rst(rst),
    .phase_allow(phasestillf),
    .trq(rotate),
    .o(rotint));
  /*# generated.vhdl:3487:24 */
  assign n1491 = n1258[1:0]; // extract
  /*# generated.vhdl:3489:39 */
  assign n1492 = addr_a[7:5]; // extract
  /*# generated.vhdl:3489:29 */
  assign n1493 = &(n1492);
  /*# generated.vhdl:3490:39 */
  assign n1494 = addr_b[7:5]; // extract
  /*# generated.vhdl:3490:29 */
  assign n1495 = &(n1494);
  /*# generated.vhdl:3496:36 */
  assign n1496 = addr_a[4:0]; // extract
  /*# generated.vhdl:3497:30 */
  assign n1497 = amms | ammi;
  /*# generated.vhdl:3497:21 */
  assign n1498 = n1497 ? mmapo : mao;
  /*# generated.vhdl:3497:21 */
  assign n1500 = n1497 ? 8'b00000000 : addr_a;
  /*# generated.vhdl:3508:36 */
  assign n1501 = addr_b[4:0]; // extract
  /*# generated.vhdl:3509:30 */
  assign n1502 = bmms | bmmi;
  /*# generated.vhdl:3509:21 */
  assign n1503 = n1502 ? mmbpo : mbo;
  /*# generated.vhdl:3509:21 */
  assign n1505 = n1502 ? 8'b00000000 : addr_b;
  /*# generated.vhdl:3488:17 */
  assign n1507 = n1491 == 2'b10;
  /*# generated.vhdl:3518:41 */
  assign n1508 = addr[7:5]; // extract
  /*# generated.vhdl:3518:33 */
  assign n1509 = &(n1508);
  /*# generated.vhdl:3520:34 */
  assign n1510 = n1509 | mmasliceff;
  /*# generated.vhdl:3522:37 */
  assign n1511 = addr[4:0]; // extract
  /*# generated.vhdl:3526:44 */
  assign n1514 = rw == 2'b01;
  /*# generated.vhdl:3526:36 */
  assign n1515 = n1514 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3520:21 */
  assign n1517 = n1510 ? mmmo : mao;
  /*# generated.vhdl:3520:21 */
  assign n1519 = n1510 ? rw : 2'b00;
  /*# generated.vhdl:3520:21 */
  assign n1521 = n1510 ? n1511 : 5'b00000;
  /*# generated.vhdl:3520:21 */
  assign n1523 = n1510 ? din : 8'b00000000;
  /*# generated.vhdl:3520:21 */
  assign n1525 = n1510 ? 1'b0 : n1515;
  /*# generated.vhdl:3520:21 */
  assign n1527 = n1510 ? 8'b00000000 : addr;
  /*# generated.vhdl:3520:21 */
  assign n1529 = n1510 ? 8'b00000000 : din;
  /*# generated.vhdl:3517:17 */
  assign n1531 = n1491 == 2'b11;
  /*# generated.vhdl:3532:27 */
  assign n1532 = isc[2]; // extract
  /*# generated.vhdl:3533:44 */
  assign n1534 = isc[1:0]; // extract
  /*# generated.vhdl:3533:57 */
  assign n1536 = n1534 == 2'b01;
  /*# generated.vhdl:3533:36 */
  assign n1537 = n1536 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3538:44 */
  assign n1540 = isc[1:0]; // extract
  /*# generated.vhdl:3538:57 */
  assign n1542 = n1540 == 2'b01;
  /*# generated.vhdl:3538:36 */
  assign n1543 = n1542 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3532:21 */
  assign n1546 = n1532 ? n1537 : 1'b0;
  /*# generated.vhdl:3532:21 */
  assign n1548 = n1532 ? isa : 8'b00000000;
  /*# generated.vhdl:3532:21 */
  assign n1550 = n1532 ? isi : 8'b00000000;
  /*# generated.vhdl:3532:21 */
  assign n1552 = n1532 ? 1'b0 : n1543;
  /*# generated.vhdl:3532:21 */
  assign n1554 = n1532 ? 8'b00000000 : isa;
  /*# generated.vhdl:3532:21 */
  assign n1556 = n1532 ? 8'b00000000 : isi;
  /*# generated.vhdl:3532:21 */
  assign n1557 = n1532 ? mao : sao;
  /*# generated.vhdl:3531:17 */
  assign n1559 = n1491 == 2'b01;
  /*# generated.vhdl:3544:40 */
  assign n1560 = exa[7:5]; // extract
  /*# generated.vhdl:3544:33 */
  assign n1561 = &(n1560);
  /*# generated.vhdl:3545:27 */
  assign n1562 = exc[2]; // extract
  /*# generated.vhdl:3547:40 */
  assign n1563 = exc[1:0]; // extract
  /*# generated.vhdl:3548:40 */
  assign n1564 = exa[4:0]; // extract
  /*# generated.vhdl:3552:48 */
  assign n1566 = exc[1:0]; // extract
  /*# generated.vhdl:3552:61 */
  assign n1568 = n1566 == 2'b01;
  /*# generated.vhdl:3552:40 */
  assign n1569 = n1568 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3546:25 */
  assign n1571 = n1561 ? mmmo : mao;
  /*# generated.vhdl:3546:25 */
  assign n1573 = n1561 ? n1563 : 2'b00;
  /*# generated.vhdl:3546:25 */
  assign n1575 = n1561 ? n1564 : 5'b00000;
  /*# generated.vhdl:3546:25 */
  assign n1577 = n1561 ? exi : 8'b00000000;
  /*# generated.vhdl:3546:25 */
  assign n1579 = n1561 ? 1'b0 : n1569;
  /*# generated.vhdl:3546:25 */
  assign n1581 = n1561 ? 8'b00000000 : exa;
  /*# generated.vhdl:3546:25 */
  assign n1583 = n1561 ? 8'b00000000 : exi;
  /*# generated.vhdl:3558:44 */
  assign n1585 = exc[1:0]; // extract
  /*# generated.vhdl:3558:57 */
  assign n1587 = n1585 == 2'b01;
  /*# generated.vhdl:3558:36 */
  assign n1588 = n1587 ? 1'b1 : 1'b0;
  /*# generated.vhdl:3545:21 */
  assign n1590 = n1562 ? n1571 : sao;
  /*# generated.vhdl:3545:21 */
  assign n1592 = n1562 ? n1573 : 2'b00;
  /*# generated.vhdl:3545:21 */
  assign n1594 = n1562 ? n1575 : 5'b00000;
  /*# generated.vhdl:3545:21 */
  assign n1596 = n1562 ? n1577 : 8'b00000000;
  /*# generated.vhdl:3545:21 */
  assign n1598 = n1562 ? n1579 : 1'b0;
  /*# generated.vhdl:3545:21 */
  assign n1600 = n1562 ? n1581 : 8'b00000000;
  /*# generated.vhdl:3545:21 */
  assign n1602 = n1562 ? n1583 : 8'b00000000;
  /*# generated.vhdl:3545:21 */
  assign n1604 = n1562 ? 1'b0 : n1588;
  /*# generated.vhdl:3545:21 */
  assign n1606 = n1562 ? 8'b00000000 : exa;
  /*# generated.vhdl:3545:21 */
  assign n1608 = n1562 ? 8'b00000000 : exi;
  /*# generated.vhdl:3487:13 */
  assign n1609 = {n1559, n1531, n1507};
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1611 = 8'b00000000;
      3'b010: n1611 = n1517;
      3'b001: n1611 = 8'b00000000;
      default: n1611 = 8'b00000000;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1614 = 8'b00000000;
      3'b010: n1614 = 8'b00000000;
      3'b001: n1614 = n1498;
      default: n1614 = 8'b00000000;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1617 = 8'b00000000;
      3'b010: n1617 = 8'b00000000;
      3'b001: n1617 = n1503;
      default: n1617 = 8'b00000000;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1620 = 8'b00000000;
      3'b010: n1620 = 8'b00000000;
      3'b001: n1620 = 8'b00000000;
      default: n1620 = n1590;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1623 = 2'b00;
      3'b010: n1623 = n1519;
      3'b001: n1623 = 2'b00;
      default: n1623 = n1592;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1626 = 5'b00000;
      3'b010: n1626 = n1521;
      3'b001: n1626 = 5'b00000;
      default: n1626 = n1594;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1629 = 8'b00000000;
      3'b010: n1629 = n1523;
      3'b001: n1629 = 8'b00000000;
      default: n1629 = n1596;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1632 = 5'b00000;
      3'b010: n1632 = 5'b00000;
      3'b001: n1632 = n1496;
      default: n1632 = 5'b00000;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1635 = 5'b00000;
      3'b010: n1635 = 5'b00000;
      3'b001: n1635 = n1501;
      default: n1635 = 5'b00000;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1638 = n1546;
      3'b010: n1638 = n1525;
      3'b001: n1638 = 1'b0;
      default: n1638 = n1598;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1640 = n1548;
      3'b010: n1640 = n1527;
      3'b001: n1640 = n1500;
      default: n1640 = n1600;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1643 = n1550;
      3'b010: n1643 = n1529;
      3'b001: n1643 = 8'b00000000;
      default: n1643 = n1602;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1646 = 8'b00000000;
      3'b010: n1646 = 8'b00000000;
      3'b001: n1646 = n1505;
      default: n1646 = 8'b00000000;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1649 = n1552;
      3'b010: n1649 = 1'b0;
      3'b001: n1649 = 1'b0;
      default: n1649 = n1604;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1652 = n1554;
      3'b010: n1652 = 8'b00000000;
      3'b001: n1652 = 8'b00000000;
      default: n1652 = n1606;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1655 = n1556;
      3'b010: n1655 = 8'b00000000;
      3'b001: n1655 = 8'b00000000;
      default: n1655 = n1608;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1658 = n1557;
      3'b010: n1658 = 8'b00000000;
      3'b001: n1658 = 8'b00000000;
      default: n1658 = 8'b00000000;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1661 = 1'b0;
      3'b010: n1661 = 1'b0;
      3'b001: n1661 = n1493;
      default: n1661 = 1'b0;
    endcase
  /*# generated.vhdl:3487:13 */
  always @*
    case (n1609)
      3'b100: n1664 = 1'b0;
      3'b010: n1664 = 1'b0;
      3'b001: n1664 = n1495;
      default: n1664 = 1'b0;
    endcase
  /*# generated.vhdl:3257:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1675 <= 3'b000;
    else
      n1675 <= ssn;
  /*# generated.vhdl:3257:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1676 <= 3'b000;
    else
      n1676 <= sc;
  /*# generated.vhdl:3257:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1677 <= 8'b00000000;
    else
      n1677 <= sa;
  /*# generated.vhdl:3257:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1678 <= 8'b00000000;
    else
      n1678 <= si;
  /*# generated.vhdl:3257:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1679 <= 8'b00000000;
    else
      n1679 <= so;
  /*# generated.vhdl:3229:13 */
  always @(negedge clk or posedge rst)
    if (rst)
      n1680 <= 1'b0;
    else
      n1680 <= ammi;
  /*# generated.vhdl:3235:13 */
  always @(negedge clk or posedge rst)
    if (rst)
      n1681 <= 1'b0;
    else
      n1681 <= bmmi;
  /*# generated.vhdl:3229:13 */
  always @(negedge clk or posedge rst)
    if (rst)
      n1682 <= 1'b0;
    else
      n1682 <= amma;
  /*# generated.vhdl:3235:13 */
  always @(negedge clk or posedge rst)
    if (rst)
      n1683 <= 1'b0;
    else
      n1683 <= bmma;
  /*# generated.vhdl:3241:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1684 <= 1'b0;
    else
      n1684 <= n1324;
endmodule

module fsmphaseif_Brtl_3_6_5_4
  (input  clk,
   input  rst,
   input  en,
   output [1:0] \p[o] ,
   output [1:0] \p[advp] ,
   output \p[adv] );
  wire [1:0] n1183;
  wire [1:0] n1184;
  wire n1185;
  wire [2:0] cf;
  wire [2:0] ca;
  wire [2:0] ce;
  wire n1189;
  wire n1191;
  wire n1193;
  wire [2:0] n1195;
  wire [4:0] n1198;
  wire [2:0] n1200;
  wire [2:0] n1202;
  wire [2:0] n1204;
  wire n1206;
  wire [2:0] n1208;
  wire [2:0] n1210;
  wire [4:0] n1213;
  wire [2:0] n1214;
  wire [4:0] n1215;
  wire n1216;
  wire [2:0] n1217;
  wire [2:0] n1218;
  wire n1220;
  wire [2:0] n1222;
  wire [2:0] n1224;
  wire [4:0] n1227;
  wire [2:0] n1228;
  wire [4:0] n1229;
  wire [2:0] n1230;
  wire [2:0] n1231;
  wire n1232;
  wire [4:0] n1234;
  wire [2:0] n1236;
  wire [2:0] n1238;
  wire [2:0] n1240;
  reg [4:0] n1254;
  reg [2:0] n1255;
  reg [2:0] n1256;
  reg [2:0] n1257;
  assign \p[o]  = n1183; //(module output)
  assign \p[advp]  = n1184; //(module output)
  assign \p[adv]  = n1185; //(module output)
  /*# generated.vhdl:1841:8 */
  assign n1183 = n1254[1:0]; // extract
  /*# generated.vhdl:1841:8 */
  assign n1184 = n1254[3:2]; // extract
  /*# generated.vhdl:1841:8 */
  assign n1185 = n1254[4]; // extract
  /*# generated.vhdl:1859:12 */
  assign cf = n1255; // (signal)
  /*# generated.vhdl:1859:15 */
  assign ca = n1256; // (signal)
  /*# generated.vhdl:1859:18 */
  assign ce = n1257; // (signal)
  /*# generated.vhdl:1872:23 */
  assign n1189 = cf == 3'b110;
  /*# generated.vhdl:1874:27 */
  assign n1191 = ca == 3'b101;
  /*# generated.vhdl:1876:31 */
  assign n1193 = ce == 3'b011;
  /*# generated.vhdl:1883:38 */
  assign n1195 = ce + 3'b001;
  /*# generated.vhdl:1876:25 */
  assign n1198 = n1193 ? 5'b10111 : 5'b00111;
  /*# generated.vhdl:1874:21 */
  assign n1200 = n1216 ? 3'b000 : cf;
  /*# generated.vhdl:1876:25 */
  assign n1202 = n1193 ? 3'b000 : ca;
  /*# generated.vhdl:1876:25 */
  assign n1204 = n1193 ? 3'b000 : n1195;
  /*# generated.vhdl:1887:31 */
  assign n1206 = ca == 3'b100;
  /*# generated.vhdl:1888:38 */
  assign n1208 = ca + 3'b001;
  /*# generated.vhdl:1891:38 */
  assign n1210 = ca + 3'b001;
  /*# generated.vhdl:1887:25 */
  assign n1213 = n1206 ? 5'b11110 : 5'b01110;
  /*# generated.vhdl:1887:25 */
  assign n1214 = n1206 ? n1208 : n1210;
  /*# generated.vhdl:1874:21 */
  assign n1215 = n1191 ? n1198 : n1213;
  /*# generated.vhdl:1874:21 */
  assign n1216 = n1193 & n1191;
  /*# generated.vhdl:1874:21 */
  assign n1217 = n1191 ? n1202 : n1214;
  /*# generated.vhdl:1872:17 */
  assign n1218 = n1232 ? n1204 : ce;
  /*# generated.vhdl:1896:27 */
  assign n1220 = cf == 3'b101;
  /*# generated.vhdl:1897:34 */
  assign n1222 = cf + 3'b001;
  /*# generated.vhdl:1900:34 */
  assign n1224 = cf + 3'b001;
  /*# generated.vhdl:1896:21 */
  assign n1227 = n1220 ? 5'b11001 : 5'b01001;
  /*# generated.vhdl:1896:21 */
  assign n1228 = n1220 ? n1222 : n1224;
  /*# generated.vhdl:1872:17 */
  assign n1229 = n1189 ? n1215 : n1227;
  /*# generated.vhdl:1872:17 */
  assign n1230 = n1189 ? n1200 : n1228;
  /*# generated.vhdl:1872:17 */
  assign n1231 = n1189 ? n1217 : ca;
  /*# generated.vhdl:1872:17 */
  assign n1232 = n1191 & n1189;
  /*# generated.vhdl:1871:13 */
  assign n1234 = en ? n1229 : 5'b00000;
  /*# generated.vhdl:1871:13 */
  assign n1236 = en ? n1230 : 3'b000;
  /*# generated.vhdl:1871:13 */
  assign n1238 = en ? n1231 : 3'b000;
  /*# generated.vhdl:1871:13 */
  assign n1240 = en ? n1218 : 3'b000;
  /*# generated.vhdl:1870:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1254 <= 5'b00000;
    else
      n1254 <= n1234;
  /*# generated.vhdl:1870:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1255 <= 3'b000;
    else
      n1255 <= n1236;
  /*# generated.vhdl:1870:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1256 <= 3'b000;
    else
      n1256 <= n1238;
  /*# generated.vhdl:1870:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1257 <= 3'b000;
    else
      n1257 <= n1240;
endmodule

module edgendr_Bbehavioral_618693d4c2afb4e3ef2e619ba31282512d1bc813
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n1179;
  reg n1181;
  assign o = n1179; //(module output)
  /*# generated.vhdl:756:16 */
  always @*
    prev = n1181; // (isignal)
  initial
    prev = 1'b0;
  /*# generated.vhdl:771:28 */
  assign n1179 = i ^ prev;
  /*# generated.vhdl:763:21 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1181 <= 1'b0;
    else
      n1181 <= i;
endmodule

module den_ffn_Brtl_2
  (input  clk,
   input  rst,
   input  en,
   input  [1:0] i,
   output [1:0] o);
  wire [1:0] n1165;
  reg [1:0] n1166;
  assign o = n1166; //(module output)
  /*# generated.vhdl:480:13 */
  assign n1165 = en ? i : n1166;
  /*# generated.vhdl:480:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1166 <= 2'b00;
    else
      n1166 <= n1165;
endmodule

module sr_ff_Brtl_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e
  (input  clk,
   input  s,
   input  r,
   output o);
  wire n1151;
  wire n1153;
  reg n1156;
  assign o = n1156; //(module output)
  /*# generated.vhdl:513:21 */
  assign n1151 = s ? 1'b1 : n1156;
  /*# generated.vhdl:511:21 */
  assign n1153 = r ? 1'b0 : n1151;
  /*# generated.vhdl:510:17 */
  always @(posedge clk)
    n1156 <= n1153;
  initial
    n1156 = 1'b0;
endmodule

module edgendr_Bbehavioral_5040372d2656ec5c7d07bb1171905cc70d066a1a
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n1141;
  wire n1142;
  reg n1144;
  assign o = n1142; //(module output)
  /*# generated.vhdl:756:16 */
  always @*
    prev = n1144; // (isignal)
  initial
    prev = 1'b0;
  /*# generated.vhdl:788:33 */
  assign n1141 = ~prev;
  /*# generated.vhdl:788:28 */
  assign n1142 = i & n1141;
  /*# generated.vhdl:780:21 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1144 <= 1'b0;
    else
      n1144 <= i;
endmodule

module uartrxif_Brtl
  (input  clk,
   input  rst,
   input  [23:0] ticks,
   input  rx,
   output av,
   output [7:0] o,
   input  ack);
  wire [3:0] s;
  wire [3:0] sn;
  wire rxs;
  wire rxf;
  wire rx_en;
  wire cdr;
  wire cd;
  wire [2:0] bc;
  wire [2:0] bcff;
  wire [7:0] d;
  wire [7:0] dff;
  wire \clkif.cx ;
  wire n996;
  wire [3:0] n998;
  wire n1001;
  wire [3:0] n1003;
  wire n1006;
  wire n1008;
  wire [3:0] n1009;
  wire n1012;
  wire [3:0] n1014;
  wire n1017;
  wire n1020;
  wire [3:0] n1021;
  wire n1024;
  wire [3:0] n1026;
  wire n1029;
  wire [3:0] n1031;
  wire n1034;
  wire [3:0] n1036;
  wire n1039;
  wire [8:0] n1040;
  reg [3:0] n1042;
  wire n1046;
  wire n1048;
  wire n1050;
  wire n1052;
  wire n1054;
  wire [2:0] n1056;
  wire n1061;
  wire n1063;
  wire n1065;
  wire n1067;
  wire [8:0] n1068;
  reg n1072;
  reg [7:0] n1076;
  reg n1082;
  reg [2:0] n1086;
  reg [7:0] n1089;
  reg [3:0] n1091;
  reg [2:0] n1092;
  reg [7:0] n1093;
  wire n1094;
  wire n1095;
  wire n1096;
  wire n1097;
  wire n1098;
  wire n1099;
  wire n1100;
  wire n1101;
  wire n1102;
  wire n1103;
  wire n1104;
  wire n1105;
  wire n1106;
  wire n1107;
  wire n1108;
  wire n1109;
  wire n1110;
  wire n1111;
  wire n1112;
  wire n1113;
  wire n1114;
  wire n1115;
  wire n1116;
  wire n1117;
  wire n1118;
  wire n1119;
  wire n1120;
  wire n1121;
  wire n1122;
  wire n1123;
  wire n1124;
  wire n1125;
  wire n1126;
  wire n1127;
  wire [7:0] n1128;
  assign av = n1072; //(module output)
  assign o = n1076; //(module output)
  /*# generated.vhdl:1452:12 */
  assign s = n1091; // (signal)
  /*# generated.vhdl:1452:15 */
  assign sn = n1042; // (signal)
  /*# generated.vhdl:1457:12 */
  assign cdr = n1082; // (signal)
  /*# generated.vhdl:1459:12 */
  assign bc = n1086; // (signal)
  /*# generated.vhdl:1459:16 */
  assign bcff = n1092; // (signal)
  /*# generated.vhdl:1460:12 */
  assign d = n1089; // (signal)
  /*# generated.vhdl:1460:15 */
  assign dff = n1093; // (signal)
  /*# generated.vhdl:1463:9 */
  sync2_Bbhv rx_sync (
    .clk(clk),
    .rst(rst),
    .i(rx),
    .o(rxs));
  /*# generated.vhdl:1470:9 */
  edger_Bbehavioral_444d4678962b430a220e65fc651441febdde9a5b rxf_edge (
    .clk(clk),
    .rst(rst),
    .i(rxs),
    .o(rxf));
  /*# generated.vhdl:1480:9 */
  sr_ff_Brtl_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e rxen (
    .clk(clk),
    .s(rxf),
    .r(cdr),
    .o(rx_en));
  /*# generated.vhdl:1489:9 */
  uartclkif_Brtl clkif (
    .clk(clk),
    .rst(rst),
    .en(rx_en),
    .ticks(ticks),
    .cx(),
    .cy(cd));
  /*# generated.vhdl:1519:17 */
  assign n996 = s == 4'b0000;
  /*# generated.vhdl:1520:39 */
  assign n998 = rxf ? 4'b0010 : 4'b0001;
  /*# generated.vhdl:1520:17 */
  assign n1001 = s == 4'b0001;
  /*# generated.vhdl:1521:38 */
  assign n1003 = cd ? 4'b0011 : 4'b0010;
  /*# generated.vhdl:1521:17 */
  assign n1006 = s == 4'b0010;
  /*# generated.vhdl:1522:48 */
  assign n1008 = ~rxs;
  /*# generated.vhdl:1522:39 */
  assign n1009 = n1008 ? 4'b0100 : 4'b0000;
  /*# generated.vhdl:1522:17 */
  assign n1012 = s == 4'b0011;
  /*# generated.vhdl:1523:38 */
  assign n1014 = cd ? 4'b0101 : 4'b0100;
  /*# generated.vhdl:1523:17 */
  assign n1017 = s == 4'b0100;
  /*# generated.vhdl:1524:49 */
  assign n1020 = bcff == 3'b111;
  /*# generated.vhdl:1524:39 */
  assign n1021 = n1020 ? 4'b0110 : 4'b0100;
  /*# generated.vhdl:1524:17 */
  assign n1024 = s == 4'b0101;
  /*# generated.vhdl:1525:38 */
  assign n1026 = cd ? 4'b0111 : 4'b0110;
  /*# generated.vhdl:1525:17 */
  assign n1029 = s == 4'b0110;
  /*# generated.vhdl:1526:39 */
  assign n1031 = rxs ? 4'b1000 : 4'b0000;
  /*# generated.vhdl:1526:17 */
  assign n1034 = s == 4'b0111;
  /*# generated.vhdl:1527:39 */
  assign n1036 = ack ? 4'b0000 : 4'b1000;
  /*# generated.vhdl:1527:17 */
  assign n1039 = s == 4'b1000;
  /*# generated.vhdl:1518:13 */
  assign n1040 = {n1039, n1034, n1029, n1024, n1017, n1012, n1006, n1001, n996};
  /*# generated.vhdl:1518:13 */
  always @*
    case (n1040)
      9'b100000000: n1042 = n1036;
      9'b010000000: n1042 = n1031;
      9'b001000000: n1042 = n1026;
      9'b000100000: n1042 = n1021;
      9'b000010000: n1042 = n1014;
      9'b000001000: n1042 = n1009;
      9'b000000100: n1042 = n1003;
      9'b000000010: n1042 = n998;
      9'b000000001: n1042 = 4'b0001;
      default: n1042 = s;
    endcase
  /*# generated.vhdl:1543:17 */
  assign n1046 = s == 4'b0000;
  /*# generated.vhdl:1547:17 */
  assign n1048 = s == 4'b0001;
  /*# generated.vhdl:1548:17 */
  assign n1050 = s == 4'b0010;
  /*# generated.vhdl:1549:17 */
  assign n1052 = s == 4'b0011;
  /*# generated.vhdl:1550:17 */
  assign n1054 = s == 4'b0100;
  /*# generated.vhdl:1552:32 */
  assign n1056 = bcff + 3'b001;
  /*# generated.vhdl:1551:17 */
  assign n1061 = s == 4'b0101;
  /*# generated.vhdl:1554:17 */
  assign n1063 = s == 4'b0110;
  /*# generated.vhdl:1555:17 */
  assign n1065 = s == 4'b0111;
  /*# generated.vhdl:1557:17 */
  assign n1067 = s == 4'b1000;
  /*# generated.vhdl:1542:13 */
  assign n1068 = {n1067, n1065, n1063, n1061, n1054, n1052, n1050, n1048, n1046};
  /*# generated.vhdl:1542:13 */
  always @*
    case (n1068)
      9'b100000000: n1072 = 1'b1;
      9'b010000000: n1072 = 1'b0;
      9'b001000000: n1072 = 1'b0;
      9'b000100000: n1072 = 1'b0;
      9'b000010000: n1072 = 1'b0;
      9'b000001000: n1072 = 1'b0;
      9'b000000100: n1072 = 1'b0;
      9'b000000010: n1072 = 1'b0;
      9'b000000001: n1072 = 1'b0;
      default: n1072 = 1'bX;
    endcase
  /*# generated.vhdl:1542:13 */
  always @*
    case (n1068)
      9'b100000000: n1076 = dff;
      9'b010000000: n1076 = 8'b00000000;
      9'b001000000: n1076 = 8'b00000000;
      9'b000100000: n1076 = 8'b00000000;
      9'b000010000: n1076 = 8'b00000000;
      9'b000001000: n1076 = 8'b00000000;
      9'b000000100: n1076 = 8'b00000000;
      9'b000000010: n1076 = 8'b00000000;
      9'b000000001: n1076 = 8'b00000000;
      default: n1076 = 8'bX;
    endcase
  /*# generated.vhdl:1542:13 */
  always @*
    case (n1068)
      9'b100000000: n1082 = 1'b0;
      9'b010000000: n1082 = 1'b1;
      9'b001000000: n1082 = 1'b0;
      9'b000100000: n1082 = 1'b0;
      9'b000010000: n1082 = 1'b0;
      9'b000001000: n1082 = 1'b0;
      9'b000000100: n1082 = 1'b0;
      9'b000000010: n1082 = 1'b0;
      9'b000000001: n1082 = 1'b1;
      default: n1082 = 1'bX;
    endcase
  /*# generated.vhdl:1542:13 */
  always @*
    case (n1068)
      9'b100000000: n1086 = bcff;
      9'b010000000: n1086 = bcff;
      9'b001000000: n1086 = bcff;
      9'b000100000: n1086 = n1056;
      9'b000010000: n1086 = bcff;
      9'b000001000: n1086 = bcff;
      9'b000000100: n1086 = bcff;
      9'b000000010: n1086 = bcff;
      9'b000000001: n1086 = 3'b000;
      default: n1086 = 3'bX;
    endcase
  /*# generated.vhdl:1542:13 */
  always @*
    case (n1068)
      9'b100000000: n1089 = dff;
      9'b010000000: n1089 = dff;
      9'b001000000: n1089 = dff;
      9'b000100000: n1089 = n1128;
      9'b000010000: n1089 = dff;
      9'b000001000: n1089 = dff;
      9'b000000100: n1089 = dff;
      9'b000000010: n1089 = dff;
      9'b000000001: n1089 = 8'b00000000;
      default: n1089 = 8'bX;
    endcase
  /*# generated.vhdl:1508:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1091 <= 4'b0000;
    else
      n1091 <= sn;
  /*# generated.vhdl:1508:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1092 <= 3'b000;
    else
      n1092 <= bc;
  /*# generated.vhdl:1508:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n1093 <= 8'b00000000;
    else
      n1093 <= d;
  /*# generated.vhdl:1553:21 */
  assign n1094 = bcff[2]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1095 = ~n1094;
  /*# generated.vhdl:1553:21 */
  assign n1096 = bcff[1]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1097 = ~n1096;
  /*# generated.vhdl:1553:21 */
  assign n1098 = n1095 & n1097;
  /*# generated.vhdl:1553:21 */
  assign n1099 = n1095 & n1096;
  /*# generated.vhdl:1553:21 */
  assign n1100 = n1094 & n1097;
  /*# generated.vhdl:1553:21 */
  assign n1101 = n1094 & n1096;
  /*# generated.vhdl:1553:21 */
  assign n1102 = bcff[0]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1103 = ~n1102;
  /*# generated.vhdl:1553:21 */
  assign n1104 = n1098 & n1103;
  /*# generated.vhdl:1553:21 */
  assign n1105 = n1098 & n1102;
  /*# generated.vhdl:1553:21 */
  assign n1106 = n1099 & n1103;
  /*# generated.vhdl:1553:21 */
  assign n1107 = n1099 & n1102;
  /*# generated.vhdl:1553:21 */
  assign n1108 = n1100 & n1103;
  /*# generated.vhdl:1553:21 */
  assign n1109 = n1100 & n1102;
  /*# generated.vhdl:1553:21 */
  assign n1110 = n1101 & n1103;
  /*# generated.vhdl:1553:21 */
  assign n1111 = n1101 & n1102;
  /*# generated.vhdl:1553:21 */
  assign n1112 = dff[0]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1113 = n1104 ? rxs : n1112;
  /*# generated.vhdl:1553:21 */
  assign n1114 = dff[1]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1115 = n1105 ? rxs : n1114;
  /*# generated.vhdl:1553:21 */
  assign n1116 = dff[2]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1117 = n1106 ? rxs : n1116;
  /*# generated.vhdl:1553:21 */
  assign n1118 = dff[3]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1119 = n1107 ? rxs : n1118;
  /*# generated.vhdl:1553:21 */
  assign n1120 = dff[4]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1121 = n1108 ? rxs : n1120;
  /*# generated.vhdl:1553:21 */
  assign n1122 = dff[5]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1123 = n1109 ? rxs : n1122;
  /*# generated.vhdl:1553:21 */
  assign n1124 = dff[6]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1125 = n1110 ? rxs : n1124;
  /*# generated.vhdl:1553:21 */
  assign n1126 = dff[7]; // extract
  /*# generated.vhdl:1553:21 */
  assign n1127 = n1111 ? rxs : n1126;
  /*# generated.vhdl:1553:21 */
  assign n1128 = {n1127, n1125, n1123, n1121, n1119, n1117, n1115, n1113};
endmodule

module uarttxif_Brtl
  (input  clk,
   input  rst,
   input  [23:0] ticks,
   output tx,
   input  en,
   input  [7:0] i,
   output rdy,
   output fin);
  wire [2:0] s;
  wire [2:0] sn;
  wire cx;
  wire txen;
  wire [7:0] idly;
  wire [9:0] id;
  wire [9:0] idff;
  wire [7:0] c;
  wire [7:0] cff;
  wire txn;
  wire txff;
  wire \clkif.cy ;
  wire n889;
  wire [2:0] n891;
  wire n894;
  wire n896;
  wire n899;
  wire [2:0] n900;
  wire n903;
  wire [2:0] n905;
  wire n908;
  wire [2:0] n910;
  wire n913;
  wire n915;
  wire [6:0] n916;
  reg [2:0] n920;
  wire n924;
  wire n926;
  wire [8:0] n928;
  wire [9:0] n930;
  wire n932;
  wire [7:0] n934;
  wire [3:0] n936;
  wire n940;
  wire n942;
  wire n944;
  wire n946;
  wire [6:0] n947;
  reg n950;
  reg n954;
  reg n961;
  reg [9:0] n963;
  reg [7:0] n965;
  reg n967;
  reg [2:0] n969;
  reg [9:0] n970;
  reg [7:0] n971;
  reg n972;
  wire [15:0] n974;
  wire n975;
  assign tx = txff; //(module output)
  assign rdy = n950; //(module output)
  assign fin = n954; //(module output)
  /*# generated.vhdl:1600:12 */
  assign s = n969; // (signal)
  /*# generated.vhdl:1600:15 */
  assign sn = n920; // (signal)
  /*# generated.vhdl:1602:16 */
  assign txen = n961; // (signal)
  /*# generated.vhdl:1606:12 */
  assign id = n963; // (signal)
  /*# generated.vhdl:1606:16 */
  assign idff = n970; // (signal)
  /*# generated.vhdl:1607:12 */
  assign c = n965; // (signal)
  /*# generated.vhdl:1607:15 */
  assign cff = n971; // (signal)
  /*# generated.vhdl:1608:12 */
  assign txn = n967; // (signal)
  /*# generated.vhdl:1608:17 */
  assign txff = n972; // (signal)
  /*# generated.vhdl:1611:9 */
  n_shift_Bbhv_1_8 ishift (
    .clk(clk),
    .rst(rst),
    .i(i),
    .o(idly));
  /*# generated.vhdl:1624:9 */
  uartclkif_Brtl clkif (
    .clk(clk),
    .rst(rst),
    .en(txen),
    .ticks(ticks),
    .cx(cx),
    .cy());
  /*# generated.vhdl:1653:17 */
  assign n889 = s == 3'b000;
  /*# generated.vhdl:1654:38 */
  assign n891 = en ? 3'b010 : 3'b001;
  /*# generated.vhdl:1654:17 */
  assign n894 = s == 3'b001;
  /*# generated.vhdl:1655:17 */
  assign n896 = s == 3'b010;
  /*# generated.vhdl:1656:48 */
  assign n899 = cff == 8'b00001001;
  /*# generated.vhdl:1656:39 */
  assign n900 = n899 ? 3'b101 : 3'b100;
  /*# generated.vhdl:1656:17 */
  assign n903 = s == 3'b011;
  /*# generated.vhdl:1657:38 */
  assign n905 = cx ? 3'b011 : 3'b100;
  /*# generated.vhdl:1657:17 */
  assign n908 = s == 3'b100;
  /*# generated.vhdl:1658:38 */
  assign n910 = cx ? 3'b110 : 3'b101;
  /*# generated.vhdl:1658:17 */
  assign n913 = s == 3'b101;
  /*# generated.vhdl:1659:17 */
  assign n915 = s == 3'b110;
  /*# generated.vhdl:1652:13 */
  assign n916 = {n915, n913, n908, n903, n896, n894, n889};
  /*# generated.vhdl:1652:13 */
  always @*
    case (n916)
      7'b1000000: n920 = 3'b000;
      7'b0100000: n920 = n910;
      7'b0010000: n920 = n905;
      7'b0001000: n920 = n900;
      7'b0000100: n920 = 3'b011;
      7'b0000010: n920 = n891;
      7'b0000001: n920 = 3'b001;
      default: n920 = s;
    endcase
  /*# generated.vhdl:1676:17 */
  assign n924 = s == 3'b000;
  /*# generated.vhdl:1679:17 */
  assign n926 = s == 3'b001;
  /*# generated.vhdl:1682:31 */
  assign n928 = {1'b1, idly};
  /*# generated.vhdl:1682:38 */
  assign n930 = {n928, 1'b0};
  /*# generated.vhdl:1681:17 */
  assign n932 = s == 3'b010;
  /*# generated.vhdl:1684:30 */
  assign n934 = cff + 8'b00000001;
  /*# generated.vhdl:1685:33 */
  assign n936 = cff[3:0];  // trunc
  /*# generated.vhdl:1683:17 */
  assign n940 = s == 3'b011;
  /*# generated.vhdl:1686:17 */
  assign n942 = s == 3'b100;
  /*# generated.vhdl:1687:17 */
  assign n944 = s == 3'b101;
  /*# generated.vhdl:1688:17 */
  assign n946 = s == 3'b110;
  /*# generated.vhdl:1675:13 */
  assign n947 = {n946, n944, n942, n940, n932, n926, n924};
  /*# generated.vhdl:1675:13 */
  always @*
    case (n947)
      7'b1000000: n950 = 1'b0;
      7'b0100000: n950 = 1'b0;
      7'b0010000: n950 = 1'b0;
      7'b0001000: n950 = 1'b0;
      7'b0000100: n950 = 1'b0;
      7'b0000010: n950 = 1'b1;
      7'b0000001: n950 = 1'b0;
      default: n950 = 1'b0;
    endcase
  /*# generated.vhdl:1675:13 */
  always @*
    case (n947)
      7'b1000000: n954 = 1'b1;
      7'b0100000: n954 = 1'b0;
      7'b0010000: n954 = 1'b0;
      7'b0001000: n954 = 1'b0;
      7'b0000100: n954 = 1'b0;
      7'b0000010: n954 = 1'b0;
      7'b0000001: n954 = 1'b0;
      default: n954 = 1'b0;
    endcase
  /*# generated.vhdl:1675:13 */
  always @*
    case (n947)
      7'b1000000: n961 = 1'b0;
      7'b0100000: n961 = 1'b1;
      7'b0010000: n961 = 1'b1;
      7'b0001000: n961 = 1'b1;
      7'b0000100: n961 = 1'b1;
      7'b0000010: n961 = 1'b0;
      7'b0000001: n961 = 1'b0;
      default: n961 = 1'b0;
    endcase
  /*# generated.vhdl:1675:13 */
  always @*
    case (n947)
      7'b1000000: n963 = idff;
      7'b0100000: n963 = idff;
      7'b0010000: n963 = idff;
      7'b0001000: n963 = idff;
      7'b0000100: n963 = n930;
      7'b0000010: n963 = idff;
      7'b0000001: n963 = idff;
      default: n963 = idff;
    endcase
  /*# generated.vhdl:1675:13 */
  always @*
    case (n947)
      7'b1000000: n965 = cff;
      7'b0100000: n965 = cff;
      7'b0010000: n965 = cff;
      7'b0001000: n965 = n934;
      7'b0000100: n965 = cff;
      7'b0000010: n965 = cff;
      7'b0000001: n965 = 8'b00000000;
      default: n965 = cff;
    endcase
  /*# generated.vhdl:1675:13 */
  always @*
    case (n947)
      7'b1000000: n967 = txff;
      7'b0100000: n967 = txff;
      7'b0010000: n967 = txff;
      7'b0001000: n967 = n975;
      7'b0000100: n967 = txff;
      7'b0000010: n967 = txff;
      7'b0000001: n967 = 1'b1;
      default: n967 = txff;
    endcase
  /*# generated.vhdl:1642:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n969 <= 3'b000;
    else
      n969 <= sn;
  /*# generated.vhdl:1642:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n970 <= 10'b0000000000;
    else
      n970 <= id;
  /*# generated.vhdl:1642:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n971 <= 8'b00000000;
    else
      n971 <= c;
  /*# generated.vhdl:1642:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n972 <= 1'b1;
    else
      n972 <= txn;
  /*# generated.vhdl:1685:33 */
  assign n974 = {6'bX, idff};
  /*# generated.vhdl:1685:33 */
  assign n975 = n974[n936 * 1 +: 1]; //(Bmux)
endmodule

module gpsmiif_Brtl
  (input  clk,
   input  rst,
   input  [47:0] gpsmi_mm_i,
   input  [5:0] gpsmi_mm_u,
   output [47:0] gpsmi_mm_o,
   output [5:0] gpsmi_mm_n,
   input  [5:0] gpsmi_i,
   output [5:0] gpsmi_o);
  wire \in_gpsmi_n1_gpsmi.gpsmi_o ;
  wire [7:0] \in_gpsmi_n1_gpsmi.gpsmi_mm_o ;
  wire \in_gpsmi_n1_gpsmi.gpsmi_u ;
  localparam n810 = 1'b0;
  localparam [7:0] n811 = 8'b00000000;
  wire n814;
  wire \in_gpsmi_n2_gpsmi.gpsmi_o ;
  wire [7:0] \in_gpsmi_n2_gpsmi.gpsmi_mm_o ;
  wire \in_gpsmi_n2_gpsmi.gpsmi_u ;
  localparam n815 = 1'b0;
  localparam [7:0] n816 = 8'b00000000;
  wire n819;
  wire \in_gpsmi_n3_gpsmi.gpsmi_o ;
  wire [7:0] \in_gpsmi_n3_gpsmi.gpsmi_mm_o ;
  wire \in_gpsmi_n3_gpsmi.gpsmi_u ;
  localparam n820 = 1'b0;
  localparam [7:0] n821 = 8'b00000000;
  wire n824;
  wire \in_gpsmi_n4_gpsmi.gpsmi_o ;
  wire [7:0] \in_gpsmi_n4_gpsmi.gpsmi_mm_o ;
  wire \in_gpsmi_n4_gpsmi.gpsmi_u ;
  localparam n825 = 1'b0;
  localparam [7:0] n826 = 8'b00000000;
  wire n829;
  wire \in_gpsmi_n5_gpsmi.gpsmi_o ;
  wire [7:0] \in_gpsmi_n5_gpsmi.gpsmi_mm_o ;
  wire \in_gpsmi_n5_gpsmi.gpsmi_u ;
  localparam n830 = 1'b0;
  localparam [7:0] n831 = 8'b00000000;
  wire n834;
  wire \in_gpsmi_n6_gpsmi.gpsmi_o ;
  wire [7:0] \in_gpsmi_n6_gpsmi.gpsmi_mm_o ;
  wire \in_gpsmi_n6_gpsmi.gpsmi_u ;
  localparam n835 = 1'b0;
  localparam [7:0] n836 = 8'b00000000;
  wire n839;
  wire \out_gpsmi_n1_gpsmi.gpsmi_o ;
  wire [7:0] \out_gpsmi_n1_gpsmi.gpsmi_mm_o ;
  wire \out_gpsmi_n1_gpsmi.gpsmi_u ;
  wire n840;
  wire [7:0] n841;
  localparam n843 = 1'b0;
  wire \out_gpsmi_n2_gpsmi.gpsmi_o ;
  wire [7:0] \out_gpsmi_n2_gpsmi.gpsmi_mm_o ;
  wire \out_gpsmi_n2_gpsmi.gpsmi_u ;
  wire n844;
  wire [7:0] n845;
  localparam n847 = 1'b0;
  wire \out_gpsmi_n3_gpsmi.gpsmi_o ;
  wire [7:0] \out_gpsmi_n3_gpsmi.gpsmi_mm_o ;
  wire \out_gpsmi_n3_gpsmi.gpsmi_u ;
  wire n848;
  wire [7:0] n849;
  localparam n851 = 1'b0;
  wire \out_gpsmi_n4_gpsmi.gpsmi_o ;
  wire [7:0] \out_gpsmi_n4_gpsmi.gpsmi_mm_o ;
  wire \out_gpsmi_n4_gpsmi.gpsmi_u ;
  wire n852;
  wire [7:0] n853;
  localparam n855 = 1'b0;
  wire \out_gpsmi_n5_gpsmi.gpsmi_o ;
  wire [7:0] \out_gpsmi_n5_gpsmi.gpsmi_mm_o ;
  wire \out_gpsmi_n5_gpsmi.gpsmi_u ;
  wire n856;
  wire [7:0] n857;
  localparam n859 = 1'b0;
  wire \out_gpsmi_n6_gpsmi.gpsmi_o ;
  wire [7:0] \out_gpsmi_n6_gpsmi.gpsmi_mm_o ;
  wire \out_gpsmi_n6_gpsmi.gpsmi_u ;
  wire n860;
  wire [7:0] n861;
  localparam n863 = 1'b0;
  wire [47:0] n864;
  wire [5:0] n865;
  wire [5:0] n866;
  assign gpsmi_mm_o = n864; //(module output)
  assign gpsmi_mm_n = n865; //(module output)
  assign gpsmi_o = n866; //(module output)
  /*# generated.vhdl:3861:9 */
  gpsmiconverter_Brtl_0 in_gpsmi_n1_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(1'b0),
    .gpsmi_mm_i(8'b00000000),
    .gpsmi_i(n814),
    .gpsmi_o(),
    .gpsmi_mm_o(\in_gpsmi_n1_gpsmi.gpsmi_mm_o ),
    .gpsmi_u(\in_gpsmi_n1_gpsmi.gpsmi_u ));
  /*# generated.vhdl:3873:38 */
  assign n814 = gpsmi_i[0]; // extract
  /*# generated.vhdl:3861:9 */
  gpsmiconverter_Brtl_0 in_gpsmi_n2_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(1'b0),
    .gpsmi_mm_i(8'b00000000),
    .gpsmi_i(n819),
    .gpsmi_o(),
    .gpsmi_mm_o(\in_gpsmi_n2_gpsmi.gpsmi_mm_o ),
    .gpsmi_u(\in_gpsmi_n2_gpsmi.gpsmi_u ));
  /*# generated.vhdl:3873:38 */
  assign n819 = gpsmi_i[1]; // extract
  /*# generated.vhdl:3861:9 */
  gpsmiconverter_Brtl_0 in_gpsmi_n3_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(1'b0),
    .gpsmi_mm_i(8'b00000000),
    .gpsmi_i(n824),
    .gpsmi_o(),
    .gpsmi_mm_o(\in_gpsmi_n3_gpsmi.gpsmi_mm_o ),
    .gpsmi_u(\in_gpsmi_n3_gpsmi.gpsmi_u ));
  /*# generated.vhdl:3873:38 */
  assign n824 = gpsmi_i[2]; // extract
  /*# generated.vhdl:3861:9 */
  gpsmiconverter_Brtl_0 in_gpsmi_n4_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(1'b0),
    .gpsmi_mm_i(8'b00000000),
    .gpsmi_i(n829),
    .gpsmi_o(),
    .gpsmi_mm_o(\in_gpsmi_n4_gpsmi.gpsmi_mm_o ),
    .gpsmi_u(\in_gpsmi_n4_gpsmi.gpsmi_u ));
  /*# generated.vhdl:3873:38 */
  assign n829 = gpsmi_i[3]; // extract
  /*# generated.vhdl:3861:9 */
  gpsmiconverter_Brtl_0 in_gpsmi_n5_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(1'b0),
    .gpsmi_mm_i(8'b00000000),
    .gpsmi_i(n834),
    .gpsmi_o(),
    .gpsmi_mm_o(\in_gpsmi_n5_gpsmi.gpsmi_mm_o ),
    .gpsmi_u(\in_gpsmi_n5_gpsmi.gpsmi_u ));
  /*# generated.vhdl:3873:38 */
  assign n834 = gpsmi_i[4]; // extract
  /*# generated.vhdl:3861:9 */
  gpsmiconverter_Brtl_0 in_gpsmi_n6_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(1'b0),
    .gpsmi_mm_i(8'b00000000),
    .gpsmi_i(n839),
    .gpsmi_o(),
    .gpsmi_mm_o(\in_gpsmi_n6_gpsmi.gpsmi_mm_o ),
    .gpsmi_u(\in_gpsmi_n6_gpsmi.gpsmi_u ));
  /*# generated.vhdl:3873:38 */
  assign n839 = gpsmi_i[5]; // extract
  /*# generated.vhdl:3878:9 */
  gpsmiconverter_Brtl_1 out_gpsmi_n1_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n840),
    .gpsmi_mm_i(n841),
    .gpsmi_i(1'b0),
    .gpsmi_o(\out_gpsmi_n1_gpsmi.gpsmi_o ),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /*# generated.vhdl:3885:41 */
  assign n840 = gpsmi_mm_u[0]; // extract
  /*# generated.vhdl:3886:41 */
  assign n841 = gpsmi_mm_i[47:40]; // extract
  /*# generated.vhdl:3878:9 */
  gpsmiconverter_Brtl_1 out_gpsmi_n2_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n844),
    .gpsmi_mm_i(n845),
    .gpsmi_i(1'b0),
    .gpsmi_o(\out_gpsmi_n2_gpsmi.gpsmi_o ),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /*# generated.vhdl:3885:41 */
  assign n844 = gpsmi_mm_u[1]; // extract
  /*# generated.vhdl:3886:41 */
  assign n845 = gpsmi_mm_i[39:32]; // extract
  /*# generated.vhdl:3878:9 */
  gpsmiconverter_Brtl_1 out_gpsmi_n3_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n848),
    .gpsmi_mm_i(n849),
    .gpsmi_i(1'b0),
    .gpsmi_o(\out_gpsmi_n3_gpsmi.gpsmi_o ),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /*# generated.vhdl:3885:41 */
  assign n848 = gpsmi_mm_u[2]; // extract
  /*# generated.vhdl:3886:41 */
  assign n849 = gpsmi_mm_i[31:24]; // extract
  /*# generated.vhdl:3878:9 */
  gpsmiconverter_Brtl_1 out_gpsmi_n4_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n852),
    .gpsmi_mm_i(n853),
    .gpsmi_i(1'b0),
    .gpsmi_o(\out_gpsmi_n4_gpsmi.gpsmi_o ),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /*# generated.vhdl:3885:41 */
  assign n852 = gpsmi_mm_u[3]; // extract
  /*# generated.vhdl:3886:41 */
  assign n853 = gpsmi_mm_i[23:16]; // extract
  /*# generated.vhdl:3878:9 */
  gpsmiconverter_Brtl_1 out_gpsmi_n5_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n856),
    .gpsmi_mm_i(n857),
    .gpsmi_i(1'b0),
    .gpsmi_o(\out_gpsmi_n5_gpsmi.gpsmi_o ),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /*# generated.vhdl:3885:41 */
  assign n856 = gpsmi_mm_u[4]; // extract
  /*# generated.vhdl:3886:41 */
  assign n857 = gpsmi_mm_i[15:8]; // extract
  /*# generated.vhdl:3878:9 */
  gpsmiconverter_Brtl_1 out_gpsmi_n6_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n860),
    .gpsmi_mm_i(n861),
    .gpsmi_i(1'b0),
    .gpsmi_o(\out_gpsmi_n6_gpsmi.gpsmi_o ),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /*# generated.vhdl:3885:41 */
  assign n860 = gpsmi_mm_u[5]; // extract
  /*# generated.vhdl:3886:41 */
  assign n861 = gpsmi_mm_i[7:0]; // extract
  /*# generated.vhdl:3848:9 */
  assign n864 = {\in_gpsmi_n1_gpsmi.gpsmi_mm_o , \in_gpsmi_n2_gpsmi.gpsmi_mm_o , \in_gpsmi_n3_gpsmi.gpsmi_mm_o , \in_gpsmi_n4_gpsmi.gpsmi_mm_o , \in_gpsmi_n5_gpsmi.gpsmi_mm_o , \in_gpsmi_n6_gpsmi.gpsmi_mm_o };
  /*# generated.vhdl:3849:9 */
  assign n865 = {\in_gpsmi_n6_gpsmi.gpsmi_u , \in_gpsmi_n5_gpsmi.gpsmi_u , \in_gpsmi_n4_gpsmi.gpsmi_u , \in_gpsmi_n3_gpsmi.gpsmi_u , \in_gpsmi_n2_gpsmi.gpsmi_u , \in_gpsmi_n1_gpsmi.gpsmi_u };
  /*# generated.vhdl:3852:9 */
  assign n866 = {\out_gpsmi_n6_gpsmi.gpsmi_o , \out_gpsmi_n5_gpsmi.gpsmi_o , \out_gpsmi_n4_gpsmi.gpsmi_o , \out_gpsmi_n3_gpsmi.gpsmi_o , \out_gpsmi_n2_gpsmi.gpsmi_o , \out_gpsmi_n1_gpsmi.gpsmi_o };
endmodule

module mmuartif_Brtl
  (input  clk,
   input  rst,
   input  rx_av,
   input  [7:0] rx_o,
   output rx_ack,
   output [23:0] ux_ticks,
   output tx_en,
   output [7:0] tx_i,
   input  tx_rdy,
   input  tx_fin,
   output [1:0] mmstp,
   output mustp,
   input  mmmu,
   input  [7:0] mmmo,
   output mmsu,
   output [7:0] mmmi,
   input  msui,
   input  [23:0] mmmc,
   input  mmuc);
  wire txu;
  wire rxu;
  wire [7:0] n792;
  wire [7:0] n793;
  wire [15:0] n794;
  wire [7:0] n795;
  wire [23:0] n796;
  wire [1:0] n802;
  wire n803;
  wire n804;
  wire [23:0] n805;
  reg [23:0] n806;
  assign rx_ack = msui; //(module output)
  assign ux_ticks = n806; //(module output)
  assign tx_en = mmmu; //(module output)
  assign tx_i = mmmo; //(module output)
  assign mmstp = n802; //(module output)
  assign mustp = n804; //(module output)
  assign mmsu = rxu; //(module output)
  assign mmmi = rx_o; //(module output)
  /*# generated.vhdl:4434:5 */
  edger_Bbehavioral_618693d4c2afb4e3ef2e619ba31282512d1bc813 txrdyedge (
    .clk(clk),
    .rst(rst),
    .i(rx_av),
    .o(rxu));
  /*# generated.vhdl:4445:5 */
  edger_Bbehavioral_5040372d2656ec5c7d07bb1171905cc70d066a1a rxavedge (
    .clk(clk),
    .rst(rst),
    .i(tx_rdy),
    .o(txu));
  /*# generated.vhdl:4462:33 */
  assign n792 = mmmc[23:16]; // extract
  /*# generated.vhdl:4462:43 */
  assign n793 = mmmc[15:8]; // extract
  /*# generated.vhdl:4462:37 */
  assign n794 = {n792, n793};
  /*# generated.vhdl:4462:53 */
  assign n795 = mmmc[7:0]; // extract
  /*# generated.vhdl:4462:47 */
  assign n796 = {n794, n795};
  /*# generated.vhdl:4470:21 */
  assign n802 = {tx_rdy, rx_av};
  /*# generated.vhdl:4471:18 */
  assign n803 = txu | tx_fin;
  /*# generated.vhdl:4471:28 */
  assign n804 = n803 | rxu;
  /*# generated.vhdl:4460:9 */
  assign n805 = mmuc ? n796 : n806;
  /*# generated.vhdl:4460:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n806 <= 24'b000000000000000001111010;
    else
      n806 <= n805;
endmodule

module toplevel_Brtl
  (input  clk,
   input  rst,
   input  en,
   output [1:0] o,
   output [7:0] doe,
   output [7:0] dmo,
   input  [7:0] dmi,
   input  [2:0] exc,
   input  [7:0] exa,
   input  [7:0] exi,
   output [7:0] exo,
   input  [255:0] mmoi,
   output [255:0] mmoo,
   input  [31:0] muoi,
   output [31:0] muoo,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   input  [7:0] ms0o0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   input  [7:0] ms0o1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   input  [7:0] ms1o0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   input  [7:0] ms1o1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   input  [7:0] ss0o0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   input  [7:0] ss0o1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   input  [7:0] ss1o0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1,
   input  [7:0] ss1o1);
  wire [4:0] p;
  wire advf;
  wire adva;
  wire adve;
  wire pf;
  wire pa;
  wire pe;
  wire enre;
  wire enrst;
  wire ena;
  wire enu;
  wire [1:0] rm_cmd;
  wire [7:0] rm_addr;
  wire [7:0] rm_i;
  wire [7:0] rm_o;
  wire [7:0] rp_addr_a;
  wire [7:0] rp_addr_b;
  wire [7:0] rp_dout_a;
  wire [7:0] rp_dout_b;
  wire [1:0] pc_cmd;
  wire [15:0] pc_ovr;
  wire [15:0] pc_out;
  wire [1:0] flag;
  wire arif_en;
  wire arif_rst;
  wire [23:0] arif_ins_o;
  wire exu_en;
  wire [23:0] ins_o;
  wire sif_pre;
  wire [1:0] mmmc;
  wire [4:0] mmma;
  wire [7:0] mmmi;
  wire [7:0] mmmo;
  wire [255:0] mmii;
  wire [255:0] mmio;
  wire [31:0] mmui;
  wire [31:0] mmuo;
  wire [4:0] mmapa;
  wire [7:0] mmapo;
  wire [4:0] mmbpa;
  wire [7:0] mmbpo;
  wire n594;
  wire n595;
  wire [1:0] \o_dff.o ;
  wire [1:0] \phaseif.p[o] ;
  wire [1:0] \phaseif.p[advp] ;
  wire \phaseif.p[adv] ;
  wire [4:0] n598;
  wire [1:0] n601;
  wire n603;
  wire n604;
  wire [1:0] n607;
  wire n609;
  wire n610;
  wire [1:0] n613;
  wire n615;
  wire n616;
  wire n618;
  wire n619;
  wire n620;
  wire n621;
  wire n622;
  wire n623;
  wire n624;
  wire [7:0] \regb.mmso ;
  wire \regb.mmsu ;
  wire [7:0] \regb.exo ;
  wire \regb.ms0w0 ;
  wire [6:0] \regb.ms0a0 ;
  wire [7:0] \regb.ms0i0 ;
  wire \regb.ms0w1 ;
  wire [6:0] \regb.ms0a1 ;
  wire [7:0] \regb.ms0i1 ;
  wire \regb.ms1w0 ;
  wire [6:0] \regb.ms1a0 ;
  wire [7:0] \regb.ms1i0 ;
  wire \regb.ms1w1 ;
  wire [6:0] \regb.ms1a1 ;
  wire [7:0] \regb.ms1i1 ;
  wire \regb.ss0w0 ;
  wire [6:0] \regb.ss0a0 ;
  wire [7:0] \regb.ss0i0 ;
  wire \regb.ss0w1 ;
  wire [6:0] \regb.ss0a1 ;
  wire [7:0] \regb.ss0i1 ;
  wire \regb.ss1w0 ;
  wire [6:0] \regb.ss1a0 ;
  wire [7:0] \regb.ss1i0 ;
  wire \regb.ss1w1 ;
  wire [6:0] \regb.ss1a1 ;
  wire [7:0] \regb.ss1i1 ;
  wire [1:0] n625;
  wire [1:0] n626;
  wire n627;
  wire n628;
  wire n632;
  wire [2:0] n633;
  wire [7:0] n634;
  wire [7:0] n635;
  wire [7:0] n673;
  wire n674;
  wire [7:0] n675;
  wire n676;
  wire [7:0] n677;
  wire n678;
  wire [7:0] n679;
  wire n680;
  wire [7:0] n681;
  wire n682;
  wire [7:0] n683;
  wire n684;
  wire [7:0] n685;
  wire n686;
  wire [7:0] n687;
  wire n688;
  wire [7:0] n689;
  wire n690;
  wire [7:0] n691;
  wire n692;
  wire [7:0] n693;
  wire n694;
  wire [7:0] n695;
  wire n696;
  wire [7:0] n697;
  wire n698;
  wire [7:0] n699;
  wire n700;
  wire [7:0] n701;
  wire n702;
  wire [7:0] n703;
  wire n704;
  wire [7:0] n705;
  wire n706;
  wire [7:0] n707;
  wire n708;
  wire [7:0] n709;
  wire n710;
  wire [7:0] n711;
  wire n712;
  wire n713;
  wire [7:0] n714;
  wire n715;
  wire [5:0] n716;
  wire n717;
  wire n718;
  wire \boolean_mmm.mmsu ;
  wire [7:0] \boolean_mmm.mmmq ;
  wire n719;
  wire [7:0] n721;
  wire [7:0] n722;
  wire [7:0] n723;
  wire [1:0] \arif.ins_o[depth0] ;
  wire [1:0] \arif.ins_o[depth1] ;
  wire [3:0] \arif.ins_o[cmd] ;
  wire [7:0] \arif.ins_o[param0] ;
  wire [7:0] \arif.ins_o[param1] ;
  wire [1:0] n728;
  wire [1:0] n729;
  wire [3:0] n730;
  wire [7:0] n731;
  wire [7:0] n732;
  wire [23:0] n733;
  wire [7:0] \smif.doe ;
  wire [7:0] \smif.dmo ;
  wire [1:0] \smif.ins[depth0] ;
  wire [1:0] \smif.ins[depth1] ;
  wire [3:0] \smif.ins[cmd] ;
  wire [7:0] \smif.ins[param0] ;
  wire [7:0] \smif.ins[param1] ;
  wire [23:0] n737;
  wire [1:0] n745;
  wire [1:0] n746;
  wire [3:0] n747;
  wire [7:0] n748;
  wire [7:0] n749;
  wire n751;
  wire n752;
  wire n753;
  wire n754;
  wire [255:0] n761;
  wire [31:0] n768;
  wire [255:0] n774;
  wire [31:0] n779;
  assign o = \o_dff.o ; //(module output)
  assign doe = \smif.doe ; //(module output)
  assign dmo = \smif.dmo ; //(module output)
  assign exo = \regb.exo ; //(module output)
  assign mmoo = n774; //(module output)
  assign muoo = n779; //(module output)
  assign ms0w0 = \regb.ms0w0 ; //(module output)
  assign ms0a0 = \regb.ms0a0 ; //(module output)
  assign ms0i0 = \regb.ms0i0 ; //(module output)
  assign ms0w1 = \regb.ms0w1 ; //(module output)
  assign ms0a1 = \regb.ms0a1 ; //(module output)
  assign ms0i1 = \regb.ms0i1 ; //(module output)
  assign ms1w0 = \regb.ms1w0 ; //(module output)
  assign ms1a0 = \regb.ms1a0 ; //(module output)
  assign ms1i0 = \regb.ms1i0 ; //(module output)
  assign ms1w1 = \regb.ms1w1 ; //(module output)
  assign ms1a1 = \regb.ms1a1 ; //(module output)
  assign ms1i1 = \regb.ms1i1 ; //(module output)
  assign ss0w0 = \regb.ss0w0 ; //(module output)
  assign ss0a0 = \regb.ss0a0 ; //(module output)
  assign ss0i0 = \regb.ss0i0 ; //(module output)
  assign ss0w1 = \regb.ss0w1 ; //(module output)
  assign ss0a1 = \regb.ss0a1 ; //(module output)
  assign ss0i1 = \regb.ss0i1 ; //(module output)
  assign ss1w0 = \regb.ss1w0 ; //(module output)
  assign ss1a0 = \regb.ss1a0 ; //(module output)
  assign ss1i0 = \regb.ss1i0 ; //(module output)
  assign ss1w1 = \regb.ss1w1 ; //(module output)
  assign ss1a1 = \regb.ss1a1 ; //(module output)
  assign ss1i1 = \regb.ss1i1 ; //(module output)
  /*# generated.vhdl:5069:16 */
  assign p = n598; // (signal)
  /*# generated.vhdl:5071:16 */
  assign advf = n620; // (signal)
  /*# generated.vhdl:5071:22 */
  assign adva = n622; // (signal)
  /*# generated.vhdl:5071:28 */
  assign adve = n624; // (signal)
  /*# generated.vhdl:5072:16 */
  assign pf = n604; // (signal)
  /*# generated.vhdl:5072:20 */
  assign pa = n610; // (signal)
  /*# generated.vhdl:5072:24 */
  assign pe = n616; // (signal)
  /*# generated.vhdl:5074:22 */
  assign enrst = n595; // (signal)
  /*# generated.vhdl:5093:16 */
  assign arif_en = n751; // (signal)
  /*# generated.vhdl:5094:16 */
  assign arif_rst = n752; // (signal)
  /*# generated.vhdl:5095:16 */
  assign arif_ins_o = n733; // (signal)
  /*# generated.vhdl:5098:16 */
  assign exu_en = pe; // (signal)
  /*# generated.vhdl:5101:16 */
  assign ins_o = n737; // (signal)
  /*# generated.vhdl:5102:16 */
  assign sif_pre = n754; // (signal)
  /*# generated.vhdl:5110:16 */
  assign mmii = n761; // (signal)
  /*# generated.vhdl:5112:16 */
  assign mmui = n768; // (signal)
  /*# generated.vhdl:5124:9 */
  edgendr_Bbehavioral_5040372d2656ec5c7d07bb1171905cc70d066a1a enedge (
    .clk(clk),
    .rst(rst),
    .i(en),
    .o(enre));
  /*# generated.vhdl:5135:9 */
  sr_ff_Brtl_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e enff (
    .clk(clk),
    .s(enre),
    .r(enrst),
    .o(ena));
  /*# generated.vhdl:5141:22 */
  assign n594 = |(flag);
  /*# generated.vhdl:5141:31 */
  assign n595 = n594 | rst;
  /*# generated.vhdl:5143:9 */
  den_ffn_Brtl_2 o_dff (
    .clk(clk),
    .rst(rst),
    .en(ena),
    .i(flag),
    .o(\o_dff.o ));
  /*# generated.vhdl:5154:9 */
  edgendr_Bbehavioral_618693d4c2afb4e3ef2e619ba31282512d1bc813 enfedge (
    .clk(clk),
    .rst(rst),
    .i(ena),
    .o(enu));
  /*# generated.vhdl:5166:9 */
  fsmphaseif_Brtl_3_6_5_4 phaseif (
    .clk(clk),
    .rst(rst),
    .en(ena),
    .\p[o] (\phaseif.p[o] ),
    .\p[advp] (\phaseif.p[advp] ),
    .\p[adv] (\phaseif.p[adv] ));
  /*# generated.vhdl:5166:9 */
  assign n598 = {\phaseif.p[adv] , \phaseif.p[advp] , \phaseif.p[o] };
  /*# generated.vhdl:5179:26 */
  assign n601 = p[1:0]; // extract
  /*# generated.vhdl:5179:28 */
  assign n603 = n601 == 2'b01;
  /*# generated.vhdl:5179:19 */
  assign n604 = n603 ? 1'b1 : 1'b0;
  /*# generated.vhdl:5180:26 */
  assign n607 = p[1:0]; // extract
  /*# generated.vhdl:5180:28 */
  assign n609 = n607 == 2'b10;
  /*# generated.vhdl:5180:19 */
  assign n610 = n609 ? 1'b1 : 1'b0;
  /*# generated.vhdl:5181:26 */
  assign n613 = p[1:0]; // extract
  /*# generated.vhdl:5181:28 */
  assign n615 = n613 == 2'b11;
  /*# generated.vhdl:5181:19 */
  assign n616 = n615 ? 1'b1 : 1'b0;
  /*# generated.vhdl:5183:20 */
  assign n618 = p[4]; // extract
  /*# generated.vhdl:5183:24 */
  assign n619 = n618 & pe;
  /*# generated.vhdl:5183:32 */
  assign n620 = n619 | enre;
  /*# generated.vhdl:5184:19 */
  assign n621 = p[4]; // extract
  /*# generated.vhdl:5184:23 */
  assign n622 = n621 & pf;
  /*# generated.vhdl:5185:19 */
  assign n623 = p[4]; // extract
  /*# generated.vhdl:5185:23 */
  assign n624 = n623 & pa;
  /*# generated.vhdl:5189:9 */
  registerbank_Brtl regb (
    .clk(clk),
    .rst(rst),
    .\phase[o] (n625),
    .\phase[advp] (n626),
    .\phase[adv] (n627),
    .rotate(n628),
    .rw(rm_cmd),
    .addr(rm_addr),
    .din(rm_i),
    .addr_a(rp_addr_a),
    .addr_b(rp_addr_b),
    .mmmu(n632),
    .mmsc(n633),
    .mmsa(n634),
    .mmsi(n635),
    .exc(exc),
    .exa(exa),
    .exi(exi),
    .mmmo(mmmo),
    .mmapo(mmapo),
    .mmbpo(mmbpo),
    .ms0o0(ms0o0),
    .ms0o1(ms0o1),
    .ms1o0(ms1o0),
    .ms1o1(ms1o1),
    .ss0o0(ss0o0),
    .ss0o1(ss0o1),
    .ss1o0(ss1o0),
    .ss1o1(ss1o1),
    .dout(rm_o),
    .dout_a(rp_dout_a),
    .dout_b(rp_dout_b),
    .mmso(\regb.mmso ),
    .mmsu(\regb.mmsu ),
    .exo(\regb.exo ),
    .mmmc(mmmc),
    .mmma(mmma),
    .mmmi(mmmi),
    .mmapa(mmapa),
    .mmbpa(mmbpa),
    .ms0w0(\regb.ms0w0 ),
    .ms0a0(\regb.ms0a0 ),
    .ms0i0(\regb.ms0i0 ),
    .ms0w1(\regb.ms0w1 ),
    .ms0a1(\regb.ms0a1 ),
    .ms0i1(\regb.ms0i1 ),
    .ms1w0(\regb.ms1w0 ),
    .ms1a0(\regb.ms1a0 ),
    .ms1i0(\regb.ms1i0 ),
    .ms1w1(\regb.ms1w1 ),
    .ms1a1(\regb.ms1a1 ),
    .ms1i1(\regb.ms1i1 ),
    .ss0w0(\regb.ss0w0 ),
    .ss0a0(\regb.ss0a0 ),
    .ss0i0(\regb.ss0i0 ),
    .ss0w1(\regb.ss0w1 ),
    .ss0a1(\regb.ss0a1 ),
    .ss0i1(\regb.ss0i1 ),
    .ss1w0(\regb.ss1w0 ),
    .ss1a0(\regb.ss1a0 ),
    .ss1i0(\regb.ss1i0 ),
    .ss1w1(\regb.ss1w1 ),
    .ss1a1(\regb.ss1a1 ),
    .ss1i1(\regb.ss1i1 ));
  /*# generated.vhdl:5189:9 */
  assign n625 = p[1:0]; // extract
  /*# generated.vhdl:5189:9 */
  assign n626 = p[3:2]; // extract
  /*# generated.vhdl:5189:9 */
  assign n627 = p[4]; // extract
  /*# generated.vhdl:5194:31 */
  assign n628 = mmuo[31]; // extract
  /*# generated.vhdl:5211:31 */
  assign n632 = mmuo[19]; // extract
  /*# generated.vhdl:5203:41 */
  assign n633 = mmio[98:96]; // extract
  /*# generated.vhdl:5204:40 */
  assign n634 = mmio[95:88]; // extract
  /*# generated.vhdl:5205:31 */
  assign n635 = mmio[87:80]; // extract
  /*# generated.vhdl:5256:13 */
  mmiobankif_Brtl_cc92828180ac9519547c9760317e014c3142fa1f mmiob (
    .clk(clk),
    .rst(rst),
    .rw(mmmc),
    .addr(mmma),
    .mmmi(mmmi),
    .mm_i(mmii),
    .mmui(mmui),
    .mmapa(mmapa),
    .mmbpa(mmbpa),
    .mmmo(mmmo),
    .mm_o(mmio),
    .mmuo(mmuo),
    .mmapo(mmapo),
    .mmbpo(mmbpo));
  /*# generated.vhdl:5278:49 */
  assign n673 = mmoi[255:248]; // extract
  /*# generated.vhdl:5279:49 */
  assign n674 = muoi[0]; // extract
  /*# generated.vhdl:5278:49 */
  assign n675 = mmoi[247:240]; // extract
  /*# generated.vhdl:5279:49 */
  assign n676 = muoi[1]; // extract
  /*# generated.vhdl:5278:49 */
  assign n677 = mmoi[239:232]; // extract
  /*# generated.vhdl:5279:49 */
  assign n678 = muoi[2]; // extract
  /*# generated.vhdl:5278:49 */
  assign n679 = mmoi[231:224]; // extract
  /*# generated.vhdl:5279:49 */
  assign n680 = muoi[3]; // extract
  /*# generated.vhdl:5278:49 */
  assign n681 = mmoi[223:216]; // extract
  /*# generated.vhdl:5279:49 */
  assign n682 = muoi[4]; // extract
  /*# generated.vhdl:5278:49 */
  assign n683 = mmoi[215:208]; // extract
  /*# generated.vhdl:5279:49 */
  assign n684 = muoi[5]; // extract
  /*# generated.vhdl:5283:49 */
  assign n685 = mmio[191:184]; // extract
  /*# generated.vhdl:5284:49 */
  assign n686 = mmuo[8]; // extract
  /*# generated.vhdl:5283:49 */
  assign n687 = mmio[183:176]; // extract
  /*# generated.vhdl:5284:49 */
  assign n688 = mmuo[9]; // extract
  /*# generated.vhdl:5283:49 */
  assign n689 = mmio[175:168]; // extract
  /*# generated.vhdl:5284:49 */
  assign n690 = mmuo[10]; // extract
  /*# generated.vhdl:5283:49 */
  assign n691 = mmio[167:160]; // extract
  /*# generated.vhdl:5284:49 */
  assign n692 = mmuo[11]; // extract
  /*# generated.vhdl:5283:49 */
  assign n693 = mmio[159:152]; // extract
  /*# generated.vhdl:5284:49 */
  assign n694 = mmuo[12]; // extract
  /*# generated.vhdl:5283:49 */
  assign n695 = mmio[151:144]; // extract
  /*# generated.vhdl:5284:49 */
  assign n696 = mmuo[13]; // extract
  /*# generated.vhdl:5288:39 */
  assign n697 = mmio[127:120]; // extract
  /*# generated.vhdl:5289:39 */
  assign n698 = mmuo[16]; // extract
  /*# generated.vhdl:5290:39 */
  assign n699 = mmio[119:112]; // extract
  /*# generated.vhdl:5291:39 */
  assign n700 = mmuo[17]; // extract
  /*# generated.vhdl:5293:39 */
  assign n701 = mmoi[111:104]; // extract
  /*# generated.vhdl:5294:39 */
  assign n702 = muoi[18]; // extract
  /*# generated.vhdl:5298:46 */
  assign n703 = mmio[143:136]; // extract
  /*# generated.vhdl:5299:46 */
  assign n704 = mmuo[14]; // extract
  /*# generated.vhdl:5298:46 */
  assign n705 = mmio[135:128]; // extract
  /*# generated.vhdl:5299:46 */
  assign n706 = mmuo[15]; // extract
  /*# generated.vhdl:5298:46 */
  assign n707 = mmio[71:64]; // extract
  /*# generated.vhdl:5299:46 */
  assign n708 = mmuo[23]; // extract
  /*# generated.vhdl:5302:39 */
  assign n709 = mmio[207:200]; // extract
  /*# generated.vhdl:5303:39 */
  assign n710 = mmuo[6]; // extract
  /*# generated.vhdl:5305:39 */
  assign n711 = mmoi[199:192]; // extract
  /*# generated.vhdl:5306:39 */
  assign n712 = muoi[7]; // extract
  /*# generated.vhdl:5307:39 */
  assign n713 = mmuo[7]; // extract
  /*# generated.vhdl:5310:39 */
  assign n714 = mmio[23:16]; // extract
  /*# generated.vhdl:5311:39 */
  assign n715 = mmuo[29]; // extract
  /*# generated.vhdl:5314:38 */
  assign n716 = mmoi[15:10]; // extract
  /*# generated.vhdl:5315:39 */
  assign n717 = muoi[30]; // extract
  /*# generated.vhdl:5315:50 */
  assign n718 = n717 | enu;
  /*# generated.vhdl:5318:13 */
  booleanoperationsengine_Brtl boolean_mmm (
    .clk(clk),
    .rst(rst),
    .mmmu(n719),
    .mmmx(n721),
    .mmma(n722),
    .mmmb(n723),
    .mmsu(\boolean_mmm.mmsu ),
    .mmmq(\boolean_mmm.mmmq ));
  /*# generated.vhdl:5322:33 */
  assign n719 = mmuo[24]; // extract
  /*# generated.vhdl:5324:33 */
  assign n721 = mmio[63:56]; // extract
  /*# generated.vhdl:5325:33 */
  assign n722 = mmio[55:48]; // extract
  /*# generated.vhdl:5326:33 */
  assign n723 = mmio[47:40]; // extract
  /*# generated.vhdl:5335:9 */
  addressresolutionif_Brtl arif (
    .clk(clk),
    .rst(arif_rst),
    .en(arif_en),
    .din_a(rp_dout_a),
    .din_b(rp_dout_b),
    .\ins_i[depth0] (n728),
    .\ins_i[depth1] (n729),
    .\ins_i[cmd] (n730),
    .\ins_i[param0] (n731),
    .\ins_i[param1] (n732),
    .flag(flag),
    .addr_a(rp_addr_a),
    .addr_b(rp_addr_b),
    .\ins_o[depth0] (\arif.ins_o[depth0] ),
    .\ins_o[depth1] (\arif.ins_o[depth1] ),
    .\ins_o[cmd] (\arif.ins_o[cmd] ),
    .\ins_o[param0] (\arif.ins_o[param0] ),
    .\ins_o[param1] (\arif.ins_o[param1] ));
  /*# generated.vhdl:5335:9 */
  assign n728 = ins_o[1:0]; // extract
  /*# generated.vhdl:5335:9 */
  assign n729 = ins_o[3:2]; // extract
  /*# generated.vhdl:5335:9 */
  assign n730 = ins_o[7:4]; // extract
  /*# generated.vhdl:5335:9 */
  assign n731 = ins_o[15:8]; // extract
  /*# generated.vhdl:5335:9 */
  assign n732 = ins_o[23:16]; // extract
  /*# generated.vhdl:5335:9 */
  assign n733 = {\arif.ins_o[param1] , \arif.ins_o[param0] , \arif.ins_o[cmd] , \arif.ins_o[depth1] , \arif.ins_o[depth0] };
  /*# generated.vhdl:5350:9 */
  serialinstructionif_Brtl smif (
    .clk(clk),
    .rst(rst),
    .dmi(dmi),
    .pre(sif_pre),
    .sta(advf),
    .cpc(pc_out),
    .doe(\smif.doe ),
    .dmo(\smif.dmo ),
    .\ins[depth0] (\smif.ins[depth0] ),
    .\ins[depth1] (\smif.ins[depth1] ),
    .\ins[cmd] (\smif.ins[cmd] ),
    .\ins[param0] (\smif.ins[param0] ),
    .\ins[param1] (\smif.ins[param1] ));
  /*# generated.vhdl:5350:9 */
  assign n737 = {\smif.ins[param1] , \smif.ins[param0] , \smif.ins[cmd] , \smif.ins[depth1] , \smif.ins[depth0] };
  /*# generated.vhdl:5364:9 */
  programcounterif_Brtl pcif (
    .clk(clk),
    .rst(rst),
    .cmd(pc_cmd),
    .ovr(pc_ovr),
    .pc(pc_out));
  /*# generated.vhdl:5373:9 */
  executionunit_Brtl exu (
    .clk(clk),
    .rst(rst),
    .en(exu_en),
    .reg_dout(rm_o),
    .\ins_i[depth0] (n745),
    .\ins_i[depth1] (n746),
    .\ins_i[cmd] (n747),
    .\ins_i[param0] (n748),
    .\ins_i[param1] (n749),
    .pc_cmd(pc_cmd),
    .pc_ovr(pc_ovr),
    .reg_cmd(rm_cmd),
    .reg_addr(rm_addr),
    .reg_din(rm_i));
  /*# generated.vhdl:5373:9 */
  assign n745 = arif_ins_o[1:0]; // extract
  /*# generated.vhdl:5373:9 */
  assign n746 = arif_ins_o[3:2]; // extract
  /*# generated.vhdl:5373:9 */
  assign n747 = arif_ins_o[7:4]; // extract
  /*# generated.vhdl:5373:9 */
  assign n748 = arif_ins_o[15:8]; // extract
  /*# generated.vhdl:5373:9 */
  assign n749 = arif_ins_o[23:16]; // extract
  /*# generated.vhdl:5391:25 */
  assign n751 = adva | pa;
  /*# generated.vhdl:5392:25 */
  assign n752 = rst | enre;
  /*# generated.vhdl:5396:21 */
  assign n753 = |(pc_cmd);
  /*# generated.vhdl:5396:32 */
  assign n754 = n753 | adve;
  /*# generated.vhdl:5110:16 */
  assign n761 = {n673, n675, n677, n679, n681, n683, 8'bZ, n711, 80'bZ, n701, 24'bZ, \regb.mmso , 32'bZ, \boolean_mmm.mmmq , 16'bZ, n716, \o_dff.o , 8'bZ};
  /*# generated.vhdl:5112:16 */
  assign n768 = {1'bZ, n718, 2'bZ, \boolean_mmm.mmsu , 4'bZ, \regb.mmsu , 3'bZ, n702, 10'bZ, n712, 1'bZ, n684, n682, n680, n678, n676, n674};
  /*# generated.vhdl:5017:13 */
  assign n774 = {48'bZ, n709, 8'bZ, n685, n687, n689, n691, n693, n695, n703, n705, n697, n699, 40'bZ, n707, 40'bZ, n714, 16'bZ};
  /*# generated.vhdl:5019:13 */
  assign n779 = {2'bZ, n715, 5'bZ, n708, 5'bZ, n700, n698, n706, n704, n696, n694, n692, n690, n688, n686, n713, n710, 6'bZ};
endmodule

module uartifmuxif_Brtl
  (input  sel,
   input  rx_av,
   input  [7:0] rx_o,
   output rx_ack,
   output tx_en,
   output [7:0] tx_i,
   input  tx_fin,
   input  tx_rdy,
   output rx_0_av,
   output [7:0] rx_0_o,
   input  rx_0_ack,
   input  tx_0_en,
   input  [7:0] tx_0_i,
   output tx_0_fin,
   output tx_0_rdy,
   output rx_1_av,
   output [7:0] rx_1_o,
   input  rx_1_ack,
   input  tx_1_en,
   input  [7:0] tx_1_i,
   output tx_1_fin,
   output tx_1_rdy);
  wire n542;
  wire n543;
  wire [7:0] n544;
  wire n546;
  wire [7:0] n548;
  wire n550;
  wire n552;
  wire n554;
  wire [7:0] n556;
  wire n558;
  wire n560;
  assign rx_ack = n542; //(module output)
  assign tx_en = n543; //(module output)
  assign tx_i = n544; //(module output)
  assign rx_0_av = n546; //(module output)
  assign rx_0_o = n548; //(module output)
  assign tx_0_fin = n550; //(module output)
  assign tx_0_rdy = n552; //(module output)
  assign rx_1_av = n554; //(module output)
  assign rx_1_o = n556; //(module output)
  assign tx_1_fin = n558; //(module output)
  assign tx_1_rdy = n560; //(module output)
  /*# generated.vhdl:4533:9 */
  assign n542 = sel ? rx_1_ack : rx_0_ack;
  /*# generated.vhdl:4533:9 */
  assign n543 = sel ? tx_1_en : tx_0_en;
  /*# generated.vhdl:4533:9 */
  assign n544 = sel ? tx_1_i : tx_0_i;
  /*# generated.vhdl:4533:9 */
  assign n546 = sel ? 1'b0 : rx_av;
  /*# generated.vhdl:4533:9 */
  assign n548 = sel ? 8'b00000000 : rx_o;
  /*# generated.vhdl:4533:9 */
  assign n550 = sel ? 1'b0 : tx_fin;
  /*# generated.vhdl:4533:9 */
  assign n552 = sel ? 1'b0 : tx_rdy;
  /*# generated.vhdl:4533:9 */
  assign n554 = sel ? rx_av : 1'b0;
  /*# generated.vhdl:4533:9 */
  assign n556 = sel ? rx_o : 8'b00000000;
  /*# generated.vhdl:4533:9 */
  assign n558 = sel ? tx_fin : 1'b0;
  /*# generated.vhdl:4533:9 */
  assign n560 = sel ? tx_rdy : 1'b0;
endmodule

module uartif_Brtl
  (input  clk,
   input  rst,
   input  [23:0] ticks,
   input  rx,
   output tx,
   output rx_av,
   output [7:0] rx_o,
   input  rx_ack,
   input  tx_en,
   input  [7:0] tx_i,
   output tx_fin,
   output tx_rdy);
  wire \txif.tx ;
  wire \txif.rdy ;
  wire \txif.fin ;
  wire \rxif.av ;
  wire [7:0] \rxif.o ;
  assign tx = \txif.tx ; //(module output)
  assign rx_av = \rxif.av ; //(module output)
  assign rx_o = \rxif.o ; //(module output)
  assign tx_fin = \txif.fin ; //(module output)
  assign tx_rdy = \txif.rdy ; //(module output)
  /*# generated.vhdl:1739:5 */
  uarttxif_Brtl txif (
    .clk(clk),
    .rst(rst),
    .ticks(ticks),
    .en(tx_en),
    .i(tx_i),
    .tx(\txif.tx ),
    .rdy(\txif.rdy ),
    .fin(\txif.fin ));
  /*# generated.vhdl:1750:5 */
  uartrxif_Brtl rxif (
    .clk(clk),
    .rst(rst),
    .ticks(ticks),
    .rx(rx),
    .ack(rx_ack),
    .av(\rxif.av ),
    .o(\rxif.o ));
endmodule

module registeruartif_Brtl
  (input  clk,
   input  rst,
   input  rx_av,
   input  [7:0] rx_o,
   output rx_ack,
   output tx_en,
   output [7:0] tx_i,
   input  tx_rdy,
   output [2:0] exc,
   output [7:0] exa,
   output [7:0] exi,
   input  [7:0] exo);
  wire [3:0] s;
  wire [3:0] sn;
  wire cmdv;
  wire cmd;
  wire cmdff;
  wire p;
  wire pff;
  wire [23:0] rxn;
  wire [23:0] rxff;
  wire [7:0] txn;
  wire [7:0] txff;
  wire [7:0] tmp;
  wire [7:0] tmff;
  wire n366;
  wire [3:0] n368;
  wire n371;
  wire [3:0] n373;
  wire n376;
  wire [3:0] n378;
  wire n381;
  wire [3:0] n383;
  wire n386;
  wire [3:0] n388;
  wire n391;
  wire n393;
  wire [3:0] n395;
  wire n398;
  wire n400;
  wire [3:0] n402;
  wire n405;
  wire n407;
  wire [10:0] n408;
  reg [3:0] n413;
  wire n417;
  wire n419;
  wire [4:0] n420;
  wire n422;
  wire [1:0] n423;
  wire n424;
  wire n425;
  wire n428;
  wire n429;
  wire n430;
  wire n432;
  wire n434;
  wire n436;
  wire n438;
  wire n440;
  wire n441;
  wire n442;
  wire [2:0] n443;
  wire [7:0] n444;
  wire [2:0] n445;
  wire [7:0] n446;
  wire [7:0] n447;
  wire [2:0] n448;
  wire [7:0] n449;
  wire [7:0] n451;
  wire [7:0] n452;
  wire n454;
  wire n455;
  wire n456;
  wire [7:0] n457;
  wire [7:0] n458;
  wire n460;
  wire n462;
  wire n464;
  wire [10:0] n465;
  reg n470;
  reg n474;
  reg [7:0] n477;
  reg [2:0] n480;
  reg [7:0] n483;
  reg [7:0] n486;
  reg n489;
  reg n492;
  reg n496;
  wire [7:0] n498;
  reg [7:0] n499;
  wire [7:0] n501;
  reg [7:0] n502;
  wire [7:0] n504;
  reg [7:0] n505;
  reg [7:0] n509;
  reg [7:0] n511;
  wire [23:0] n513;
  reg [3:0] n514;
  reg n515;
  reg n516;
  reg [23:0] n517;
  reg [7:0] n518;
  reg [7:0] n519;
  assign rx_ack = n470; //(module output)
  assign tx_en = n474; //(module output)
  assign tx_i = n477; //(module output)
  assign exc = n480; //(module output)
  assign exa = n483; //(module output)
  assign exi = n486; //(module output)
  /*# generated.vhdl:4671:16 */
  assign s = n514; // (signal)
  /*# generated.vhdl:4671:19 */
  assign sn = n413; // (signal)
  /*# generated.vhdl:4674:16 */
  assign cmdv = n489; // (signal)
  /*# generated.vhdl:4675:16 */
  assign cmd = n492; // (signal)
  /*# generated.vhdl:4675:21 */
  assign cmdff = n515; // (signal)
  /*# generated.vhdl:4676:16 */
  assign p = n496; // (signal)
  /*# generated.vhdl:4676:19 */
  assign pff = n516; // (signal)
  /*# generated.vhdl:4679:16 */
  assign rxn = n513; // (signal)
  /*# generated.vhdl:4679:21 */
  assign rxff = n517; // (signal)
  /*# generated.vhdl:4680:16 */
  assign txn = n509; // (signal)
  /*# generated.vhdl:4680:21 */
  assign txff = n518; // (signal)
  /*# generated.vhdl:4681:16 */
  assign tmp = n511; // (signal)
  /*# generated.vhdl:4681:21 */
  assign tmff = n519; // (signal)
  /*# generated.vhdl:4708:17 */
  assign n366 = s == 4'b0000;
  /*# generated.vhdl:4709:38 */
  assign n368 = rx_av ? 4'b0010 : 4'b0001;
  /*# generated.vhdl:4709:17 */
  assign n371 = s == 4'b0001;
  /*# generated.vhdl:4710:38 */
  assign n373 = cmdv ? 4'b0011 : 4'b0000;
  /*# generated.vhdl:4710:17 */
  assign n376 = s == 4'b0010;
  /*# generated.vhdl:4711:38 */
  assign n378 = rx_av ? 4'b0100 : 4'b0011;
  /*# generated.vhdl:4711:17 */
  assign n381 = s == 4'b0011;
  /*# generated.vhdl:4712:38 */
  assign n383 = cmdff ? 4'b0101 : 4'b0111;
  /*# generated.vhdl:4712:17 */
  assign n386 = s == 4'b0100;
  /*# generated.vhdl:4713:38 */
  assign n388 = rx_av ? 4'b0110 : 4'b0101;
  /*# generated.vhdl:4713:17 */
  assign n391 = s == 4'b0101;
  /*# generated.vhdl:4714:17 */
  assign n393 = s == 4'b0110;
  /*# generated.vhdl:4715:38 */
  assign n395 = pff ? 4'b1000 : 4'b0111;
  /*# generated.vhdl:4715:17 */
  assign n398 = s == 4'b0111;
  /*# generated.vhdl:4716:17 */
  assign n400 = s == 4'b1000;
  /*# generated.vhdl:4717:38 */
  assign n402 = tx_rdy ? 4'b1010 : 4'b1001;
  /*# generated.vhdl:4717:17 */
  assign n405 = s == 4'b1001;
  /*# generated.vhdl:4718:17 */
  assign n407 = s == 4'b1010;
  /*# generated.vhdl:4707:13 */
  assign n408 = {n407, n405, n400, n398, n393, n391, n386, n381, n376, n371, n366};
  /*# generated.vhdl:4707:13 */
  always @*
    case (n408)
      11'b10000000000: n413 = 4'b0000;
      11'b01000000000: n413 = n402;
      11'b00100000000: n413 = 4'b1001;
      11'b00010000000: n413 = n395;
      11'b00001000000: n413 = 4'b0111;
      11'b00000100000: n413 = n388;
      11'b00000010000: n413 = n383;
      11'b00000001000: n413 = n378;
      11'b00000000100: n413 = n373;
      11'b00000000010: n413 = n368;
      11'b00000000001: n413 = 4'b0001;
      default: n413 = s;
    endcase
  /*# generated.vhdl:4743:17 */
  assign n417 = s == 4'b0000;
  /*# generated.vhdl:4749:17 */
  assign n419 = s == 4'b0001;
  /*# generated.vhdl:4754:42 */
  assign n420 = rx_o[7:3]; // extract
  /*# generated.vhdl:4754:59 */
  assign n422 = n420 == 5'b01011;
  /*# generated.vhdl:4754:82 */
  assign n423 = rx_o[1:0]; // extract
  /*# generated.vhdl:4754:74 */
  assign n424 = ^(n423);
  /*# generated.vhdl:4754:69 */
  assign n425 = n424 & n422;
  /*# generated.vhdl:4754:21 */
  assign n428 = n425 ? 1'b1 : 1'b0;
  /*# generated.vhdl:4755:32 */
  assign n429 = rx_o[0]; // extract
  /*# generated.vhdl:4755:21 */
  assign n430 = cmdv ? n429 : cmdff;
  /*# generated.vhdl:4750:17 */
  assign n432 = s == 4'b0010;
  /*# generated.vhdl:4756:17 */
  assign n434 = s == 4'b0011;
  /*# generated.vhdl:4757:17 */
  assign n436 = s == 4'b0100;
  /*# generated.vhdl:4761:17 */
  assign n438 = s == 4'b0101;
  /*# generated.vhdl:4762:17 */
  assign n440 = s == 4'b0110;
  /*# generated.vhdl:4768:31 */
  assign n441 = rxff[16]; // extract
  /*# generated.vhdl:4768:35 */
  assign n442 = ~n441;
  /*# generated.vhdl:4769:39 */
  assign n443 = rxff[18:16]; // extract
  /*# generated.vhdl:4770:45 */
  assign n444 = rxff[15:8]; // extract
  /*# generated.vhdl:4773:39 */
  assign n445 = rxff[18:16]; // extract
  /*# generated.vhdl:4774:45 */
  assign n446 = rxff[15:8]; // extract
  /*# generated.vhdl:4775:36 */
  assign n447 = rxff[7:0]; // extract
  /*# generated.vhdl:4768:21 */
  assign n448 = n442 ? n443 : n445;
  /*# generated.vhdl:4768:21 */
  assign n449 = n442 ? n444 : n446;
  /*# generated.vhdl:4768:21 */
  assign n451 = n442 ? 8'b00000000 : n447;
  /*# generated.vhdl:4768:21 */
  assign n452 = n442 ? exo : tmff;
  /*# generated.vhdl:4766:17 */
  assign n454 = s == 4'b0111;
  /*# generated.vhdl:4779:31 */
  assign n455 = rxff[16]; // extract
  /*# generated.vhdl:4779:35 */
  assign n456 = ~n455;
  /*# generated.vhdl:4782:36 */
  assign n457 = rxff[7:0]; // extract
  /*# generated.vhdl:4779:21 */
  assign n458 = n456 ? tmff : n457;
  /*# generated.vhdl:4777:17 */
  assign n460 = s == 4'b1000;
  /*# generated.vhdl:4784:17 */
  assign n462 = s == 4'b1001;
  /*# generated.vhdl:4785:17 */
  assign n464 = s == 4'b1010;
  /*# generated.vhdl:4742:13 */
  assign n465 = {n464, n462, n460, n454, n440, n438, n436, n434, n432, n419, n417};
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n470 = 1'b0;
      11'b01000000000: n470 = 1'b0;
      11'b00100000000: n470 = 1'b0;
      11'b00010000000: n470 = 1'b0;
      11'b00001000000: n470 = 1'b1;
      11'b00000100000: n470 = 1'b0;
      11'b00000010000: n470 = 1'b1;
      11'b00000001000: n470 = 1'b0;
      11'b00000000100: n470 = 1'b1;
      11'b00000000010: n470 = 1'b0;
      11'b00000000001: n470 = 1'b0;
      default: n470 = 1'b0;
    endcase
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n474 = 1'b1;
      11'b01000000000: n474 = 1'b0;
      11'b00100000000: n474 = 1'b0;
      11'b00010000000: n474 = 1'b0;
      11'b00001000000: n474 = 1'b0;
      11'b00000100000: n474 = 1'b0;
      11'b00000010000: n474 = 1'b0;
      11'b00000001000: n474 = 1'b0;
      11'b00000000100: n474 = 1'b0;
      11'b00000000010: n474 = 1'b0;
      11'b00000000001: n474 = 1'b0;
      default: n474 = 1'b0;
    endcase
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n477 = txff;
      11'b01000000000: n477 = 8'b00000000;
      11'b00100000000: n477 = 8'b00000000;
      11'b00010000000: n477 = 8'b00000000;
      11'b00001000000: n477 = 8'b00000000;
      11'b00000100000: n477 = 8'b00000000;
      11'b00000010000: n477 = 8'b00000000;
      11'b00000001000: n477 = 8'b00000000;
      11'b00000000100: n477 = 8'b00000000;
      11'b00000000010: n477 = 8'b00000000;
      11'b00000000001: n477 = 8'b00000000;
      default: n477 = 8'b00000000;
    endcase
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n480 = 3'b000;
      11'b01000000000: n480 = 3'b000;
      11'b00100000000: n480 = 3'b000;
      11'b00010000000: n480 = n448;
      11'b00001000000: n480 = 3'b000;
      11'b00000100000: n480 = 3'b000;
      11'b00000010000: n480 = 3'b000;
      11'b00000001000: n480 = 3'b000;
      11'b00000000100: n480 = 3'b000;
      11'b00000000010: n480 = 3'b000;
      11'b00000000001: n480 = 3'b000;
      default: n480 = 3'b000;
    endcase
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n483 = 8'b00000000;
      11'b01000000000: n483 = 8'b00000000;
      11'b00100000000: n483 = 8'b00000000;
      11'b00010000000: n483 = n449;
      11'b00001000000: n483 = 8'b00000000;
      11'b00000100000: n483 = 8'b00000000;
      11'b00000010000: n483 = 8'b00000000;
      11'b00000001000: n483 = 8'b00000000;
      11'b00000000100: n483 = 8'b00000000;
      11'b00000000010: n483 = 8'b00000000;
      11'b00000000001: n483 = 8'b00000000;
      default: n483 = 8'b00000000;
    endcase
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n486 = 8'b00000000;
      11'b01000000000: n486 = 8'b00000000;
      11'b00100000000: n486 = 8'b00000000;
      11'b00010000000: n486 = n451;
      11'b00001000000: n486 = 8'b00000000;
      11'b00000100000: n486 = 8'b00000000;
      11'b00000010000: n486 = 8'b00000000;
      11'b00000001000: n486 = 8'b00000000;
      11'b00000000100: n486 = 8'b00000000;
      11'b00000000010: n486 = 8'b00000000;
      11'b00000000001: n486 = 8'b00000000;
      default: n486 = 8'b00000000;
    endcase
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n489 = 1'b0;
      11'b01000000000: n489 = 1'b0;
      11'b00100000000: n489 = 1'b0;
      11'b00010000000: n489 = 1'b0;
      11'b00001000000: n489 = 1'b0;
      11'b00000100000: n489 = 1'b0;
      11'b00000010000: n489 = 1'b0;
      11'b00000001000: n489 = 1'b0;
      11'b00000000100: n489 = n428;
      11'b00000000010: n489 = 1'b0;
      11'b00000000001: n489 = 1'b0;
      default: n489 = 1'b0;
    endcase
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n492 = cmdff;
      11'b01000000000: n492 = cmdff;
      11'b00100000000: n492 = cmdff;
      11'b00010000000: n492 = cmdff;
      11'b00001000000: n492 = cmdff;
      11'b00000100000: n492 = cmdff;
      11'b00000010000: n492 = cmdff;
      11'b00000001000: n492 = cmdff;
      11'b00000000100: n492 = n430;
      11'b00000000010: n492 = cmdff;
      11'b00000000001: n492 = 1'b0;
      default: n492 = cmdff;
    endcase
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n496 = pff;
      11'b01000000000: n496 = pff;
      11'b00100000000: n496 = 1'b0;
      11'b00010000000: n496 = 1'b1;
      11'b00001000000: n496 = pff;
      11'b00000100000: n496 = pff;
      11'b00000010000: n496 = pff;
      11'b00000001000: n496 = pff;
      11'b00000000100: n496 = pff;
      11'b00000000010: n496 = pff;
      11'b00000000001: n496 = 1'b0;
      default: n496 = pff;
    endcase
  /*# generated.vhdl:4679:16 */
  assign n498 = rxff[7:0]; // extract
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n499 = n498;
      11'b01000000000: n499 = n498;
      11'b00100000000: n499 = n498;
      11'b00010000000: n499 = n498;
      11'b00001000000: n499 = rx_o;
      11'b00000100000: n499 = n498;
      11'b00000010000: n499 = n498;
      11'b00000001000: n499 = n498;
      11'b00000000100: n499 = n498;
      11'b00000000010: n499 = n498;
      11'b00000000001: n499 = 8'b00000000;
      default: n499 = n498;
    endcase
  /*# generated.vhdl:4679:16 */
  assign n501 = rxff[15:8]; // extract
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n502 = n501;
      11'b01000000000: n502 = n501;
      11'b00100000000: n502 = n501;
      11'b00010000000: n502 = n501;
      11'b00001000000: n502 = n501;
      11'b00000100000: n502 = n501;
      11'b00000010000: n502 = rx_o;
      11'b00000001000: n502 = n501;
      11'b00000000100: n502 = n501;
      11'b00000000010: n502 = n501;
      11'b00000000001: n502 = 8'b00000000;
      default: n502 = n501;
    endcase
  /*# generated.vhdl:4679:16 */
  assign n504 = rxff[23:16]; // extract
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n505 = n504;
      11'b01000000000: n505 = n504;
      11'b00100000000: n505 = n504;
      11'b00010000000: n505 = n504;
      11'b00001000000: n505 = n504;
      11'b00000100000: n505 = n504;
      11'b00000010000: n505 = n504;
      11'b00000001000: n505 = n504;
      11'b00000000100: n505 = rx_o;
      11'b00000000010: n505 = n504;
      11'b00000000001: n505 = 8'b00000000;
      default: n505 = n504;
    endcase
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n509 = txff;
      11'b01000000000: n509 = txff;
      11'b00100000000: n509 = n458;
      11'b00010000000: n509 = txff;
      11'b00001000000: n509 = txff;
      11'b00000100000: n509 = txff;
      11'b00000010000: n509 = txff;
      11'b00000001000: n509 = txff;
      11'b00000000100: n509 = txff;
      11'b00000000010: n509 = txff;
      11'b00000000001: n509 = 8'b00000000;
      default: n509 = txff;
    endcase
  /*# generated.vhdl:4742:13 */
  always @*
    case (n465)
      11'b10000000000: n511 = tmff;
      11'b01000000000: n511 = tmff;
      11'b00100000000: n511 = tmff;
      11'b00010000000: n511 = n452;
      11'b00001000000: n511 = tmff;
      11'b00000100000: n511 = tmff;
      11'b00000010000: n511 = tmff;
      11'b00000001000: n511 = tmff;
      11'b00000000100: n511 = tmff;
      11'b00000000010: n511 = tmff;
      11'b00000000001: n511 = 8'b00000000;
      default: n511 = tmff;
    endcase
  /*# generated.vhdl:4679:16 */
  assign n513 = {n505, n502, n499};
  /*# generated.vhdl:4694:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n514 <= 4'b0000;
    else
      n514 <= sn;
  /*# generated.vhdl:4694:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n515 <= 1'b0;
    else
      n515 <= cmd;
  /*# generated.vhdl:4694:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n516 <= 1'b0;
    else
      n516 <= p;
  /*# generated.vhdl:4694:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n517 <= 24'b000000000000000000000000;
    else
      n517 <= rxn;
  /*# generated.vhdl:4694:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n518 <= 8'b00000000;
    else
      n518 <= txn;
  /*# generated.vhdl:4694:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n519 <= 8'b00000000;
    else
      n519 <= tmp;
endmodule

module sync2_Bbhv
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg meta;
  reg sync;
  reg n335;
  reg n336;
  assign o = sync; //(module output)
  /*# generated.vhdl:945:16 */
  always @*
    meta = n335; // (isignal)
  initial
    meta = 1'b0;
  /*# generated.vhdl:946:16 */
  always @*
    sync = n336; // (isignal)
  initial
    sync = 1'b0;
  /*# generated.vhdl:953:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n335 <= 1'b0;
    else
      n335 <= i;
  /*# generated.vhdl:953:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n336 <= 1'b0;
    else
      n336 <= meta;
endmodule

module t3handshakeif_Brtl
  (input  clk,
   input  rst,
   input  [7:0] ma,
   input  [7:0] mb,
   input  mp,
   output [7:0] mq,
   output mu,
   output [7:0] sx,
   output [7:0] sa,
   output [7:0] sb,
   input  [7:0] sq,
   output mh,
   input  sh);
  wire [1:0] m_s;
  wire [1:0] msn;
  wire [2:0] ss;
  wire [2:0] ssn;
  wire [7:0] ia;
  wire [7:0] iaff;
  wire [7:0] ib;
  wire [7:0] ibff;
  wire [7:0] iq;
  wire [7:0] iqff;
  wire mhs;
  wire mhm;
  wire n218;
  wire [1:0] n220;
  wire n223;
  wire [1:0] n225;
  wire n228;
  wire [2:0] n229;
  reg [1:0] n231;
  wire n235;
  wire n237;
  wire n239;
  wire [2:0] n240;
  reg [7:0] n242;
  reg [7:0] n245;
  reg [7:0] n248;
  reg [7:0] n250;
  reg n253;
  localparam [7:0] n256 = 8'b00000000;
  wire n268;
  wire [2:0] n270;
  wire n273;
  wire n275;
  wire n277;
  wire [2:0] n278;
  wire n281;
  wire n283;
  wire [4:0] n284;
  reg [2:0] n288;
  wire n292;
  wire n294;
  wire n296;
  wire n298;
  wire n300;
  wire [4:0] n301;
  reg [7:0] n303;
  reg n307;
  reg [7:0] n310;
  reg n313;
  wire n316;
  reg [1:0] n317;
  reg [2:0] n318;
  reg [7:0] n319;
  reg [7:0] n320;
  reg [7:0] n321;
  assign mq = n303; //(module output)
  assign mu = n307; //(module output)
  assign sx = n256; //(module output)
  assign sa = n242; //(module output)
  assign sb = n245; //(module output)
  assign mh = n316; //(module output)
  /*# generated.vhdl:3939:16 */
  assign m_s = n317; // (signal)
  /*# generated.vhdl:3939:21 */
  assign msn = n231; // (signal)
  /*# generated.vhdl:3941:16 */
  assign ss = n318; // (signal)
  /*# generated.vhdl:3941:20 */
  assign ssn = n288; // (signal)
  /*# generated.vhdl:3944:16 */
  assign ia = n248; // (signal)
  /*# generated.vhdl:3944:20 */
  assign iaff = n319; // (signal)
  /*# generated.vhdl:3945:16 */
  assign ib = n250; // (signal)
  /*# generated.vhdl:3945:20 */
  assign ibff = n320; // (signal)
  /*# generated.vhdl:3946:16 */
  assign iq = n310; // (signal)
  /*# generated.vhdl:3946:20 */
  assign iqff = n321; // (signal)
  /*# generated.vhdl:3949:16 */
  assign mhs = n313; // (signal)
  /*# generated.vhdl:3949:21 */
  assign mhm = n253; // (signal)
  /*# generated.vhdl:3970:17 */
  assign n218 = m_s == 2'b00;
  /*# generated.vhdl:3971:40 */
  assign n220 = mp ? 2'b10 : 2'b01;
  /*# generated.vhdl:3971:17 */
  assign n223 = m_s == 2'b01;
  /*# generated.vhdl:3972:39 */
  assign n225 = sh ? 2'b00 : 2'b10;
  /*# generated.vhdl:3972:17 */
  assign n228 = m_s == 2'b10;
  /*# generated.vhdl:3969:13 */
  assign n229 = {n228, n223, n218};
  /*# generated.vhdl:3969:13 */
  always @*
    case (n229)
      3'b100: n231 = n225;
      3'b010: n231 = n220;
      3'b001: n231 = 2'b01;
      default: n231 = m_s;
    endcase
  /*# generated.vhdl:3988:17 */
  assign n235 = m_s == 2'b00;
  /*# generated.vhdl:3991:17 */
  assign n237 = m_s == 2'b01;
  /*# generated.vhdl:3994:17 */
  assign n239 = m_s == 2'b10;
  /*# generated.vhdl:3987:13 */
  assign n240 = {n239, n237, n235};
  /*# generated.vhdl:3987:13 */
  always @*
    case (n240)
      3'b100: n242 = iaff;
      3'b010: n242 = 8'b00000000;
      3'b001: n242 = 8'b00000000;
      default: n242 = 8'b00000000;
    endcase
  /*# generated.vhdl:3987:13 */
  always @*
    case (n240)
      3'b100: n245 = ibff;
      3'b010: n245 = 8'b00000000;
      3'b001: n245 = 8'b00000000;
      default: n245 = 8'b00000000;
    endcase
  /*# generated.vhdl:3987:13 */
  always @*
    case (n240)
      3'b100: n248 = iaff;
      3'b010: n248 = ma;
      3'b001: n248 = 8'b00000000;
      default: n248 = iaff;
    endcase
  /*# generated.vhdl:3987:13 */
  always @*
    case (n240)
      3'b100: n250 = ibff;
      3'b010: n250 = mb;
      3'b001: n250 = 8'b00000000;
      default: n250 = ibff;
    endcase
  /*# generated.vhdl:3987:13 */
  always @*
    case (n240)
      3'b100: n253 = 1'b1;
      3'b010: n253 = 1'b0;
      3'b001: n253 = 1'b0;
      default: n253 = 1'b0;
    endcase
  /*# generated.vhdl:4019:17 */
  assign n268 = ss == 3'b000;
  /*# generated.vhdl:4020:39 */
  assign n270 = sh ? 3'b010 : 3'b001;
  /*# generated.vhdl:4020:17 */
  assign n273 = ss == 3'b001;
  /*# generated.vhdl:4021:17 */
  assign n275 = ss == 3'b010;
  /*# generated.vhdl:4022:48 */
  assign n277 = ~sh;
  /*# generated.vhdl:4022:40 */
  assign n278 = n277 ? 3'b100 : 3'b011;
  /*# generated.vhdl:4022:17 */
  assign n281 = ss == 3'b011;
  /*# generated.vhdl:4023:17 */
  assign n283 = ss == 3'b100;
  /*# generated.vhdl:4018:13 */
  assign n284 = {n283, n281, n275, n273, n268};
  /*# generated.vhdl:4018:13 */
  always @*
    case (n284)
      5'b10000: n288 = 3'b000;
      5'b01000: n288 = n278;
      5'b00100: n288 = 3'b011;
      5'b00010: n288 = n270;
      5'b00001: n288 = 3'b001;
      default: n288 = ss;
    endcase
  /*# generated.vhdl:4037:17 */
  assign n292 = ss == 3'b000;
  /*# generated.vhdl:4039:17 */
  assign n294 = ss == 3'b001;
  /*# generated.vhdl:4040:17 */
  assign n296 = ss == 3'b010;
  /*# generated.vhdl:4042:17 */
  assign n298 = ss == 3'b011;
  /*# generated.vhdl:4044:17 */
  assign n300 = ss == 3'b100;
  /*# generated.vhdl:4036:13 */
  assign n301 = {n300, n298, n296, n294, n292};
  /*# generated.vhdl:4036:13 */
  always @*
    case (n301)
      5'b10000: n303 = iqff;
      5'b01000: n303 = 8'b00000000;
      5'b00100: n303 = 8'b00000000;
      5'b00010: n303 = 8'b00000000;
      5'b00001: n303 = 8'b00000000;
      default: n303 = 8'b00000000;
    endcase
  /*# generated.vhdl:4036:13 */
  always @*
    case (n301)
      5'b10000: n307 = 1'b1;
      5'b01000: n307 = 1'b0;
      5'b00100: n307 = 1'b0;
      5'b00010: n307 = 1'b0;
      5'b00001: n307 = 1'b0;
      default: n307 = 1'b0;
    endcase
  /*# generated.vhdl:4036:13 */
  always @*
    case (n301)
      5'b10000: n310 = iqff;
      5'b01000: n310 = iqff;
      5'b00100: n310 = sq;
      5'b00010: n310 = iqff;
      5'b00001: n310 = 8'b00000000;
      default: n310 = iqff;
    endcase
  /*# generated.vhdl:4036:13 */
  always @*
    case (n301)
      5'b10000: n313 = 1'b0;
      5'b01000: n313 = 1'b1;
      5'b00100: n313 = 1'b0;
      5'b00010: n313 = 1'b0;
      5'b00001: n313 = 1'b0;
      default: n313 = 1'b0;
    endcase
  /*# generated.vhdl:4052:19 */
  assign n316 = mhm | mhs;
  /*# generated.vhdl:3959:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n317 <= 2'b00;
    else
      n317 <= msn;
  /*# generated.vhdl:4009:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n318 <= 3'b000;
    else
      n318 <= ssn;
  /*# generated.vhdl:3959:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n319 <= 8'b00000000;
    else
      n319 <= ia;
  /*# generated.vhdl:3959:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n320 <= 8'b00000000;
    else
      n320 <= ib;
  /*# generated.vhdl:4009:13 */
  always @(posedge clk or posedge rst)
    if (rst)
      n321 <= 8'b00000000;
    else
      n321 <= iq;
endmodule

module asic_harness_Brtl
  (input  clk,
   input  rst,
   input  en,
   output [1:0] o,
   output [7:0] doe,
   output [7:0] dmo,
   input  [7:0] dmi,
   output [5:0] gpsmi_o,
   input  [5:0] gpsmi_i,
   input  rx,
   output tx,
   output [7:0] t3_ma,
   output [7:0] t3_mb,
   input  [7:0] t3_mq,
   output t3_mp,
   input  t3_mu,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   input  [7:0] ms0o0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   input  [7:0] ms0o1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   input  [7:0] ms1o0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   input  [7:0] ms1o1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   input  [7:0] ss0o0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   input  [7:0] ss0o1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   input  [7:0] ss1o0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1,
   input  [7:0] ss1o1);
  wire ens;
  wire [2:0] exc;
  wire [7:0] exa;
  wire [7:0] exi;
  wire [7:0] exo;
  wire rx_av;
  wire [7:0] rx_o;
  wire rx_ack;
  wire tx_en;
  wire [7:0] tx_i;
  wire tx_fin;
  wire tx_rdy;
  wire rx_0_av;
  wire [7:0] rx_0_o;
  wire rx_0_ack;
  wire tx_0_en;
  wire [7:0] tx_0_i;
  wire tx_0_rdy;
  wire rx_1_av;
  wire [7:0] rx_1_o;
  wire rx_1_ack;
  wire tx_1_en;
  wire [7:0] tx_1_i;
  wire tx_1_fin;
  wire tx_1_rdy;
  wire [23:0] ticks;
  wire [1:0] uart_mmstp;
  wire uart_mustp;
  wire uart_mmmu;
  wire [7:0] uart_mmmo;
  wire uart_mmsu;
  wire [7:0] uart_mmmi;
  wire [23:0] uart_mmmc;
  wire uart_mmuc;
  wire [255:0] mmoi;
  wire [255:0] mmoo;
  wire [31:0] muoi;
  wire [31:0] muoo;
  wire \uartif.tx ;
  wire \i_uartmuxif.tx_0_fin ;
  wire [1:0] \i_toplevel.o ;
  wire [7:0] \i_toplevel.doe ;
  wire [7:0] \i_toplevel.dmo ;
  wire \i_toplevel.ms0w0 ;
  wire [6:0] \i_toplevel.ms0a0 ;
  wire [7:0] \i_toplevel.ms0i0 ;
  wire \i_toplevel.ms0w1 ;
  wire [6:0] \i_toplevel.ms0a1 ;
  wire [7:0] \i_toplevel.ms0i1 ;
  wire \i_toplevel.ms1w0 ;
  wire [6:0] \i_toplevel.ms1a0 ;
  wire [7:0] \i_toplevel.ms1i0 ;
  wire \i_toplevel.ms1w1 ;
  wire [6:0] \i_toplevel.ms1a1 ;
  wire [7:0] \i_toplevel.ms1i1 ;
  wire \i_toplevel.ss0w0 ;
  wire [6:0] \i_toplevel.ss0a0 ;
  wire [7:0] \i_toplevel.ss0i0 ;
  wire \i_toplevel.ss0w1 ;
  wire [6:0] \i_toplevel.ss0a1 ;
  wire [7:0] \i_toplevel.ss0i1 ;
  wire \i_toplevel.ss1w0 ;
  wire [6:0] \i_toplevel.ss1a0 ;
  wire [7:0] \i_toplevel.ss1i0 ;
  wire \i_toplevel.ss1w1 ;
  wire [6:0] \i_toplevel.ss1a1 ;
  wire [7:0] \i_toplevel.ss1i1 ;
  wire n167;
  wire [3:0] n169;
  wire [7:0] n171;
  wire [7:0] n172;
  wire n173;
  wire [7:0] n174;
  wire [7:0] n175;
  wire [7:0] n176;
  wire [9:0] n177;
  wire n178;
  wire [7:0] n179;
  wire [7:0] n180;
  wire n181;
  wire [47:0] \gpsmiif.gpsmi_mm_o ;
  wire [5:0] \gpsmiif.gpsmi_mm_n ;
  wire [5:0] \gpsmiif.gpsmi_o ;
  wire [47:0] n182;
  wire [5:0] n183;
  wire [23:0] n187;
  wire [255:0] n192;
  wire [31:0] n197;
  assign o = \i_toplevel.o ; //(module output)
  assign doe = \i_toplevel.doe ; //(module output)
  assign dmo = \i_toplevel.dmo ; //(module output)
  assign gpsmi_o = \gpsmiif.gpsmi_o ; //(module output)
  assign tx = \uartif.tx ; //(module output)
  assign t3_ma = n179; //(module output)
  assign t3_mb = n180; //(module output)
  assign t3_mp = n181; //(module output)
  assign ms0w0 = \i_toplevel.ms0w0 ; //(module output)
  assign ms0a0 = \i_toplevel.ms0a0 ; //(module output)
  assign ms0i0 = \i_toplevel.ms0i0 ; //(module output)
  assign ms0w1 = \i_toplevel.ms0w1 ; //(module output)
  assign ms0a1 = \i_toplevel.ms0a1 ; //(module output)
  assign ms0i1 = \i_toplevel.ms0i1 ; //(module output)
  assign ms1w0 = \i_toplevel.ms1w0 ; //(module output)
  assign ms1a0 = \i_toplevel.ms1a0 ; //(module output)
  assign ms1i0 = \i_toplevel.ms1i0 ; //(module output)
  assign ms1w1 = \i_toplevel.ms1w1 ; //(module output)
  assign ms1a1 = \i_toplevel.ms1a1 ; //(module output)
  assign ms1i1 = \i_toplevel.ms1i1 ; //(module output)
  assign ss0w0 = \i_toplevel.ss0w0 ; //(module output)
  assign ss0a0 = \i_toplevel.ss0a0 ; //(module output)
  assign ss0i0 = \i_toplevel.ss0i0 ; //(module output)
  assign ss0w1 = \i_toplevel.ss0w1 ; //(module output)
  assign ss0a1 = \i_toplevel.ss0a1 ; //(module output)
  assign ss0i1 = \i_toplevel.ss0i1 ; //(module output)
  assign ss1w0 = \i_toplevel.ss1w0 ; //(module output)
  assign ss1a0 = \i_toplevel.ss1a0 ; //(module output)
  assign ss1i0 = \i_toplevel.ss1i0 ; //(module output)
  assign ss1w1 = \i_toplevel.ss1w1 ; //(module output)
  assign ss1a1 = \i_toplevel.ss1a1 ; //(module output)
  assign ss1i1 = \i_toplevel.ss1i1 ; //(module output)
  /*# generated.vhdl:5527:16 */
  assign uart_mmmu = n173; // (signal)
  /*# generated.vhdl:5528:16 */
  assign uart_mmmo = n172; // (signal)
  /*# generated.vhdl:5531:16 */
  assign uart_mmmc = n187; // (signal)
  /*# generated.vhdl:5532:16 */
  assign uart_mmuc = n178; // (signal)
  /*# generated.vhdl:5535:16 */
  assign mmoi = n192; // (signal)
  /*# generated.vhdl:5537:16 */
  assign muoi = n197; // (signal)
  /*# generated.vhdl:5542:9 */
  sync2_Bbhv ensync (
    .clk(clk),
    .rst(rst),
    .i(en),
    .o(ens));
  /*# generated.vhdl:5551:9 */
  registeruartif_Brtl i_registeruartif (
    .clk(clk),
    .rst(rst),
    .rx_av(rx_0_av),
    .rx_o(rx_0_o),
    .tx_rdy(tx_0_rdy),
    .exo(exo),
    .rx_ack(rx_0_ack),
    .tx_en(tx_0_en),
    .tx_i(tx_0_i),
    .exc(exc),
    .exa(exa),
    .exi(exi));
  /*# generated.vhdl:5568:9 */
  uartif_Brtl uartif (
    .clk(clk),
    .rst(rst),
    .ticks(ticks),
    .rx(rx),
    .rx_ack(rx_ack),
    .tx_en(tx_en),
    .tx_i(tx_i),
    .tx(\uartif.tx ),
    .rx_av(rx_av),
    .rx_o(rx_o),
    .tx_fin(tx_fin),
    .tx_rdy(tx_rdy));
  /*# generated.vhdl:5584:9 */
  uartifmuxif_Brtl i_uartmuxif (
    .sel(ens),
    .rx_av(rx_av),
    .rx_o(rx_o),
    .tx_fin(tx_fin),
    .tx_rdy(tx_rdy),
    .rx_0_ack(rx_0_ack),
    .tx_0_en(tx_0_en),
    .tx_0_i(tx_0_i),
    .rx_1_ack(rx_1_ack),
    .tx_1_en(tx_1_en),
    .tx_1_i(tx_1_i),
    .rx_ack(rx_ack),
    .tx_en(tx_en),
    .tx_i(tx_i),
    .rx_0_av(rx_0_av),
    .rx_0_o(rx_0_o),
    .tx_0_fin(),
    .tx_0_rdy(tx_0_rdy),
    .rx_1_av(rx_1_av),
    .rx_1_o(rx_1_o),
    .tx_1_fin(tx_1_fin),
    .tx_1_rdy(tx_1_rdy));
  /*# generated.vhdl:5611:9 */
  toplevel_Brtl i_toplevel (
    .clk(clk),
    .rst(rst),
    .en(ens),
    .dmi(dmi),
    .exc(exc),
    .exa(exa),
    .exi(exi),
    .mmoi(mmoi),
    .muoi(muoi),
    .ms0o0(ms0o0),
    .ms0o1(ms0o1),
    .ms1o0(ms1o0),
    .ms1o1(ms1o1),
    .ss0o0(ss0o0),
    .ss0o1(ss0o1),
    .ss1o0(ss1o0),
    .ss1o1(ss1o1),
    .o(\i_toplevel.o ),
    .doe(\i_toplevel.doe ),
    .dmo(\i_toplevel.dmo ),
    .exo(exo),
    .mmoo(mmoo),
    .muoo(muoo),
    .ms0w0(\i_toplevel.ms0w0 ),
    .ms0a0(\i_toplevel.ms0a0 ),
    .ms0i0(\i_toplevel.ms0i0 ),
    .ms0w1(\i_toplevel.ms0w1 ),
    .ms0a1(\i_toplevel.ms0a1 ),
    .ms0i1(\i_toplevel.ms0i1 ),
    .ms1w0(\i_toplevel.ms1w0 ),
    .ms1a0(\i_toplevel.ms1a0 ),
    .ms1i0(\i_toplevel.ms1i0 ),
    .ms1w1(\i_toplevel.ms1w1 ),
    .ms1a1(\i_toplevel.ms1a1 ),
    .ms1i1(\i_toplevel.ms1i1 ),
    .ss0w0(\i_toplevel.ss0w0 ),
    .ss0a0(\i_toplevel.ss0a0 ),
    .ss0i0(\i_toplevel.ss0i0 ),
    .ss0w1(\i_toplevel.ss0w1 ),
    .ss0a1(\i_toplevel.ss0a1 ),
    .ss0i1(\i_toplevel.ss0i1 ),
    .ss1w0(\i_toplevel.ss1w0 ),
    .ss1a0(\i_toplevel.ss1a0 ),
    .ss1i0(\i_toplevel.ss1i0 ),
    .ss1w1(\i_toplevel.ss1w1 ),
    .ss1a1(\i_toplevel.ss1a1 ),
    .ss1i1(\i_toplevel.ss1i1 ));
  /*# generated.vhdl:5664:13 */
  mmuartif_Brtl mm_uart (
    .clk(clk),
    .rst(rst),
    .rx_av(rx_1_av),
    .rx_o(rx_1_o),
    .tx_rdy(tx_1_rdy),
    .tx_fin(tx_1_fin),
    .mmmu(uart_mmmu),
    .mmmo(uart_mmmo),
    .msui(n167),
    .mmmc(uart_mmmc),
    .mmuc(uart_mmuc),
    .rx_ack(rx_1_ack),
    .ux_ticks(ticks),
    .tx_en(tx_1_en),
    .tx_i(tx_1_i),
    .mmstp(uart_mmstp),
    .mustp(uart_mustp),
    .mmsu(uart_mmsu),
    .mmmi(uart_mmmi));
  /*# generated.vhdl:5684:37 */
  assign n167 = muoo[7]; // extract
  /*# generated.vhdl:5687:42 */
  assign n169 = {uart_mmstp, 2'b00};
  /*# generated.vhdl:5687:49 */
  assign n171 = {n169, 4'b0000};
  /*# generated.vhdl:5693:30 */
  assign n172 = mmoo[207:200]; // extract
  /*# generated.vhdl:5694:30 */
  assign n173 = muoo[6]; // extract
  /*# generated.vhdl:5697:37 */
  assign n174 = mmoo[143:136]; // extract
  /*# generated.vhdl:5697:37 */
  assign n175 = mmoo[135:128]; // extract
  /*# generated.vhdl:5697:37 */
  assign n176 = mmoo[71:64]; // extract
  /*# generated.vhdl:5700:33 */
  assign n177 = muoo[23:14]; // extract
  /*# generated.vhdl:5700:26 */
  assign n178 = |(n177);
  /*# generated.vhdl:5703:26 */
  assign n179 = mmoo[127:120]; // extract
  /*# generated.vhdl:5704:26 */
  assign n180 = mmoo[119:112]; // extract
  /*# generated.vhdl:5705:26 */
  assign n181 = muoo[16]; // extract
  /*# generated.vhdl:5712:13 */
  gpsmiif_Brtl gpsmiif (
    .clk(clk),
    .rst(rst),
    .gpsmi_mm_i(n182),
    .gpsmi_mm_u(n183),
    .gpsmi_i(gpsmi_i),
    .gpsmi_mm_o(\gpsmiif.gpsmi_mm_o ),
    .gpsmi_mm_n(\gpsmiif.gpsmi_mm_n ),
    .gpsmi_o(\gpsmiif.gpsmi_o ));
  /*# generated.vhdl:5716:39 */
  assign n182 = mmoo[191:144]; // extract
  /*# generated.vhdl:5717:39 */
  assign n183 = muoo[13:8]; // extract
  /*# generated.vhdl:5531:16 */
  assign n187 = {n174, n175, n176};
  /*# generated.vhdl:5535:16 */
  assign n192 = {\gpsmiif.gpsmi_mm_o , 8'bZ, uart_mmmi, 80'bZ, t3_mq, 88'bZ, n171, 8'bZ};
  /*# generated.vhdl:5537:16 */
  assign n197 = {1'bZ, uart_mustp, 11'bZ, t3_mu, 10'bZ, uart_mmsu, 1'bZ, \gpsmiif.gpsmi_mm_n };
endmodule

module t3_harness
  (input  clk,
   input  rst_n,
   input  [7:0] ui_in,
   output [7:0] uo_out,
   input  [7:0] uio_in,
   output [7:0] uio_out,
   output [7:0] uio_oe,
   output [7:0] t3_a,
   output [7:0] t3_b,
   input  [7:0] t3_q,
   input  t3ps,
   output t3pm,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   input  [7:0] ms0o0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   input  [7:0] ms0o1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   input  [7:0] ms1o0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   input  [7:0] ms1o1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   input  [7:0] ss0o0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   input  [7:0] ss0o1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   input  [7:0] ss1o0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1,
   input  [7:0] ss1o1);
  wire rst;
  wire [1:0] o;
  wire en;
  wire tx;
  wire rx;
  wire [5:0] pin_o;
  wire [5:0] pin_i;
  wire [7:0] doe;
  wire [7:0] dmo;
  wire [7:0] dmi;
  wire [7:0] t3_ma;
  wire [7:0] t3_mb;
  wire t3_mp;
  wire [7:0] t3_mq;
  wire t3_mu;
  wire \asic.ms0w0 ;
  wire [6:0] \asic.ms0a0 ;
  wire [7:0] \asic.ms0i0 ;
  wire \asic.ms0w1 ;
  wire [6:0] \asic.ms0a1 ;
  wire [7:0] \asic.ms0i1 ;
  wire \asic.ms1w0 ;
  wire [6:0] \asic.ms1a0 ;
  wire [7:0] \asic.ms1i0 ;
  wire \asic.ms1w1 ;
  wire [6:0] \asic.ms1a1 ;
  wire [7:0] \asic.ms1i1 ;
  wire \asic.ss0w0 ;
  wire [6:0] \asic.ss0a0 ;
  wire [7:0] \asic.ss0i0 ;
  wire \asic.ss0w1 ;
  wire [6:0] \asic.ss0a1 ;
  wire [7:0] \asic.ss0i1 ;
  wire \asic.ss1w0 ;
  wire [6:0] \asic.ss1a0 ;
  wire [7:0] \asic.ss1i0 ;
  wire \asic.ss1w1 ;
  wire [6:0] \asic.ss1a1 ;
  wire [7:0] \asic.ss1i1 ;
  wire [7:0] \t3if.sx ;
  wire [7:0] \t3if.sa ;
  wire [7:0] \t3if.sb ;
  wire \t3if.mh ;
  wire n67;
  wire [6:0] n68;
  wire n69;
  wire [7:0] n70;
  wire n71;
  wire [5:0] n72;
  wire n73;
  assign uo_out = n70; //(module output)
  assign uio_out = dmo; //(module output)
  assign uio_oe = doe; //(module output)
  assign t3_a = \t3if.sa ; //(module output)
  assign t3_b = \t3if.sb ; //(module output)
  assign t3pm = \t3if.mh ; //(module output)
  assign ms0w0 = \asic.ms0w0 ; //(module output)
  assign ms0a0 = \asic.ms0a0 ; //(module output)
  assign ms0i0 = \asic.ms0i0 ; //(module output)
  assign ms0w1 = \asic.ms0w1 ; //(module output)
  assign ms0a1 = \asic.ms0a1 ; //(module output)
  assign ms0i1 = \asic.ms0i1 ; //(module output)
  assign ms1w0 = \asic.ms1w0 ; //(module output)
  assign ms1a0 = \asic.ms1a0 ; //(module output)
  assign ms1i0 = \asic.ms1i0 ; //(module output)
  assign ms1w1 = \asic.ms1w1 ; //(module output)
  assign ms1a1 = \asic.ms1a1 ; //(module output)
  assign ms1i1 = \asic.ms1i1 ; //(module output)
  assign ss0w0 = \asic.ss0w0 ; //(module output)
  assign ss0a0 = \asic.ss0a0 ; //(module output)
  assign ss0i0 = \asic.ss0i0 ; //(module output)
  assign ss0w1 = \asic.ss0w1 ; //(module output)
  assign ss0a1 = \asic.ss0a1 ; //(module output)
  assign ss0i1 = \asic.ss0i1 ; //(module output)
  assign ss1w0 = \asic.ss1w0 ; //(module output)
  assign ss1a0 = \asic.ss1a0 ; //(module output)
  assign ss1i0 = \asic.ss1i0 ; //(module output)
  assign ss1w1 = \asic.ss1w1 ; //(module output)
  assign ss1a1 = \asic.ss1a1 ; //(module output)
  assign ss1i1 = \asic.ss1i1 ; //(module output)
  /*# generated.vhdl:5803:12 */
  assign rst = n67; // (signal)
  /*# generated.vhdl:5805:12 */
  assign en = n73; // (signal)
  /*# generated.vhdl:5808:12 */
  assign rx = n71; // (signal)
  /*# generated.vhdl:5811:12 */
  assign pin_i = n72; // (signal)
  /*# generated.vhdl:5815:12 */
  assign dmi = uio_in; // (signal)
  /*# generated.vhdl:5825:5 */
  asic_harness_Brtl asic (
    .clk(clk),
    .rst(rst),
    .en(en),
    .dmi(dmi),
    .gpsmi_i(pin_i),
    .rx(rx),
    .t3_mq(t3_mq),
    .t3_mu(t3_mu),
    .ms0o0(ms0o0),
    .ms0o1(ms0o1),
    .ms1o0(ms1o0),
    .ms1o1(ms1o1),
    .ss0o0(ss0o0),
    .ss0o1(ss0o1),
    .ss1o0(ss1o0),
    .ss1o1(ss1o1),
    .o(o),
    .doe(doe),
    .dmo(dmo),
    .gpsmi_o(pin_o),
    .tx(tx),
    .t3_ma(t3_ma),
    .t3_mb(t3_mb),
    .t3_mp(t3_mp),
    .ms0w0(\asic.ms0w0 ),
    .ms0a0(\asic.ms0a0 ),
    .ms0i0(\asic.ms0i0 ),
    .ms0w1(\asic.ms0w1 ),
    .ms0a1(\asic.ms0a1 ),
    .ms0i1(\asic.ms0i1 ),
    .ms1w0(\asic.ms1w0 ),
    .ms1a0(\asic.ms1a0 ),
    .ms1i0(\asic.ms1i0 ),
    .ms1w1(\asic.ms1w1 ),
    .ms1a1(\asic.ms1a1 ),
    .ms1i1(\asic.ms1i1 ),
    .ss0w0(\asic.ss0w0 ),
    .ss0a0(\asic.ss0a0 ),
    .ss0i0(\asic.ss0i0 ),
    .ss0w1(\asic.ss0w1 ),
    .ss0a1(\asic.ss0a1 ),
    .ss0i1(\asic.ss0i1 ),
    .ss1w0(\asic.ss1w0 ),
    .ss1a0(\asic.ss1a0 ),
    .ss1i0(\asic.ss1i0 ),
    .ss1w1(\asic.ss1w1 ),
    .ss1a1(\asic.ss1a1 ),
    .ss1i1(\asic.ss1i1 ));
  /*# generated.vhdl:5877:5 */
  t3handshakeif_Brtl t3if (
    .clk(clk),
    .rst(rst),
    .ma(t3_ma),
    .mb(t3_mb),
    .mp(t3_mp),
    .sq(t3_q),
    .sh(t3ps),
    .mq(t3_mq),
    .mu(t3_mu),
    .sx(),
    .sa(\t3if.sa ),
    .sb(\t3if.sb ),
    .mh(\t3if.mh ));
  /*# generated.vhdl:5893:12 */
  assign n67 = ~rst_n;
  /*# generated.vhdl:5895:18 */
  assign n68 = {tx, pin_o};
  /*# generated.vhdl:5895:41 */
  assign n69 = |(o);
  /*# generated.vhdl:5895:38 */
  assign n70 = {n68, n69};
  /*# generated.vhdl:5896:16 */
  assign n71 = ui_in[7]; // extract
  /*# generated.vhdl:5898:19 */
  assign n72 = ui_in[6:1]; // extract
  /*# generated.vhdl:5900:16 */
  assign n73 = ui_in[0]; // extract
endmodule

