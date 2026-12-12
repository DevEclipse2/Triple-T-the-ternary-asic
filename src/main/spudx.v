module n_shift1b_1
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg shift;
  reg n4808_q;
  assign o = shift;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:513:16  */
  always @*
    shift = n4808_q; // (isignal)
  initial
    shift = 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:519:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4808_q <= 1'b0;
    else
      n4808_q <= i;
endmodule

module serialmemorymasterif
  (input  clk,
   input  rst,
   input  [7:0] dmi,
   input  [1:0] cmd,
   input  [15:0] addr,
   output [7:0] doe,
   output [7:0] dmo,
   output [23:0] dso);
  wire [3:0] s;
  wire [3:0] sn;
  wire [15:0] a;
  wire [15:0] aff;
  wire [23:0] so;
  wire [23:0] soff;
  wire n4687_o;
  wire n4689_o;
  wire [3:0] n4690_o;
  wire n4693_o;
  wire n4695_o;
  wire n4697_o;
  wire n4699_o;
  wire n4701_o;
  wire n4703_o;
  wire n4705_o;
  wire n4707_o;
  wire [3:0] n4708_o;
  wire n4711_o;
  wire [8:0] n4712_o;
  reg [3:0] n4720_o;
  wire n4725_o;
  wire n4726_o;
  wire n4727_o;
  wire n4728_o;
  wire n4729_o;
  wire n4730_o;
  wire n4731_o;
  wire n4732_o;
  wire n4733_o;
  wire [3:0] n4734_o;
  wire [3:0] n4735_o;
  wire [7:0] n4736_o;
  wire n4737_o;
  wire n4738_o;
  wire n4739_o;
  wire n4740_o;
  wire n4741_o;
  wire n4742_o;
  wire n4743_o;
  wire n4744_o;
  wire [3:0] n4745_o;
  wire [3:0] n4746_o;
  wire [7:0] n4747_o;
  wire n4749_o;
  wire [7:0] n4750_o;
  wire n4752_o;
  wire [7:0] n4753_o;
  wire n4755_o;
  wire n4757_o;
  wire n4759_o;
  wire n4761_o;
  wire [15:0] n4762_o;
  wire [23:0] n4763_o;
  wire n4765_o;
  wire n4767_o;
  wire [8:0] n4768_o;
  reg [7:0] n4772_o;
  reg [7:0] n4775_o;
  reg [23:0] n4778_o;
  reg [15:0] n4780_o;
  wire [7:0] n4782_o;
  reg [7:0] n4783_o;
  wire [7:0] n4785_o;
  reg [7:0] n4786_o;
  wire [7:0] n4788_o;
  reg [7:0] n4789_o;
  reg [3:0] n4796_q;
  reg [15:0] n4797_q;
  wire [23:0] n4798_o;
  reg [23:0] n4799_q;
  assign doe = n4772_o;
  assign dmo = n4775_o;
  assign dso = n4778_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2841:16  */
  assign s = n4796_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2841:19  */
  assign sn = n4720_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2847:16  */
  assign a = n4780_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2847:19  */
  assign aff = n4797_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2848:16  */
  assign so = n4798_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2848:20  */
  assign soff = n4799_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2869:17  */
  assign n4687_o = s == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2870:46  */
  assign n4689_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2870:38  */
  assign n4690_o = n4689_o ? 4'b0010 : 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2870:17  */
  assign n4693_o = s == 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2871:17  */
  assign n4695_o = s == 4'b0010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2872:17  */
  assign n4697_o = s == 4'b0011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2873:17  */
  assign n4699_o = s == 4'b0100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2874:17  */
  assign n4701_o = s == 4'b0101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2875:17  */
  assign n4703_o = s == 4'b0110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2876:17  */
  assign n4705_o = s == 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2877:47  */
  assign n4707_o = cmd[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2877:39  */
  assign n4708_o = n4707_o ? 4'b0000 : 4'b1000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2877:17  */
  assign n4711_o = s == 4'b1000;
  assign n4712_o = {n4711_o, n4705_o, n4703_o, n4701_o, n4699_o, n4697_o, n4695_o, n4693_o, n4687_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2868:13  */
  always @*
    case (n4712_o)
      9'b100000000: n4720_o = n4708_o;
      9'b010000000: n4720_o = 4'b1000;
      9'b001000000: n4720_o = 4'b0111;
      9'b000100000: n4720_o = 4'b0110;
      9'b000010000: n4720_o = 4'b0101;
      9'b000001000: n4720_o = 4'b0100;
      9'b000000100: n4720_o = 4'b0011;
      9'b000000010: n4720_o = n4690_o;
      9'b000000001: n4720_o = 4'b0001;
      default: n4720_o = s;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2895:17  */
  assign n4725_o = s == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2898:42  */
  assign n4726_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2898:42  */
  assign n4727_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2898:42  */
  assign n4728_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2898:42  */
  assign n4729_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2898:42  */
  assign n4730_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2898:42  */
  assign n4731_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2898:42  */
  assign n4732_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2898:42  */
  assign n4733_o = cmd[1];
  assign n4734_o = {n4726_o, n4727_o, n4728_o, n4729_o};
  assign n4735_o = {n4730_o, n4731_o, n4732_o, n4733_o};
  assign n4736_o = {n4734_o, n4735_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2899:42  */
  assign n4737_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2899:42  */
  assign n4738_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2899:42  */
  assign n4739_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2899:42  */
  assign n4740_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2899:42  */
  assign n4741_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2899:42  */
  assign n4742_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2899:42  */
  assign n4743_o = cmd[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2899:42  */
  assign n4744_o = cmd[1];
  assign n4745_o = {n4737_o, n4738_o, n4739_o, n4740_o};
  assign n4746_o = {n4741_o, n4742_o, n4743_o, n4744_o};
  assign n4747_o = {n4745_o, n4746_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2897:17  */
  assign n4749_o = s == 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2906:37  */
  assign n4750_o = aff[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2902:17  */
  assign n4752_o = s == 4'b0010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2911:37  */
  assign n4753_o = aff[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2907:17  */
  assign n4755_o = s == 4'b0011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2912:17  */
  assign n4757_o = s == 4'b0100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2913:17  */
  assign n4759_o = s == 4'b0101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2915:17  */
  assign n4761_o = s == 4'b0110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2919:38  */
  assign n4762_o = soff[15:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2919:32  */
  assign n4763_o = {dmi, n4762_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2917:17  */
  assign n4765_o = s == 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2920:17  */
  assign n4767_o = s == 4'b1000;
  assign n4768_o = {n4767_o, n4765_o, n4761_o, n4759_o, n4757_o, n4755_o, n4752_o, n4749_o, n4725_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2894:13  */
  always @*
    case (n4768_o)
      9'b100000000: n4772_o = 8'b00000000;
      9'b010000000: n4772_o = 8'b00000000;
      9'b001000000: n4772_o = 8'b00000000;
      9'b000100000: n4772_o = 8'b00000000;
      9'b000010000: n4772_o = 8'b00000000;
      9'b000001000: n4772_o = 8'b11111111;
      9'b000000100: n4772_o = 8'b11111111;
      9'b000000010: n4772_o = n4736_o;
      9'b000000001: n4772_o = 8'b00000000;
      default: n4772_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2894:13  */
  always @*
    case (n4768_o)
      9'b100000000: n4775_o = 8'b00000000;
      9'b010000000: n4775_o = 8'b00000000;
      9'b001000000: n4775_o = 8'b00000000;
      9'b000100000: n4775_o = 8'b00000000;
      9'b000010000: n4775_o = 8'b00000000;
      9'b000001000: n4775_o = n4753_o;
      9'b000000100: n4775_o = n4750_o;
      9'b000000010: n4775_o = n4747_o;
      9'b000000001: n4775_o = 8'b00000000;
      default: n4775_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2894:13  */
  always @*
    case (n4768_o)
      9'b100000000: n4778_o = soff;
      9'b010000000: n4778_o = n4763_o;
      9'b001000000: n4778_o = 24'b000000000000000000000000;
      9'b000100000: n4778_o = 24'b000000000000000000000000;
      9'b000010000: n4778_o = 24'b000000000000000000000000;
      9'b000001000: n4778_o = 24'b000000000000000000000000;
      9'b000000100: n4778_o = 24'b000000000000000000000000;
      9'b000000010: n4778_o = 24'b000000000000000000000000;
      9'b000000001: n4778_o = 24'b000000000000000000000000;
      default: n4778_o = 24'b000000000000000000000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2894:13  */
  always @*
    case (n4768_o)
      9'b100000000: n4780_o = aff;
      9'b010000000: n4780_o = aff;
      9'b001000000: n4780_o = aff;
      9'b000100000: n4780_o = aff;
      9'b000010000: n4780_o = aff;
      9'b000001000: n4780_o = aff;
      9'b000000100: n4780_o = aff;
      9'b000000010: n4780_o = addr;
      9'b000000001: n4780_o = aff;
      default: n4780_o = aff;
    endcase
  assign n4782_o = soff[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2894:13  */
  always @*
    case (n4768_o)
      9'b100000000: n4783_o = n4782_o;
      9'b010000000: n4783_o = n4782_o;
      9'b001000000: n4783_o = n4782_o;
      9'b000100000: n4783_o = dmi;
      9'b000010000: n4783_o = n4782_o;
      9'b000001000: n4783_o = n4782_o;
      9'b000000100: n4783_o = n4782_o;
      9'b000000010: n4783_o = n4782_o;
      9'b000000001: n4783_o = 8'b00000000;
      default: n4783_o = n4782_o;
    endcase
  assign n4785_o = soff[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2894:13  */
  always @*
    case (n4768_o)
      9'b100000000: n4786_o = n4785_o;
      9'b010000000: n4786_o = n4785_o;
      9'b001000000: n4786_o = dmi;
      9'b000100000: n4786_o = n4785_o;
      9'b000010000: n4786_o = n4785_o;
      9'b000001000: n4786_o = n4785_o;
      9'b000000100: n4786_o = n4785_o;
      9'b000000010: n4786_o = n4785_o;
      9'b000000001: n4786_o = 8'b00000000;
      default: n4786_o = n4785_o;
    endcase
  assign n4788_o = soff[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2894:13  */
  always @*
    case (n4768_o)
      9'b100000000: n4789_o = n4788_o;
      9'b010000000: n4789_o = dmi;
      9'b001000000: n4789_o = n4788_o;
      9'b000100000: n4789_o = n4788_o;
      9'b000010000: n4789_o = n4788_o;
      9'b000001000: n4789_o = n4788_o;
      9'b000000100: n4789_o = n4788_o;
      9'b000000010: n4789_o = n4788_o;
      9'b000000001: n4789_o = 8'b00000000;
      default: n4789_o = n4788_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2858:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4796_q <= 4'b0000;
    else
      n4796_q <= sn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2858:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4797_q <= 16'b0000000000000000;
    else
      n4797_q <= a;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2853:13  */
  assign n4798_o = {n4789_o, n4786_o, n4783_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2858:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4799_q <= 24'b000000000000000000000000;
    else
      n4799_q <= so;
endmodule

module edge_444d4678962b430a220e65fc651441febdde9a5b
  (input  clk,
   input  i,
   output o);
  reg prev;
  wire n4663_o;
  wire n4664_o;
  reg n4668_q;
  reg n4669_q;
  assign o = n4669_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:215:16  */
  always @*
    prev = n4668_q; // (isignal)
  initial
    prev = 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:242:27  */
  assign n4663_o = ~i;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:242:34  */
  assign n4664_o = n4663_o & prev;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:240:17  */
  always @(posedge clk)
    n4668_q <= i;
  initial
    n4668_q = 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:240:17  */
  always @(posedge clk)
    n4669_q <= n4664_o;
  initial
    n4669_q = 1'b0;
endmodule

module addressresolutionengine
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] din,
   input  [1:0] i_d,
   input  [7:0] i_p,
   output [7:0] addr,
   output [7:0] o_p);
  wire [2:0] s;
  wire [2:0] sn;
  wire [2:0] cd;
  wire [2:0] cdn;
  wire [7:0] op;
  wire [7:0] opn;
  wire [2:0] n4598_o;
  wire n4601_o;
  wire n4604_o;
  wire [2:0] n4605_o;
  wire n4608_o;
  wire [2:0] n4610_o;
  wire n4611_o;
  wire [2:0] n4612_o;
  wire n4615_o;
  wire n4617_o;
  wire n4619_o;
  wire [2:0] n4620_o;
  wire n4623_o;
  wire [4:0] n4624_o;
  reg [2:0] n4627_o;
  wire n4631_o;
  wire [2:0] n4633_o;
  wire n4635_o;
  wire [2:0] n4637_o;
  wire n4639_o;
  wire n4641_o;
  wire n4643_o;
  wire [4:0] n4644_o;
  reg [7:0] n4647_o;
  reg [2:0] n4650_o;
  reg [7:0] n4652_o;
  reg [2:0] n4654_q;
  reg [2:0] n4655_q;
  reg [7:0] n4656_q;
  assign addr = n4647_o;
  assign o_p = op;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2289:12  */
  assign s = n4654_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2289:15  */
  assign sn = n4627_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2291:12  */
  assign cd = n4655_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2291:16  */
  assign cdn = n4650_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2292:12  */
  assign op = n4656_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2292:16  */
  assign opn = n4652_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2312:35  */
  assign n4598_o = en ? 3'b001 : 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2312:13  */
  assign n4601_o = s == 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2313:43  */
  assign n4604_o = $unsigned(cd) > $unsigned(3'b001);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2313:35  */
  assign n4605_o = n4604_o ? 3'b010 : 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2313:13  */
  assign n4608_o = s == 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2314:44  */
  assign n4610_o = {1'b0, i_d};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2314:44  */
  assign n4611_o = cd == n4610_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2314:36  */
  assign n4612_o = n4611_o ? 3'b011 : 3'b010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2314:13  */
  assign n4615_o = s == 3'b010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2315:13  */
  assign n4617_o = s == 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2316:43  */
  assign n4619_o = ~en;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2316:35  */
  assign n4620_o = n4619_o ? 3'b000 : 3'b100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2316:13  */
  assign n4623_o = s == 3'b100;
  assign n4624_o = {n4623_o, n4617_o, n4615_o, n4608_o, n4601_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2311:9  */
  always @*
    case (n4624_o)
      5'b10000: n4627_o = n4620_o;
      5'b01000: n4627_o = 3'b100;
      5'b00100: n4627_o = n4612_o;
      5'b00010: n4627_o = n4605_o;
      5'b00001: n4627_o = n4598_o;
      default: n4627_o = 3'bX;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2327:13  */
  assign n4631_o = s == 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2331:27  */
  assign n4633_o = cd + 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2328:13  */
  assign n4635_o = s == 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2335:27  */
  assign n4637_o = cd + 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2332:13  */
  assign n4639_o = s == 3'b010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2336:13  */
  assign n4641_o = s == 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2342:13  */
  assign n4643_o = s == 3'b100;
  assign n4644_o = {n4643_o, n4641_o, n4639_o, n4635_o, n4631_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2326:9  */
  always @*
    case (n4644_o)
      5'b10000: n4647_o = 8'b00000000;
      5'b01000: n4647_o = din;
      5'b00100: n4647_o = din;
      5'b00010: n4647_o = i_p;
      5'b00001: n4647_o = 8'b00000000;
      default: n4647_o = 8'bX;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2326:9  */
  always @*
    case (n4644_o)
      5'b10000: n4650_o = cd;
      5'b01000: n4650_o = cd;
      5'b00100: n4650_o = n4637_o;
      5'b00010: n4650_o = n4633_o;
      5'b00001: n4650_o = cd;
      default: n4650_o = 3'bX;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2326:9  */
  always @*
    case (n4644_o)
      5'b10000: n4652_o = op;
      5'b01000: n4652_o = din;
      5'b00100: n4652_o = op;
      5'b00010: n4652_o = op;
      5'b00001: n4652_o = op;
      default: n4652_o = 8'bX;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2301:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4654_q <= 3'b000;
    else
      n4654_q <= sn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2301:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4655_q <= 3'b000;
    else
      n4655_q <= cdn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2301:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4656_q <= 8'b00000000;
    else
      n4656_q <= opn;
endmodule

module phasedupdateguardif
  (input  clk,
   input  rst,
   input  phase_allow,
   input  trq,
   output o);
  wire [1:0] s;
  wire [1:0] sn;
  wire req;
  wire reqff;
  wire n4548_o;
  wire [1:0] n4550_o;
  wire n4553_o;
  wire [1:0] n4555_o;
  wire n4558_o;
  wire n4560_o;
  wire [3:0] n4561_o;
  reg [1:0] n4564_o;
  wire n4568_o;
  wire n4570_o;
  wire n4572_o;
  wire n4573_o;
  wire n4575_o;
  wire [3:0] n4576_o;
  reg n4578_o;
  reg [1:0] n4580_q;
  reg n4581_q;
  assign o = reqff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1945:16  */
  assign s = n4580_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1945:19  */
  assign sn = n4564_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1948:16  */
  assign req = n4578_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1948:21  */
  assign reqff = n4581_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1967:17  */
  assign n4548_o = s == 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1968:39  */
  assign n4550_o = trq ? 2'b10 : 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1968:17  */
  assign n4553_o = s == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1969:39  */
  assign n4555_o = phase_allow ? 2'b11 : 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1969:17  */
  assign n4558_o = s == 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1970:17  */
  assign n4560_o = s == 2'b11;
  assign n4561_o = {n4560_o, n4558_o, n4553_o, n4548_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1966:13  */
  always @*
    case (n4561_o)
      4'b1000: n4564_o = 2'b00;
      4'b0100: n4564_o = n4555_o;
      4'b0010: n4564_o = n4550_o;
      4'b0001: n4564_o = 2'b01;
      default: n4564_o = s;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1980:17  */
  assign n4568_o = s == 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1982:17  */
  assign n4570_o = s == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1983:17  */
  assign n4572_o = s == 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1985:28  */
  assign n4573_o = ~reqff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1984:17  */
  assign n4575_o = s == 2'b11;
  assign n4576_o = {n4575_o, n4572_o, n4570_o, n4568_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1979:13  */
  always @*
    case (n4576_o)
      4'b1000: n4578_o = n4573_o;
      4'b0100: n4578_o = reqff;
      4'b0010: n4578_o = reqff;
      4'b0001: n4578_o = 1'b0;
      default: n4578_o = reqff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1957:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4580_q <= 2'b00;
    else
      n4580_q <= sn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1957:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4581_q <= 1'b0;
    else
      n4581_q <= req;
endmodule

module sramcrossoverif
  (input  sel,
   input  taw,
   input  [7:0] taa,
   input  [7:0] tai,
   input  tbw,
   input  [7:0] tba,
   input  [7:0] tbi,
   input  [7:0] sao,
   input  [7:0] sbo,
   output [7:0] tao,
   output [7:0] tbo,
   output saw,
   output [7:0] saa,
   output [7:0] sai,
   output sbw,
   output [7:0] sba,
   output [7:0] sbi);
  wire [7:0] n4527_o;
  wire [7:0] n4528_o;
  wire n4529_o;
  wire [7:0] n4530_o;
  wire [7:0] n4531_o;
  wire n4532_o;
  wire [7:0] n4533_o;
  wire [7:0] n4534_o;
  assign tao = n4527_o;
  assign tbo = n4528_o;
  assign saw = n4529_o;
  assign saa = n4530_o;
  assign sai = n4531_o;
  assign sbw = n4532_o;
  assign sba = n4533_o;
  assign sbi = n4534_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2722:9  */
  assign n4527_o = sel ? sbo : sao;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2722:9  */
  assign n4528_o = sel ? sao : sbo;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2722:9  */
  assign n4529_o = sel ? tbw : taw;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2722:9  */
  assign n4530_o = sel ? tba : taa;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2722:9  */
  assign n4531_o = sel ? tbi : tai;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2722:9  */
  assign n4532_o = sel ? taw : tbw;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2722:9  */
  assign n4533_o = sel ? taa : tba;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2722:9  */
  assign n4534_o = sel ? tai : tbi;
endmodule

module srammergeif
  (input  clk,
   input  rst,
   input  t_w,
   input  [7:0] t_a,
   input  [7:0] t_i,
   input  [7:0] s0o,
   input  [7:0] s1o,
   output [7:0] t_o,
   output s0w,
   output [6:0] s0a,
   output [7:0] s0i,
   output s1w,
   output [6:0] s1a,
   output [7:0] s1i);
  wire sel;
  wire seld;
  wire sel_shift_o;
  wire n4501_o;
  wire [6:0] n4502_o;
  wire [6:0] n4503_o;
  wire n4505_o;
  wire [6:0] n4507_o;
  wire [7:0] n4509_o;
  wire n4511_o;
  wire [6:0] n4513_o;
  wire [7:0] n4515_o;
  wire [7:0] n4516_o;
  assign t_o = n4516_o;
  assign s0w = n4505_o;
  assign s0a = n4507_o;
  assign s0i = n4509_o;
  assign s1w = n4511_o;
  assign s1a = n4513_o;
  assign s1i = n4515_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2567:12  */
  assign sel = n4501_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2567:17  */
  assign seld = sel_shift_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2569:5  */
  n_shift1b_1 sel_shift (
    .clk(clk),
    .rst(rst),
    .i(sel),
    .o(sel_shift_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2581:20  */
  assign n4501_o = t_a[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2586:23  */
  assign n4502_o = t_a[6:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2593:23  */
  assign n4503_o = t_a[6:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2584:9  */
  assign n4505_o = n4501_o ? 1'b0 : t_w;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2584:9  */
  assign n4507_o = n4501_o ? 7'b0000000 : n4503_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2584:9  */
  assign n4509_o = n4501_o ? 8'b00000000 : t_i;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2584:9  */
  assign n4511_o = n4501_o ? t_w : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2584:9  */
  assign n4513_o = n4501_o ? n4502_o : 7'b0000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2584:9  */
  assign n4515_o = n4501_o ? t_i : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2600:20  */
  assign n4516_o = seld ? s1o : s0o;
endmodule

module n_delay_3
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg [2:0] shift;
  wire [1:0] n4482_o;
  wire [2:0] n4483_o;
  wire n4488_o;
  wire n4489_o;
  reg [2:0] n4490_q;
  assign o = n4489_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:548:16  */
  always @*
    shift = n4490_q; // (isignal)
  initial
    shift = 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:557:49  */
  assign n4482_o = shift[2:1];
  assign n4483_o = {i, n4482_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:565:15  */
  assign n4488_o = |(shift);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:565:25  */
  assign n4489_o = n4488_o | i;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:554:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4490_q <= 3'b000;
    else
      n4490_q <= n4483_o;
endmodule

module edger_444d4678962b430a220e65fc651441febdde9a5b
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4467_o;
  wire n4468_o;
  reg n4476_q;
  reg n4477_q;
  assign o = n4477_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:267:16  */
  always @*
    prev = n4476_q; // (isignal)
  initial
    prev = 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:303:27  */
  assign n4467_o = ~i;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:303:34  */
  assign n4468_o = n4467_o & prev;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:301:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4476_q <= 1'b0;
    else
      n4476_q <= i;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:301:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4477_q <= 1'b0;
    else
      n4477_q <= n4468_o;
endmodule

module uartclkif
  (input  clk,
   input  rst,
   input  en,
   input  [23:0] ticks,
   output cx,
   output cy);
  wire [15:0] cdc;
  wire [23:0] n4417_o;
  wire [23:0] n4418_o;
  wire n4419_o;
  wire [30:0] n4420_o;
  wire [30:0] n4422_o;
  wire [23:0] n4423_o;
  wire [23:0] n4425_o;
  wire [23:0] n4426_o;
  wire n4427_o;
  wire n4430_o;
  wire [15:0] n4432_o;
  wire n4435_o;
  wire n4437_o;
  wire [15:0] n4439_o;
  wire n4441_o;
  wire n4444_o;
  wire [15:0] n4447_o;
  reg [15:0] n4458_q;
  reg n4459_q;
  reg n4460_q;
  assign cx = n4459_q;
  assign cy = n4460_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1387:12  */
  assign cdc = n4458_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1400:45  */
  assign n4417_o = ticks - 24'b000000000000000000000001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1400:28  */
  assign n4418_o = {8'b0, cdc};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1400:28  */
  assign n4419_o = n4418_o == n4417_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1404:50  */
  assign n4420_o = {7'b0, ticks};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1404:50  */
  assign n4422_o = n4420_o / 31'b0000000000000000000000000000010; // udiv
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1404:50  */
  assign n4423_o = n4422_o[23:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1404:53  */
  assign n4425_o = n4423_o - 24'b000000000000000000000001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1404:32  */
  assign n4426_o = {8'b0, cdc};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1404:32  */
  assign n4427_o = n4426_o == n4425_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1404:25  */
  assign n4430_o = n4427_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1408:36  */
  assign n4432_o = cdc + 16'b0000000000000001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1400:21  */
  assign n4435_o = n4419_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1400:21  */
  assign n4437_o = n4419_o ? 1'b0 : n4430_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1400:21  */
  assign n4439_o = n4419_o ? 16'b0000000000000000 : n4432_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1399:17  */
  assign n4441_o = en ? n4435_o : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1399:17  */
  assign n4444_o = en ? n4437_o : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1399:17  */
  assign n4447_o = en ? n4439_o : 16'b0000000000000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1395:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4458_q <= 16'b0000000000000000;
    else
      n4458_q <= n4447_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1395:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4459_q <= 1'b0;
    else
      n4459_q <= n4441_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1395:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4460_q <= 1'b0;
    else
      n4460_q <= n4444_o;
endmodule

module n_shift_1_8
  (input  clk,
   input  rst,
   input  [7:0] i,
   output [7:0] o);
  reg [7:0] shift;
  reg [7:0] n4411_q;
  assign o = shift;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:468:16  */
  always @*
    shift = n4411_q; // (isignal)
  initial
    shift = 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:475:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4411_q <= 8'b00000000;
    else
      n4411_q <= i;
endmodule

module gpsmiconverter_1
  (input  clk,
   input  rst,
   input  gpsmi_o_en,
   input  [7:0] gpsmi_mm_i,
   input  gpsmi_i,
   output gpsmi_o,
   output [7:0] gpsmi_mm_o,
   output gpsmi_u);
  wire [7:0] gpsmiio;
  wire [7:0] shift;
  wire [3:0] cnt;
  wire tb;
  wire fn;
  wire proc_out_enff_o;
  wire [7:0] proc_out_dshift_o;
  wire n4348_o;
  wire [3:0] n4350_o;
  wire n4352_o;
  wire [6:0] n4353_o;
  wire [7:0] n4355_o;
  wire [3:0] n4357_o;
  wire n4358_o;
  wire n4361_o;
  wire n4362_o;
  wire n4365_o;
  wire [7:0] n4366_o;
  wire [3:0] n4367_o;
  wire n4368_o;
  wire n4370_o;
  wire [7:0] n4371_o;
  wire [3:0] n4372_o;
  wire n4373_o;
  wire n4375_o;
  wire [7:0] n4377_o;
  wire [3:0] n4379_o;
  wire n4381_o;
  reg [7:0] n4395_q;
  reg [3:0] n4396_q;
  reg n4397_q;
  reg n4399_q;
  localparam [7:0] n4400_o = 8'bZ;
  localparam n4401_o = 1'bZ;
  assign gpsmi_o = n4399_q;
  assign gpsmi_mm_o = n4400_o;
  assign gpsmi_u = n4401_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3762:12  */
  assign gpsmiio = proc_out_dshift_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3763:12  */
  assign shift = n4395_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3764:12  */
  assign cnt = n4396_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3766:12  */
  assign tb = proc_out_enff_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3766:16  */
  assign fn = n4397_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3769:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e proc_out_enff (
    .clk(clk),
    .s(gpsmi_o_en),
    .r(fn),
    .o(proc_out_enff_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3777:5  */
  n_shift_1_8 proc_out_dshift (
    .clk(clk),
    .rst(rst),
    .i(gpsmi_mm_i),
    .o(proc_out_dshift_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3799:28  */
  assign n4348_o = cnt == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3801:36  */
  assign n4350_o = cnt + 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3803:31  */
  assign n4352_o = $unsigned(cnt) < $unsigned(4'b1000);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3804:45  */
  assign n4353_o = shift[7:1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3804:38  */
  assign n4355_o = {1'b0, n4353_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3805:36  */
  assign n4357_o = cnt + 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3806:41  */
  assign n4358_o = shift[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3808:44  */
  assign n4361_o = cnt == 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3808:35  */
  assign n4362_o = n4361_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3803:21  */
  assign n4365_o = n4352_o ? n4358_o : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3803:21  */
  assign n4366_o = n4352_o ? n4355_o : shift;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3803:21  */
  assign n4367_o = n4352_o ? n4357_o : cnt;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3803:21  */
  assign n4368_o = n4352_o ? n4362_o : fn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3799:21  */
  assign n4370_o = n4348_o ? 1'b1 : n4365_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3799:21  */
  assign n4371_o = n4348_o ? gpsmiio : n4366_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3799:21  */
  assign n4372_o = n4348_o ? n4350_o : n4367_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3799:21  */
  assign n4373_o = n4348_o ? fn : n4368_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3798:17  */
  assign n4375_o = tb ? n4370_o : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3798:17  */
  assign n4377_o = tb ? n4371_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3798:17  */
  assign n4379_o = tb ? n4372_o : 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3798:17  */
  assign n4381_o = tb ? n4373_o : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4395_q <= 8'b00000000;
    else
      n4395_q <= n4377_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4396_q <= 4'b0000;
    else
      n4396_q <= n4379_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4397_q <= 1'b0;
    else
      n4397_q <= n4381_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4399_q <= 1'b0;
    else
      n4399_q <= n4375_o;
endmodule

module gpsmiconverter_0
  (input  clk,
   input  rst,
   input  gpsmi_o_en,
   input  [7:0] gpsmi_mm_i,
   input  gpsmi_i,
   output gpsmi_o,
   output [7:0] gpsmi_mm_o,
   output gpsmi_u);
  wire [7:0] shift;
  wire [3:0] cnt;
  wire tb;
  wire fn;
  wire gpsmiii;
  wire proc_in_enff_o;
  wire proc_in_inshift_o;
  wire [3:0] n4294_o;
  wire [6:0] n4295_o;
  wire [7:0] n4296_o;
  wire n4299_o;
  wire n4300_o;
  wire n4303_o;
  wire [7:0] n4304_o;
  wire n4306_o;
  wire [7:0] n4308_o;
  wire n4310_o;
  wire [7:0] n4312_o;
  wire [3:0] n4314_o;
  wire n4316_o;
  reg [7:0] n4334_q;
  reg [3:0] n4335_q;
  reg n4336_q;
  localparam n4337_o = 1'bZ;
  reg [7:0] n4338_q;
  reg n4339_q;
  assign gpsmi_o = n4337_o;
  assign gpsmi_mm_o = n4338_q;
  assign gpsmi_u = n4339_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3763:12  */
  assign shift = n4334_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3764:12  */
  assign cnt = n4335_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3766:12  */
  assign tb = proc_in_enff_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3766:16  */
  assign fn = n4336_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3766:20  */
  assign gpsmiii = proc_in_inshift_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3823:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e proc_in_enff (
    .clk(clk),
    .s(gpsmi_i),
    .r(fn),
    .o(proc_in_enff_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3831:9  */
  n_shift1b_1 proc_in_inshift (
    .clk(clk),
    .rst(rst),
    .i(gpsmi_i),
    .o(proc_in_inshift_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3853:32  */
  assign n4294_o = cnt + 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3854:45  */
  assign n4295_o = shift[7:1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3854:38  */
  assign n4296_o = {gpsmiii, n4295_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3856:40  */
  assign n4299_o = cnt == 4'b1000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3856:31  */
  assign n4300_o = n4299_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3857:28  */
  assign n4303_o = cnt == 4'b1001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3857:21  */
  assign n4304_o = n4303_o ? shift : n4338_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3857:21  */
  assign n4306_o = n4303_o ? 1'b1 : n4339_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3852:17  */
  assign n4308_o = tb ? n4304_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3852:17  */
  assign n4310_o = tb ? n4306_o : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3852:17  */
  assign n4312_o = tb ? n4296_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3852:17  */
  assign n4314_o = tb ? n4294_o : 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3852:17  */
  assign n4316_o = tb ? n4300_o : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4334_q <= 8'b00000000;
    else
      n4334_q <= n4312_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4335_q <= 4'b0000;
    else
      n4335_q <= n4314_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4336_q <= 1'b0;
    else
      n4336_q <= n4316_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4338_q <= 8'b00000000;
    else
      n4338_q <= n4308_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4339_q <= 1'b0;
    else
      n4339_q <= n4310_o;
endmodule

module edger_5040372d2656ec5c7d07bb1171905cc70d066a1a
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4275_o;
  wire n4276_o;
  reg n4284_q;
  reg n4285_q;
  assign o = n4285_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:267:16  */
  always @*
    prev = n4284_q; // (isignal)
  initial
    prev = 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:290:33  */
  assign n4275_o = ~prev;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:290:28  */
  assign n4276_o = i & n4275_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:288:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4284_q <= 1'b0;
    else
      n4284_q <= i;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:288:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4285_q <= 1'b0;
    else
      n4285_q <= n4276_o;
endmodule

module edger_618693d4c2afb4e3ef2e619ba31282512d1bc813
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4259_o;
  reg n4267_q;
  reg n4268_q;
  assign o = n4268_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:267:16  */
  always @*
    prev = n4267_q; // (isignal)
  initial
    prev = 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:277:28  */
  assign n4259_o = i ^ prev;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:275:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4267_q <= 1'b0;
    else
      n4267_q <= i;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:275:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4268_q <= 1'b0;
    else
      n4268_q <= n4259_o;
endmodule

module executionunit
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] reg_dout,
   input  [1:0] ins_i_depth0,
   input  [1:0] ins_i_depth1,
   input  [3:0] ins_i_cmd,
   input  [7:0] ins_i_param0,
   input  [7:0] ins_i_param1,
   output [1:0] pc_cmd,
   output [15:0] pc_ovr,
   output [1:0] reg_cmd,
   output [7:0] reg_addr,
   output [7:0] reg_din);
  wire [23:0] n3579_o;
  wire [3:0] phase;
  wire [7:0] temp;
  wire [7:0] tempff;
  wire [3:0] n3583_o;
  wire [3:0] n3585_o;
  wire [7:0] n3587_o;
  wire [7:0] n3600_o;
  wire [7:0] n3601_o;
  wire [15:0] n3602_o;
  wire [3:0] n3603_o;
  wire n3605_o;
  wire n3607_o;
  wire n3609_o;
  reg [1:0] n3612_o;
  reg [15:0] n3614_o;
  wire n3616_o;
  wire [7:0] n3617_o;
  wire n3619_o;
  wire [7:0] n3621_o;
  wire n3622_o;
  wire [1:0] n3623_o;
  wire n3626_o;
  wire [1:0] n3627_o;
  reg [1:0] n3629_o;
  reg [1:0] n3632_o;
  reg [7:0] n3634_o;
  wire n3636_o;
  wire [7:0] n3637_o;
  wire n3639_o;
  wire [7:0] n3640_o;
  wire [7:0] n3641_o;
  wire [7:0] n3642_o;
  wire n3644_o;
  wire [1:0] n3645_o;
  reg [1:0] n3648_o;
  reg [1:0] n3652_o;
  reg [7:0] n3654_o;
  reg [7:0] n3656_o;
  wire n3658_o;
  wire [7:0] n3659_o;
  wire n3661_o;
  wire [7:0] n3662_o;
  wire [7:0] n3663_o;
  wire [7:0] n3664_o;
  wire n3666_o;
  wire [1:0] n3667_o;
  reg [1:0] n3670_o;
  reg [1:0] n3674_o;
  reg [7:0] n3676_o;
  reg [7:0] n3678_o;
  wire n3680_o;
  wire [7:0] n3681_o;
  wire n3683_o;
  wire [7:0] n3684_o;
  wire [7:0] n3685_o;
  wire n3687_o;
  wire [1:0] n3688_o;
  reg [1:0] n3691_o;
  reg [1:0] n3694_o;
  reg [7:0] n3696_o;
  reg [7:0] n3698_o;
  wire n3700_o;
  wire [7:0] n3701_o;
  wire n3703_o;
  wire [7:0] n3704_o;
  wire [2:0] n3705_o;
  wire [30:0] n3706_o;
  wire [2:0] n3708_o;
  wire [2:0] n3709_o;
  wire n3714_o;
  wire [2:0] n3715_o;
  wire n3720_o;
  wire [2:0] n3721_o;
  wire n3726_o;
  wire [2:0] n3727_o;
  wire n3732_o;
  wire [2:0] n3733_o;
  wire [2:0] n3735_o;
  wire n3738_o;
  wire n3741_o;
  wire [2:0] n3742_o;
  wire [2:0] n3744_o;
  wire n3747_o;
  wire n3750_o;
  wire [5:0] n3751_o;
  reg [7:0] n3752_o;
  wire n3754_o;
  wire [7:0] n3755_o;
  wire [2:0] n3756_o;
  wire [30:0] n3757_o;
  wire [2:0] n3759_o;
  wire [2:0] n3760_o;
  wire n3765_o;
  wire [2:0] n3766_o;
  wire n3771_o;
  wire [2:0] n3772_o;
  wire [2:0] n3774_o;
  wire n3779_o;
  wire [2:0] n3780_o;
  reg [7:0] n3781_o;
  wire n3783_o;
  wire [2:0] n3784_o;
  reg [1:0] n3787_o;
  reg [1:0] n3792_o;
  reg [7:0] n3794_o;
  reg [7:0] n3796_o;
  reg [7:0] n3798_o;
  wire n3802_o;
  wire [7:0] n3803_o;
  wire n3805_o;
  wire [2:0] n3806_o;
  wire n3811_o;
  wire [1:0] n3812_o;
  wire n3815_o;
  wire [1:0] n3816_o;
  reg [1:0] n3818_o;
  reg [1:0] n3821_o;
  reg [7:0] n3823_o;
  wire n3827_o;
  wire n3829_o;
  wire n3831_o;
  wire n3833_o;
  wire [1:0] n3834_o;
  reg [1:0] n3837_o;
  reg [7:0] n3839_o;
  wire [9:0] n3840_o;
  reg [1:0] n3842_o;
  reg [15:0] n3844_o;
  reg [1:0] n3846_o;
  reg [7:0] n3848_o;
  reg [7:0] n3850_o;
  reg [7:0] n3851_o;
  wire [1:0] n3857_o;
  wire [15:0] n3860_o;
  wire [1:0] n3863_o;
  wire [7:0] n3866_o;
  wire [7:0] n3869_o;
  wire [7:0] n3871_o;
  reg [3:0] n3880_q;
  reg [7:0] n3881_q;
  wire n3882_o;
  wire n3883_o;
  wire n3884_o;
  wire n3885_o;
  wire n3886_o;
  wire n3887_o;
  wire n3888_o;
  wire n3889_o;
  wire n3890_o;
  wire n3891_o;
  wire n3892_o;
  wire n3893_o;
  wire n3894_o;
  wire n3895_o;
  wire n3896_o;
  wire n3897_o;
  wire n3898_o;
  wire n3899_o;
  wire n3900_o;
  wire n3901_o;
  wire n3902_o;
  wire n3903_o;
  wire n3904_o;
  wire n3905_o;
  wire n3906_o;
  wire n3907_o;
  wire n3908_o;
  wire n3909_o;
  wire n3910_o;
  wire n3911_o;
  wire n3912_o;
  wire n3913_o;
  wire n3914_o;
  wire n3915_o;
  wire [7:0] n3916_o;
  wire n3917_o;
  wire n3918_o;
  wire n3919_o;
  wire n3920_o;
  wire n3921_o;
  wire n3922_o;
  wire n3923_o;
  wire n3924_o;
  wire n3925_o;
  wire n3926_o;
  wire n3927_o;
  wire n3928_o;
  wire n3929_o;
  wire n3930_o;
  wire n3931_o;
  wire n3932_o;
  wire n3933_o;
  wire n3934_o;
  wire n3935_o;
  wire n3936_o;
  wire n3937_o;
  wire n3938_o;
  wire n3939_o;
  wire n3940_o;
  wire n3941_o;
  wire n3942_o;
  wire n3943_o;
  wire n3944_o;
  wire n3945_o;
  wire n3946_o;
  wire n3947_o;
  wire n3948_o;
  wire n3949_o;
  wire n3950_o;
  wire [7:0] n3951_o;
  wire n3952_o;
  wire n3953_o;
  wire n3954_o;
  wire n3955_o;
  wire n3956_o;
  wire n3957_o;
  wire n3958_o;
  wire n3959_o;
  wire n3960_o;
  wire n3961_o;
  wire n3962_o;
  wire n3963_o;
  wire n3964_o;
  wire n3965_o;
  wire n3966_o;
  wire n3967_o;
  wire n3968_o;
  wire n3969_o;
  wire n3970_o;
  wire n3971_o;
  wire n3972_o;
  wire n3973_o;
  wire n3974_o;
  wire n3975_o;
  wire n3976_o;
  wire n3977_o;
  wire n3978_o;
  wire n3979_o;
  wire n3980_o;
  wire n3981_o;
  wire n3982_o;
  wire n3983_o;
  wire n3984_o;
  wire n3985_o;
  wire [7:0] n3986_o;
  wire n3987_o;
  wire n3988_o;
  wire n3989_o;
  wire n3990_o;
  wire n3991_o;
  wire n3992_o;
  wire n3993_o;
  wire n3994_o;
  wire n3995_o;
  wire n3996_o;
  wire n3997_o;
  wire n3998_o;
  wire n3999_o;
  wire n4000_o;
  wire n4001_o;
  wire n4002_o;
  wire n4003_o;
  wire n4004_o;
  wire n4005_o;
  wire n4006_o;
  wire n4007_o;
  wire n4008_o;
  wire n4009_o;
  wire n4010_o;
  wire n4011_o;
  wire n4012_o;
  wire n4013_o;
  wire n4014_o;
  wire n4015_o;
  wire n4016_o;
  wire n4017_o;
  wire n4018_o;
  wire n4019_o;
  wire n4020_o;
  wire [7:0] n4021_o;
  wire n4022_o;
  wire n4023_o;
  wire n4024_o;
  wire n4025_o;
  wire n4026_o;
  wire n4027_o;
  wire n4028_o;
  wire n4029_o;
  wire [1:0] n4030_o;
  reg n4031_o;
  wire [1:0] n4032_o;
  reg n4033_o;
  wire n4034_o;
  wire n4035_o;
  wire n4036_o;
  wire n4037_o;
  wire n4038_o;
  wire n4039_o;
  wire n4040_o;
  wire n4041_o;
  wire n4042_o;
  wire n4043_o;
  wire n4044_o;
  wire n4045_o;
  wire n4046_o;
  wire n4047_o;
  wire n4048_o;
  wire n4049_o;
  wire n4050_o;
  wire n4051_o;
  wire n4052_o;
  wire n4053_o;
  wire n4054_o;
  wire n4055_o;
  wire n4056_o;
  wire n4057_o;
  wire n4058_o;
  wire n4059_o;
  wire n4060_o;
  wire n4061_o;
  wire n4062_o;
  wire n4063_o;
  wire n4064_o;
  wire n4065_o;
  wire n4066_o;
  wire n4067_o;
  wire n4068_o;
  wire n4069_o;
  wire [7:0] n4070_o;
  wire n4071_o;
  wire n4072_o;
  wire n4073_o;
  wire n4074_o;
  wire n4075_o;
  wire n4076_o;
  wire n4077_o;
  wire n4078_o;
  wire [1:0] n4079_o;
  reg n4080_o;
  wire [1:0] n4081_o;
  reg n4082_o;
  wire n4083_o;
  wire n4084_o;
  wire n4085_o;
  wire n4086_o;
  wire n4087_o;
  wire n4088_o;
  wire n4089_o;
  wire n4090_o;
  wire n4091_o;
  wire n4092_o;
  wire n4093_o;
  wire n4094_o;
  wire n4095_o;
  wire n4096_o;
  wire n4097_o;
  wire n4098_o;
  wire n4099_o;
  wire n4100_o;
  wire n4101_o;
  wire n4102_o;
  wire n4103_o;
  wire n4104_o;
  wire n4105_o;
  wire n4106_o;
  wire n4107_o;
  wire n4108_o;
  wire n4109_o;
  wire n4110_o;
  wire n4111_o;
  wire n4112_o;
  wire n4113_o;
  wire n4114_o;
  wire n4115_o;
  wire n4116_o;
  wire n4117_o;
  wire n4118_o;
  wire [7:0] n4119_o;
  wire n4120_o;
  wire n4121_o;
  wire n4122_o;
  wire n4123_o;
  wire n4124_o;
  wire n4125_o;
  wire n4126_o;
  wire n4127_o;
  wire n4128_o;
  wire n4129_o;
  wire n4130_o;
  wire n4131_o;
  wire n4132_o;
  wire n4133_o;
  wire n4134_o;
  wire n4135_o;
  wire n4136_o;
  wire n4137_o;
  wire n4138_o;
  wire n4139_o;
  wire n4140_o;
  wire n4141_o;
  wire n4142_o;
  wire n4143_o;
  wire n4144_o;
  wire n4145_o;
  wire n4146_o;
  wire n4147_o;
  wire n4148_o;
  wire n4149_o;
  wire n4150_o;
  wire n4151_o;
  wire n4152_o;
  wire n4153_o;
  wire [7:0] n4154_o;
  wire n4155_o;
  wire n4156_o;
  wire n4157_o;
  wire n4158_o;
  wire n4159_o;
  wire n4160_o;
  wire n4161_o;
  wire n4162_o;
  wire n4163_o;
  wire n4164_o;
  wire n4165_o;
  wire n4166_o;
  wire n4167_o;
  wire n4168_o;
  wire n4169_o;
  wire n4170_o;
  wire n4171_o;
  wire n4172_o;
  wire n4173_o;
  wire n4174_o;
  wire n4175_o;
  wire n4176_o;
  wire n4177_o;
  wire n4178_o;
  wire n4179_o;
  wire n4180_o;
  wire n4181_o;
  wire n4182_o;
  wire n4183_o;
  wire n4184_o;
  wire n4185_o;
  wire n4186_o;
  wire n4187_o;
  wire n4188_o;
  wire [7:0] n4189_o;
  wire n4190_o;
  wire n4191_o;
  wire n4192_o;
  wire n4193_o;
  wire n4194_o;
  wire n4195_o;
  wire n4196_o;
  wire n4197_o;
  wire [1:0] n4198_o;
  reg n4199_o;
  wire [1:0] n4200_o;
  reg n4201_o;
  wire n4202_o;
  wire n4203_o;
  wire n4204_o;
  wire n4205_o;
  wire n4206_o;
  wire n4207_o;
  wire n4208_o;
  wire n4209_o;
  wire n4210_o;
  wire n4211_o;
  wire n4212_o;
  wire n4213_o;
  wire n4214_o;
  wire n4215_o;
  wire n4216_o;
  wire n4217_o;
  wire n4218_o;
  wire n4219_o;
  wire n4220_o;
  wire n4221_o;
  wire n4222_o;
  wire n4223_o;
  wire n4224_o;
  wire n4225_o;
  wire n4226_o;
  wire n4227_o;
  wire n4228_o;
  wire n4229_o;
  wire n4230_o;
  wire n4231_o;
  wire n4232_o;
  wire n4233_o;
  wire n4234_o;
  wire n4235_o;
  wire n4236_o;
  wire n4237_o;
  wire [7:0] n4238_o;
  wire n4239_o;
  wire n4240_o;
  wire n4241_o;
  wire n4242_o;
  wire n4243_o;
  wire n4244_o;
  wire n4245_o;
  wire n4246_o;
  wire [1:0] n4247_o;
  reg n4248_o;
  wire [1:0] n4249_o;
  reg n4250_o;
  wire n4251_o;
  wire n4252_o;
  assign pc_cmd = n3857_o;
  assign pc_ovr = n3860_o;
  assign reg_cmd = n3863_o;
  assign reg_addr = n3866_o;
  assign reg_din = n3869_o;
  assign n3579_o = {ins_i_param1, ins_i_param0, ins_i_cmd, ins_i_depth1, ins_i_depth0};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2032:12  */
  assign phase = n3880_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2033:12  */
  assign temp = n3871_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2033:18  */
  assign tempff = n3881_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2042:32  */
  assign n3583_o = phase + 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2041:13  */
  assign n3585_o = en ? n3583_o : 4'b1111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2041:13  */
  assign n3587_o = en ? temp : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2057:25  */
  assign n3600_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2057:40  */
  assign n3601_o = n3579_o[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2057:32  */
  assign n3602_o = {n3600_o, n3601_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2072:24  */
  assign n3603_o = n3579_o[7:4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2073:17  */
  assign n3605_o = n3603_o == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2074:17  */
  assign n3607_o = n3603_o == 4'b0110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2077:25  */
  assign n3609_o = phase == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2076:21  */
  always @*
    case (n3609_o)
      1'b1: n3612_o = 2'b11;
      default: n3612_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2076:21  */
  always @*
    case (n3609_o)
      1'b1: n3614_o = n3602_o;
      default: n3614_o = 16'b0000000000000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2075:17  */
  assign n3616_o = n3603_o == 4'b0101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2086:62  */
  assign n3617_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2084:25  */
  assign n3619_o = phase == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2088:66  */
  assign n3621_o = n3579_o[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2088:58  */
  assign n3622_o = reg_dout == n3621_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2088:44  */
  assign n3623_o = n3622_o ? 2'b01 : 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2087:25  */
  assign n3626_o = phase == 4'b0001;
  assign n3627_o = {n3626_o, n3619_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2083:21  */
  always @*
    case (n3627_o)
      2'b10: n3629_o = n3623_o;
      2'b01: n3629_o = 2'b00;
      default: n3629_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2083:21  */
  always @*
    case (n3627_o)
      2'b10: n3632_o = 2'b00;
      2'b01: n3632_o = 2'b10;
      default: n3632_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2083:21  */
  always @*
    case (n3627_o)
      2'b10: n3634_o = 8'b00000000;
      2'b01: n3634_o = n3617_o;
      default: n3634_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2082:17  */
  assign n3636_o = n3603_o == 4'b0100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2097:62  */
  assign n3637_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2093:25  */
  assign n3639_o = phase == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2100:62  */
  assign n3640_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2101:94  */
  assign n3641_o = n3579_o[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2101:77  */
  assign n3642_o = reg_dout - n3641_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2098:25  */
  assign n3644_o = phase == 4'b0001;
  assign n3645_o = {n3644_o, n3639_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2092:21  */
  always @*
    case (n3645_o)
      2'b10: n3648_o = 2'b00;
      2'b01: n3648_o = 2'b10;
      default: n3648_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2092:21  */
  always @*
    case (n3645_o)
      2'b10: n3652_o = 2'b01;
      2'b01: n3652_o = 2'b10;
      default: n3652_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2092:21  */
  always @*
    case (n3645_o)
      2'b10: n3654_o = n3640_o;
      2'b01: n3654_o = n3637_o;
      default: n3654_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2092:21  */
  always @*
    case (n3645_o)
      2'b10: n3656_o = n3642_o;
      2'b01: n3656_o = 8'b00000000;
      default: n3656_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2091:17  */
  assign n3658_o = n3603_o == 4'b0011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2110:62  */
  assign n3659_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2106:25  */
  assign n3661_o = phase == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2113:62  */
  assign n3662_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2114:95  */
  assign n3663_o = n3579_o[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2114:78  */
  assign n3664_o = reg_dout + n3663_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2111:25  */
  assign n3666_o = phase == 4'b0001;
  assign n3667_o = {n3666_o, n3661_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2105:21  */
  always @*
    case (n3667_o)
      2'b10: n3670_o = 2'b00;
      2'b01: n3670_o = 2'b10;
      default: n3670_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2105:21  */
  always @*
    case (n3667_o)
      2'b10: n3674_o = 2'b01;
      2'b01: n3674_o = 2'b10;
      default: n3674_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2105:21  */
  always @*
    case (n3667_o)
      2'b10: n3676_o = n3662_o;
      2'b01: n3676_o = n3659_o;
      default: n3676_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2105:21  */
  always @*
    case (n3667_o)
      2'b10: n3678_o = n3664_o;
      2'b01: n3678_o = 8'b00000000;
      default: n3678_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2104:17  */
  assign n3680_o = n3603_o == 4'b0010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2120:56  */
  assign n3681_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2119:25  */
  assign n3683_o = phase == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2123:56  */
  assign n3684_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2124:47  */
  assign n3685_o = n3579_o[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2121:25  */
  assign n3687_o = phase == 4'b0001;
  assign n3688_o = {n3687_o, n3683_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2118:21  */
  always @*
    case (n3688_o)
      2'b10: n3691_o = 2'b00;
      2'b01: n3691_o = 2'b10;
      default: n3691_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2118:21  */
  always @*
    case (n3688_o)
      2'b10: n3694_o = 2'b01;
      2'b01: n3694_o = 2'b00;
      default: n3694_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2118:21  */
  always @*
    case (n3688_o)
      2'b10: n3696_o = n3684_o;
      2'b01: n3696_o = n3681_o;
      default: n3696_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2118:21  */
  always @*
    case (n3688_o)
      2'b10: n3698_o = n3685_o;
      2'b01: n3698_o = 8'b00000000;
      default: n3698_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2117:17  */
  assign n3700_o = n3603_o == 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2131:56  */
  assign n3701_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2129:25  */
  assign n3703_o = phase == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2134:56  */
  assign n3704_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2139:70  */
  assign n3705_o = n3579_o[18:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2139:38  */
  assign n3706_o = {28'b0, n3705_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2141:46  */
  assign n3708_o = n3579_o[23:21];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:45  */
  assign n3709_o = n3706_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2142:33  */
  assign n3714_o = n3708_o == 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:45  */
  assign n3715_o = n3706_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2144:33  */
  assign n3720_o = n3708_o == 3'b010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:45  */
  assign n3721_o = n3706_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2147:33  */
  assign n3726_o = n3708_o == 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:45  */
  assign n3727_o = n3706_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2149:33  */
  assign n3732_o = n3708_o == 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:45  */
  assign n3733_o = n3706_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:68  */
  assign n3735_o = n3706_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:55  */
  assign n3738_o = ~n4035_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2152:33  */
  assign n3741_o = n3708_o == 3'b100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:45  */
  assign n3742_o = n3706_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:68  */
  assign n3744_o = n3706_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:55  */
  assign n3747_o = ~n4084_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2154:33  */
  assign n3750_o = n3708_o == 3'b110;
  assign n3751_o = {n3750_o, n3741_o, n3732_o, n3726_o, n3720_o, n3714_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2141:29  */
  always @*
    case (n3751_o)
      6'b100000: n3752_o = n4119_o;
      6'b010000: n3752_o = n4070_o;
      6'b001000: n3752_o = n4021_o;
      6'b000100: n3752_o = n3986_o;
      6'b000010: n3752_o = n3951_o;
      6'b000001: n3752_o = n3916_o;
      default: n3752_o = reg_dout;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2132:25  */
  assign n3754_o = phase == 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2160:56  */
  assign n3755_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2164:70  */
  assign n3756_o = n3579_o[18:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2164:38  */
  assign n3757_o = {28'b0, n3756_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2166:46  */
  assign n3759_o = n3579_o[23:21];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:45  */
  assign n3760_o = n3757_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2167:33  */
  assign n3765_o = n3759_o == 3'b010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:45  */
  assign n3766_o = n3757_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2170:33  */
  assign n3771_o = n3759_o == 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:45  */
  assign n3772_o = n3757_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:62  */
  assign n3774_o = n3757_o[2:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2173:33  */
  assign n3779_o = n3759_o == 3'b110;
  assign n3780_o = {n3779_o, n3771_o, n3765_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2166:29  */
  always @*
    case (n3780_o)
      3'b100: n3781_o = n4238_o;
      3'b010: n3781_o = n4189_o;
      3'b001: n3781_o = n4154_o;
      default: n3781_o = tempff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2158:25  */
  assign n3783_o = phase == 4'b0010;
  assign n3784_o = {n3783_o, n3754_o, n3703_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2128:21  */
  always @*
    case (n3784_o)
      3'b100: n3787_o = 2'b00;
      3'b010: n3787_o = 2'b00;
      3'b001: n3787_o = 2'b10;
      default: n3787_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2128:21  */
  always @*
    case (n3784_o)
      3'b100: n3792_o = 2'b01;
      3'b010: n3792_o = 2'b01;
      3'b001: n3792_o = 2'b10;
      default: n3792_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2128:21  */
  always @*
    case (n3784_o)
      3'b100: n3794_o = n3755_o;
      3'b010: n3794_o = n3704_o;
      3'b001: n3794_o = n3701_o;
      default: n3794_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2128:21  */
  always @*
    case (n3784_o)
      3'b100: n3796_o = n3781_o;
      3'b010: n3796_o = n3752_o;
      3'b001: n3796_o = 8'b00000000;
      default: n3796_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2128:21  */
  always @*
    case (n3784_o)
      3'b100: n3798_o = 8'b00000000;
      3'b010: n3798_o = reg_dout;
      3'b001: n3798_o = tempff;
      default: n3798_o = tempff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2127:17  */
  assign n3802_o = n3603_o == 4'b1000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2183:62  */
  assign n3803_o = n3579_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2181:25  */
  assign n3805_o = phase == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2185:82  */
  assign n3806_o = n3579_o[18:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2186:58  */
  assign n3811_o = ~n4252_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2186:44  */
  assign n3812_o = n3811_o ? 2'b01 : 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2184:25  */
  assign n3815_o = phase == 4'b0001;
  assign n3816_o = {n3815_o, n3805_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2180:21  */
  always @*
    case (n3816_o)
      2'b10: n3818_o = n3812_o;
      2'b01: n3818_o = 2'b00;
      default: n3818_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2180:21  */
  always @*
    case (n3816_o)
      2'b10: n3821_o = 2'b00;
      2'b01: n3821_o = 2'b10;
      default: n3821_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2180:21  */
  always @*
    case (n3816_o)
      2'b10: n3823_o = 8'b00000000;
      2'b01: n3823_o = n3803_o;
      default: n3823_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2179:17  */
  assign n3827_o = n3603_o == 4'b1001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2189:17  */
  assign n3829_o = n3603_o == 4'b1010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2192:25  */
  assign n3831_o = phase == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2193:25  */
  assign n3833_o = phase == 4'b0011;
  assign n3834_o = {n3833_o, n3831_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2191:21  */
  always @*
    case (n3834_o)
      2'b10: n3837_o = 2'b00;
      2'b01: n3837_o = 2'b10;
      default: n3837_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2191:21  */
  always @*
    case (n3834_o)
      2'b10: n3839_o = 8'b00000000;
      2'b01: n3839_o = tempff;
      default: n3839_o = tempff;
    endcase
  assign n3840_o = {n3829_o, n3827_o, n3802_o, n3700_o, n3680_o, n3658_o, n3636_o, n3616_o, n3607_o, n3605_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2072:13  */
  always @*
    case (n3840_o)
      10'b1000000000: n3842_o = 2'b00;
      10'b0100000000: n3842_o = n3818_o;
      10'b0010000000: n3842_o = n3787_o;
      10'b0001000000: n3842_o = n3691_o;
      10'b0000100000: n3842_o = n3670_o;
      10'b0000010000: n3842_o = n3648_o;
      10'b0000001000: n3842_o = n3629_o;
      10'b0000000100: n3842_o = n3612_o;
      10'b0000000010: n3842_o = 2'b00;
      10'b0000000001: n3842_o = 2'b00;
      default: n3842_o = n3837_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2072:13  */
  always @*
    case (n3840_o)
      10'b1000000000: n3844_o = 16'b0000000000000000;
      10'b0100000000: n3844_o = 16'b0000000000000000;
      10'b0010000000: n3844_o = 16'b0000000000000000;
      10'b0001000000: n3844_o = 16'b0000000000000000;
      10'b0000100000: n3844_o = 16'b0000000000000000;
      10'b0000010000: n3844_o = 16'b0000000000000000;
      10'b0000001000: n3844_o = 16'b0000000000000000;
      10'b0000000100: n3844_o = n3614_o;
      10'b0000000010: n3844_o = 16'b0000000000000000;
      10'b0000000001: n3844_o = 16'b0000000000000000;
      default: n3844_o = 16'b0000000000000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2072:13  */
  always @*
    case (n3840_o)
      10'b1000000000: n3846_o = 2'b00;
      10'b0100000000: n3846_o = n3821_o;
      10'b0010000000: n3846_o = n3792_o;
      10'b0001000000: n3846_o = n3694_o;
      10'b0000100000: n3846_o = n3674_o;
      10'b0000010000: n3846_o = n3652_o;
      10'b0000001000: n3846_o = n3632_o;
      10'b0000000100: n3846_o = 2'b00;
      10'b0000000010: n3846_o = 2'b00;
      10'b0000000001: n3846_o = 2'b00;
      default: n3846_o = 2'b00;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2072:13  */
  always @*
    case (n3840_o)
      10'b1000000000: n3848_o = 8'b00000000;
      10'b0100000000: n3848_o = n3823_o;
      10'b0010000000: n3848_o = n3794_o;
      10'b0001000000: n3848_o = n3696_o;
      10'b0000100000: n3848_o = n3676_o;
      10'b0000010000: n3848_o = n3654_o;
      10'b0000001000: n3848_o = n3634_o;
      10'b0000000100: n3848_o = 8'b00000000;
      10'b0000000010: n3848_o = 8'b00000000;
      10'b0000000001: n3848_o = 8'b00000000;
      default: n3848_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2072:13  */
  always @*
    case (n3840_o)
      10'b1000000000: n3850_o = 8'b00000000;
      10'b0100000000: n3850_o = 8'b00000000;
      10'b0010000000: n3850_o = n3796_o;
      10'b0001000000: n3850_o = n3698_o;
      10'b0000100000: n3850_o = n3678_o;
      10'b0000010000: n3850_o = n3656_o;
      10'b0000001000: n3850_o = 8'b00000000;
      10'b0000000100: n3850_o = 8'b00000000;
      10'b0000000010: n3850_o = 8'b00000000;
      10'b0000000001: n3850_o = 8'b00000000;
      default: n3850_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2072:13  */
  always @*
    case (n3840_o)
      10'b1000000000: n3851_o = tempff;
      10'b0100000000: n3851_o = tempff;
      10'b0010000000: n3851_o = n3798_o;
      10'b0001000000: n3851_o = tempff;
      10'b0000100000: n3851_o = tempff;
      10'b0000010000: n3851_o = tempff;
      10'b0000001000: n3851_o = tempff;
      10'b0000000100: n3851_o = tempff;
      10'b0000000010: n3851_o = tempff;
      10'b0000000001: n3851_o = tempff;
      default: n3851_o = n3839_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2071:9  */
  assign n3857_o = en ? n3842_o : 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2071:9  */
  assign n3860_o = en ? n3844_o : 16'b0000000000000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2071:9  */
  assign n3863_o = en ? n3846_o : 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2071:9  */
  assign n3866_o = en ? n3848_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2071:9  */
  assign n3869_o = en ? n3850_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2071:9  */
  assign n3871_o = en ? n3851_o : tempff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2040:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3880_q <= 4'b0000;
    else
      n3880_q <= n3585_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2040:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3881_q <= 8'b00000000;
    else
      n3881_q <= n3587_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3882_o = n3709_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3883_o = ~n3882_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3884_o = n3709_o[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3885_o = ~n3884_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3886_o = n3883_o & n3885_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3887_o = n3883_o & n3884_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3888_o = n3882_o & n3885_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3889_o = n3882_o & n3884_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3890_o = n3709_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3891_o = ~n3890_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3892_o = n3886_o & n3891_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3893_o = n3886_o & n3890_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3894_o = n3887_o & n3891_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3895_o = n3887_o & n3890_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3896_o = n3888_o & n3891_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3897_o = n3888_o & n3890_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3898_o = n3889_o & n3891_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3899_o = n3889_o & n3890_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2072:13  */
  assign n3900_o = reg_dout[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3901_o = n3892_o ? 1'b0 : n3900_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2072:13  */
  assign n3902_o = reg_dout[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3903_o = n3893_o ? 1'b0 : n3902_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2180:21  */
  assign n3904_o = reg_dout[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3905_o = n3894_o ? 1'b0 : n3904_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2185:50  */
  assign n3906_o = reg_dout[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3907_o = n3895_o ? 1'b0 : n3906_o;
  assign n3908_o = reg_dout[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3909_o = n3896_o ? 1'b0 : n3908_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2139:29  */
  assign n3910_o = reg_dout[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3911_o = n3897_o ? 1'b0 : n3910_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2055:18  */
  assign n3912_o = reg_dout[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3913_o = n3898_o ? 1'b0 : n3912_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2054:18  */
  assign n3914_o = reg_dout[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2143:37  */
  assign n3915_o = n3899_o ? 1'b0 : n3914_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2053:18  */
  assign n3916_o = {n3915_o, n3913_o, n3911_o, n3909_o, n3907_o, n3905_o, n3903_o, n3901_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3917_o = n3715_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3918_o = ~n3917_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3919_o = n3715_o[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3920_o = ~n3919_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3921_o = n3918_o & n3920_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3922_o = n3918_o & n3919_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3923_o = n3917_o & n3920_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3924_o = n3917_o & n3919_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3925_o = n3715_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3926_o = ~n3925_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3927_o = n3921_o & n3926_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3928_o = n3921_o & n3925_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3929_o = n3922_o & n3926_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3930_o = n3922_o & n3925_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3931_o = n3923_o & n3926_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3932_o = n3923_o & n3925_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3933_o = n3924_o & n3926_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3934_o = n3924_o & n3925_o;
  assign n3935_o = reg_dout[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3936_o = n3927_o ? 1'b0 : n3935_o;
  assign n3937_o = reg_dout[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3938_o = n3928_o ? 1'b0 : n3937_o;
  assign n3939_o = reg_dout[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3940_o = n3929_o ? 1'b0 : n3939_o;
  assign n3941_o = reg_dout[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3942_o = n3930_o ? 1'b0 : n3941_o;
  assign n3943_o = reg_dout[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3944_o = n3931_o ? 1'b0 : n3943_o;
  assign n3945_o = reg_dout[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3946_o = n3932_o ? 1'b0 : n3945_o;
  assign n3947_o = reg_dout[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3948_o = n3933_o ? 1'b0 : n3947_o;
  assign n3949_o = reg_dout[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2145:37  */
  assign n3950_o = n3934_o ? 1'b0 : n3949_o;
  assign n3951_o = {n3950_o, n3948_o, n3946_o, n3944_o, n3942_o, n3940_o, n3938_o, n3936_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3952_o = n3721_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3953_o = ~n3952_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3954_o = n3721_o[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3955_o = ~n3954_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3956_o = n3953_o & n3955_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3957_o = n3953_o & n3954_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3958_o = n3952_o & n3955_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3959_o = n3952_o & n3954_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3960_o = n3721_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3961_o = ~n3960_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3962_o = n3956_o & n3961_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3963_o = n3956_o & n3960_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3964_o = n3957_o & n3961_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3965_o = n3957_o & n3960_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3966_o = n3958_o & n3961_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3967_o = n3958_o & n3960_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3968_o = n3959_o & n3961_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3969_o = n3959_o & n3960_o;
  assign n3970_o = reg_dout[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3971_o = n3962_o ? 1'b1 : n3970_o;
  assign n3972_o = reg_dout[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3973_o = n3963_o ? 1'b1 : n3972_o;
  assign n3974_o = reg_dout[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3975_o = n3964_o ? 1'b1 : n3974_o;
  assign n3976_o = reg_dout[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3977_o = n3965_o ? 1'b1 : n3976_o;
  assign n3978_o = reg_dout[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3979_o = n3966_o ? 1'b1 : n3978_o;
  assign n3980_o = reg_dout[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3981_o = n3967_o ? 1'b1 : n3980_o;
  assign n3982_o = reg_dout[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3983_o = n3968_o ? 1'b1 : n3982_o;
  assign n3984_o = reg_dout[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2148:37  */
  assign n3985_o = n3969_o ? 1'b1 : n3984_o;
  assign n3986_o = {n3985_o, n3983_o, n3981_o, n3979_o, n3977_o, n3975_o, n3973_o, n3971_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3987_o = n3727_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3988_o = ~n3987_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3989_o = n3727_o[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3990_o = ~n3989_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3991_o = n3988_o & n3990_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3992_o = n3988_o & n3989_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3993_o = n3987_o & n3990_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3994_o = n3987_o & n3989_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3995_o = n3727_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3996_o = ~n3995_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3997_o = n3991_o & n3996_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3998_o = n3991_o & n3995_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n3999_o = n3992_o & n3996_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4000_o = n3992_o & n3995_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4001_o = n3993_o & n3996_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4002_o = n3993_o & n3995_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4003_o = n3994_o & n3996_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4004_o = n3994_o & n3995_o;
  assign n4005_o = reg_dout[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4006_o = n3997_o ? 1'b1 : n4005_o;
  assign n4007_o = reg_dout[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4008_o = n3998_o ? 1'b1 : n4007_o;
  assign n4009_o = reg_dout[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4010_o = n3999_o ? 1'b1 : n4009_o;
  assign n4011_o = reg_dout[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4012_o = n4000_o ? 1'b1 : n4011_o;
  assign n4013_o = reg_dout[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4014_o = n4001_o ? 1'b1 : n4013_o;
  assign n4015_o = reg_dout[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4016_o = n4002_o ? 1'b1 : n4015_o;
  assign n4017_o = reg_dout[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4018_o = n4003_o ? 1'b1 : n4017_o;
  assign n4019_o = reg_dout[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4020_o = n4004_o ? 1'b1 : n4019_o;
  assign n4021_o = {n4020_o, n4018_o, n4016_o, n4014_o, n4012_o, n4010_o, n4008_o, n4006_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:45  */
  assign n4022_o = reg_dout[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2150:37  */
  assign n4023_o = reg_dout[1];
  assign n4024_o = reg_dout[2];
  assign n4025_o = reg_dout[3];
  assign n4026_o = reg_dout[4];
  assign n4027_o = reg_dout[5];
  assign n4028_o = reg_dout[6];
  assign n4029_o = reg_dout[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:67  */
  assign n4030_o = n3735_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:67  */
  always @*
    case (n4030_o)
      2'b00: n4031_o = n4022_o;
      2'b01: n4031_o = n4023_o;
      2'b10: n4031_o = n4024_o;
      2'b11: n4031_o = n4025_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:67  */
  assign n4032_o = n3735_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:67  */
  always @*
    case (n4032_o)
      2'b00: n4033_o = n4026_o;
      2'b01: n4033_o = n4027_o;
      2'b10: n4033_o = n4028_o;
      2'b11: n4033_o = n4029_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:67  */
  assign n4034_o = n3735_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:67  */
  assign n4035_o = n4034_o ? n4033_o : n4031_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4036_o = n3733_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4037_o = ~n4036_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4038_o = n3733_o[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4039_o = ~n4038_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4040_o = n4037_o & n4039_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4041_o = n4037_o & n4038_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4042_o = n4036_o & n4039_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4043_o = n4036_o & n4038_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4044_o = n3733_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4045_o = ~n4044_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4046_o = n4040_o & n4045_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4047_o = n4040_o & n4044_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4048_o = n4041_o & n4045_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4049_o = n4041_o & n4044_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4050_o = n4042_o & n4045_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4051_o = n4042_o & n4044_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4052_o = n4043_o & n4045_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4053_o = n4043_o & n4044_o;
  assign n4054_o = reg_dout[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4055_o = n4046_o ? n3738_o : n4054_o;
  assign n4056_o = reg_dout[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4057_o = n4047_o ? n3738_o : n4056_o;
  assign n4058_o = reg_dout[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4059_o = n4048_o ? n3738_o : n4058_o;
  assign n4060_o = reg_dout[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4061_o = n4049_o ? n3738_o : n4060_o;
  assign n4062_o = reg_dout[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4063_o = n4050_o ? n3738_o : n4062_o;
  assign n4064_o = reg_dout[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4065_o = n4051_o ? n3738_o : n4064_o;
  assign n4066_o = reg_dout[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4067_o = n4052_o ? n3738_o : n4066_o;
  assign n4068_o = reg_dout[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4069_o = n4053_o ? n3738_o : n4068_o;
  assign n4070_o = {n4069_o, n4067_o, n4065_o, n4063_o, n4061_o, n4059_o, n4057_o, n4055_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:45  */
  assign n4071_o = reg_dout[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2153:37  */
  assign n4072_o = reg_dout[1];
  assign n4073_o = reg_dout[2];
  assign n4074_o = reg_dout[3];
  assign n4075_o = reg_dout[4];
  assign n4076_o = reg_dout[5];
  assign n4077_o = reg_dout[6];
  assign n4078_o = reg_dout[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:67  */
  assign n4079_o = n3744_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:67  */
  always @*
    case (n4079_o)
      2'b00: n4080_o = n4071_o;
      2'b01: n4080_o = n4072_o;
      2'b10: n4080_o = n4073_o;
      2'b11: n4080_o = n4074_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:67  */
  assign n4081_o = n3744_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:67  */
  always @*
    case (n4081_o)
      2'b00: n4082_o = n4075_o;
      2'b01: n4082_o = n4076_o;
      2'b10: n4082_o = n4077_o;
      2'b11: n4082_o = n4078_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:67  */
  assign n4083_o = n3744_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:67  */
  assign n4084_o = n4083_o ? n4082_o : n4080_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4085_o = n3742_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4086_o = ~n4085_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4087_o = n3742_o[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4088_o = ~n4087_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4089_o = n4086_o & n4088_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4090_o = n4086_o & n4087_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4091_o = n4085_o & n4088_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4092_o = n4085_o & n4087_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4093_o = n3742_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4094_o = ~n4093_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4095_o = n4089_o & n4094_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4096_o = n4089_o & n4093_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4097_o = n4090_o & n4094_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4098_o = n4090_o & n4093_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4099_o = n4091_o & n4094_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4100_o = n4091_o & n4093_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4101_o = n4092_o & n4094_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4102_o = n4092_o & n4093_o;
  assign n4103_o = reg_dout[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4104_o = n4095_o ? n3747_o : n4103_o;
  assign n4105_o = reg_dout[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4106_o = n4096_o ? n3747_o : n4105_o;
  assign n4107_o = reg_dout[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4108_o = n4097_o ? n3747_o : n4107_o;
  assign n4109_o = reg_dout[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4110_o = n4098_o ? n3747_o : n4109_o;
  assign n4111_o = reg_dout[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4112_o = n4099_o ? n3747_o : n4111_o;
  assign n4113_o = reg_dout[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4114_o = n4100_o ? n3747_o : n4113_o;
  assign n4115_o = reg_dout[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4116_o = n4101_o ? n3747_o : n4115_o;
  assign n4117_o = reg_dout[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2155:37  */
  assign n4118_o = n4102_o ? n3747_o : n4117_o;
  assign n4119_o = {n4118_o, n4116_o, n4114_o, n4112_o, n4110_o, n4108_o, n4106_o, n4104_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4120_o = n3760_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4121_o = ~n4120_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4122_o = n3760_o[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4123_o = ~n4122_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4124_o = n4121_o & n4123_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4125_o = n4121_o & n4122_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4126_o = n4120_o & n4123_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4127_o = n4120_o & n4122_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4128_o = n3760_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4129_o = ~n4128_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4130_o = n4124_o & n4129_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4131_o = n4124_o & n4128_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4132_o = n4125_o & n4129_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4133_o = n4125_o & n4128_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4134_o = n4126_o & n4129_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4135_o = n4126_o & n4128_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4136_o = n4127_o & n4129_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4137_o = n4127_o & n4128_o;
  assign n4138_o = tempff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4139_o = n4130_o ? 1'b1 : n4138_o;
  assign n4140_o = tempff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4141_o = n4131_o ? 1'b1 : n4140_o;
  assign n4142_o = tempff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4143_o = n4132_o ? 1'b1 : n4142_o;
  assign n4144_o = tempff[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4145_o = n4133_o ? 1'b1 : n4144_o;
  assign n4146_o = tempff[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4147_o = n4134_o ? 1'b1 : n4146_o;
  assign n4148_o = tempff[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4149_o = n4135_o ? 1'b1 : n4148_o;
  assign n4150_o = tempff[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4151_o = n4136_o ? 1'b1 : n4150_o;
  assign n4152_o = tempff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2168:37  */
  assign n4153_o = n4137_o ? 1'b1 : n4152_o;
  assign n4154_o = {n4153_o, n4151_o, n4149_o, n4147_o, n4145_o, n4143_o, n4141_o, n4139_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4155_o = n3766_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4156_o = ~n4155_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4157_o = n3766_o[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4158_o = ~n4157_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4159_o = n4156_o & n4158_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4160_o = n4156_o & n4157_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4161_o = n4155_o & n4158_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4162_o = n4155_o & n4157_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4163_o = n3766_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4164_o = ~n4163_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4165_o = n4159_o & n4164_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4166_o = n4159_o & n4163_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4167_o = n4160_o & n4164_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4168_o = n4160_o & n4163_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4169_o = n4161_o & n4164_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4170_o = n4161_o & n4163_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4171_o = n4162_o & n4164_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4172_o = n4162_o & n4163_o;
  assign n4173_o = tempff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4174_o = n4165_o ? 1'b0 : n4173_o;
  assign n4175_o = tempff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4176_o = n4166_o ? 1'b0 : n4175_o;
  assign n4177_o = tempff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4178_o = n4167_o ? 1'b0 : n4177_o;
  assign n4179_o = tempff[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4180_o = n4168_o ? 1'b0 : n4179_o;
  assign n4181_o = tempff[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4182_o = n4169_o ? 1'b0 : n4181_o;
  assign n4183_o = tempff[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4184_o = n4170_o ? 1'b0 : n4183_o;
  assign n4185_o = tempff[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4186_o = n4171_o ? 1'b0 : n4185_o;
  assign n4187_o = tempff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4188_o = n4172_o ? 1'b0 : n4187_o;
  assign n4189_o = {n4188_o, n4186_o, n4184_o, n4182_o, n4180_o, n4178_o, n4176_o, n4174_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:45  */
  assign n4190_o = tempff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2171:37  */
  assign n4191_o = tempff[1];
  assign n4192_o = tempff[2];
  assign n4193_o = tempff[3];
  assign n4194_o = tempff[4];
  assign n4195_o = tempff[5];
  assign n4196_o = tempff[6];
  assign n4197_o = tempff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:61  */
  assign n4198_o = n3774_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:61  */
  always @*
    case (n4198_o)
      2'b00: n4199_o = n4190_o;
      2'b01: n4199_o = n4191_o;
      2'b10: n4199_o = n4192_o;
      2'b11: n4199_o = n4193_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:61  */
  assign n4200_o = n3774_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:61  */
  always @*
    case (n4200_o)
      2'b00: n4201_o = n4194_o;
      2'b01: n4201_o = n4195_o;
      2'b10: n4201_o = n4196_o;
      2'b11: n4201_o = n4197_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:61  */
  assign n4202_o = n3774_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:61  */
  assign n4203_o = n4202_o ? n4201_o : n4199_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4204_o = n3772_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4205_o = ~n4204_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4206_o = n3772_o[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4207_o = ~n4206_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4208_o = n4205_o & n4207_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4209_o = n4205_o & n4206_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4210_o = n4204_o & n4207_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4211_o = n4204_o & n4206_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4212_o = n3772_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4213_o = ~n4212_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4214_o = n4208_o & n4213_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4215_o = n4208_o & n4212_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4216_o = n4209_o & n4213_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4217_o = n4209_o & n4212_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4218_o = n4210_o & n4213_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4219_o = n4210_o & n4212_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4220_o = n4211_o & n4213_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4221_o = n4211_o & n4212_o;
  assign n4222_o = tempff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4223_o = n4214_o ? n4203_o : n4222_o;
  assign n4224_o = tempff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4225_o = n4215_o ? n4203_o : n4224_o;
  assign n4226_o = tempff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4227_o = n4216_o ? n4203_o : n4226_o;
  assign n4228_o = tempff[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4229_o = n4217_o ? n4203_o : n4228_o;
  assign n4230_o = tempff[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4231_o = n4218_o ? n4203_o : n4230_o;
  assign n4232_o = tempff[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4233_o = n4219_o ? n4203_o : n4232_o;
  assign n4234_o = tempff[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4235_o = n4220_o ? n4203_o : n4234_o;
  assign n4236_o = tempff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4237_o = n4221_o ? n4203_o : n4236_o;
  assign n4238_o = {n4237_o, n4235_o, n4233_o, n4231_o, n4229_o, n4227_o, n4225_o, n4223_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:45  */
  assign n4239_o = reg_dout[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2174:37  */
  assign n4240_o = reg_dout[1];
  assign n4241_o = reg_dout[2];
  assign n4242_o = reg_dout[3];
  assign n4243_o = reg_dout[4];
  assign n4244_o = reg_dout[5];
  assign n4245_o = reg_dout[6];
  assign n4246_o = reg_dout[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2185:49  */
  assign n4247_o = n3806_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2185:49  */
  always @*
    case (n4247_o)
      2'b00: n4248_o = n4239_o;
      2'b01: n4248_o = n4240_o;
      2'b10: n4248_o = n4241_o;
      2'b11: n4248_o = n4242_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2185:49  */
  assign n4249_o = n3806_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2185:49  */
  always @*
    case (n4249_o)
      2'b00: n4250_o = n4243_o;
      2'b01: n4250_o = n4244_o;
      2'b10: n4250_o = n4245_o;
      2'b11: n4250_o = n4246_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2185:49  */
  assign n4251_o = n3806_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2185:49  */
  assign n4252_o = n4251_o ? n4250_o : n4248_o;
endmodule

module programcounterif
  (input  clk,
   input  rst,
   input  [1:0] cmd,
   input  [15:0] ovr,
   output [15:0] pc);
  wire [15:0] i1;
  wire n3554_o;
  wire [15:0] n3556_o;
  wire n3558_o;
  wire [15:0] n3560_o;
  wire n3562_o;
  wire n3564_o;
  wire [2:0] n3565_o;
  reg [15:0] n3566_o;
  wire [15:0] n3572_o;
  reg [15:0] n3573_q;
  assign pc = i1;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2230:12  */
  assign i1 = n3573_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2237:17  */
  assign n3554_o = |(cmd);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2240:34  */
  assign n3556_o = i1 + 16'b0000000000000001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2239:21  */
  assign n3558_o = cmd == 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2242:34  */
  assign n3560_o = i1 + 16'b0000000000000010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2241:21  */
  assign n3562_o = cmd == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2243:21  */
  assign n3564_o = cmd == 2'b11;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:977:22  */
  assign n3565_o = {n3564_o, n3562_o, n3558_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2238:17  */
  always @*
    case (n3565_o)
      3'b100: n3566_o = ovr;
      3'b010: n3566_o = n3560_o;
      3'b001: n3566_o = n3556_o;
      default: n3566_o = i1;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2236:9  */
  assign n3572_o = n3554_o ? n3566_o : i1;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2236:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3573_q <= 16'b0000000000000000;
    else
      n3573_q <= n3572_o;
endmodule

module serialinstructionif
  (input  clk,
   input  rst,
   input  [7:0] dmi,
   input  pre,
   input  sta,
   input  [15:0] cpc,
   output [7:0] doe,
   output [7:0] dmo,
   output [1:0] ins_depth0,
   output [1:0] ins_depth1,
   output [3:0] ins_cmd,
   output [7:0] ins_param0,
   output [7:0] ins_param1);
  wire [1:0] n3507_o;
  wire [1:0] n3508_o;
  wire [3:0] n3509_o;
  wire [7:0] n3510_o;
  wire [7:0] n3511_o;
  wire [1:0] cmd;
  wire [15:0] addr;
  wire [23:0] dso;
  wire [1:0] n3512_o;
  wire [7:0] smif_doe;
  wire [7:0] smif_dmo;
  wire [23:0] smif_dso;
  wire [1:0] n3526_o;
  wire [1:0] n3528_o;
  wire [3:0] n3535_o;
  wire [3:0] n3538_o;
  wire [7:0] n3543_o;
  wire [7:0] n3545_o;
  wire [21:0] n3547_o;
  wire [23:0] n3548_o;
  wire [3:0] n3550_data; // mem_rd
  assign doe = smif_doe;
  assign dmo = smif_dmo;
  assign ins_depth0 = n3507_o;
  assign ins_depth1 = n3508_o;
  assign ins_cmd = n3509_o;
  assign ins_param0 = n3510_o;
  assign ins_param1 = n3511_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2408:21  */
  assign n3507_o = n3548_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2383:9  */
  assign n3508_o = n3548_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2377:9  */
  assign n3509_o = n3548_o[7:4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2376:9  */
  assign n3510_o = n3548_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2373:9  */
  assign n3511_o = n3548_o[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2783:12  */
  assign cmd = n3512_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2784:12  */
  assign addr = cpc; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2785:12  */
  assign dso = smif_dso; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2787:16  */
  assign n3512_o = {sta, pre};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2790:5  */
  serialmemorymasterif smif (
    .clk(clk),
    .rst(rst),
    .dmi(dmi),
    .cmd(cmd),
    .addr(addr),
    .doe(smif_doe),
    .dmo(smif_dmo),
    .dso(smif_dso));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:979:32  */
  assign n3526_o = dso[23:22];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:980:32  */
  assign n3528_o = dso[21:20];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:951:50  */
  assign n3535_o = dso[19:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:951:29  */
  assign n3538_o = 4'b1111 - n3535_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:982:23  */
  assign n3543_o = dso[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:983:23  */
  assign n3545_o = dso[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:913:14  */
  assign n3547_o = {n3545_o, n3543_o, n3550_data, n3528_o};
  assign n3548_o = {n3547_o, n3526_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2799:21  */
  reg [3:0] n3549[15:0] ; // memory
  initial begin
    n3549[15] = 4'b0000;
    n3549[14] = 4'b0001;
    n3549[13] = 4'b0010;
    n3549[12] = 4'b0011;
    n3549[11] = 4'b0100;
    n3549[10] = 4'b0101;
    n3549[9] = 4'b0110;
    n3549[8] = 4'b0111;
    n3549[7] = 4'b1000;
    n3549[6] = 4'b1001;
    n3549[5] = 4'b1010;
    n3549[4] = 4'b0000;
    n3549[3] = 4'b0000;
    n3549[2] = 4'b0000;
    n3549[1] = 4'b0000;
    n3549[0] = 4'b0000;
    end
  assign n3550_data = n3549[n3538_o];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:951:29  */
endmodule

module addressresolutionif
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] din_a,
   input  [7:0] din_b,
   input  [1:0] ins_i_depth0,
   input  [1:0] ins_i_depth1,
   input  [3:0] ins_i_cmd,
   input  [7:0] ins_i_param0,
   input  [7:0] ins_i_param1,
   output [1:0] flag,
   output [7:0] addr_a,
   output [7:0] addr_b,
   output [1:0] ins_o_depth0,
   output [1:0] ins_o_depth1,
   output [3:0] ins_o_cmd,
   output [7:0] ins_o_param0,
   output [7:0] ins_o_param1);
  wire [23:0] n3322_o;
  wire [1:0] n3324_o;
  wire [1:0] n3325_o;
  wire [3:0] n3326_o;
  wire [7:0] n3327_o;
  wire [7:0] n3328_o;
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
  wire [7:0] are0_addr;
  wire [7:0] are0_o_p;
  wire [7:0] are1_addr;
  wire [7:0] are1_o_p;
  wire endedge_o;
  wire n3334_o;
  wire [7:0] n3340_o;
  wire [7:0] n3341_o;
  wire [7:0] n3342_o;
  wire [7:0] n3343_o;
  wire [1:0] n3346_o;
  wire [1:0] n3348_o;
  wire [3:0] n3350_o;
  wire n3371_o;
  wire n3374_o;
  wire n3377_o;
  wire n3380_o;
  wire n3383_o;
  wire n3386_o;
  wire n3389_o;
  wire n3392_o;
  wire n3395_o;
  wire n3398_o;
  wire n3401_o;
  wire [10:0] n3402_o;
  reg [3:0] n3404_o;
  wire [3:0] n3408_o;
  wire [7:0] n3409_o;
  wire [15:0] n3410_o;
  wire [23:0] n3411_o;
  wire [1:0] n3421_o;
  wire [1:0] n3423_o;
  wire [3:0] n3430_o;
  wire [3:0] n3433_o;
  wire [7:0] n3438_o;
  wire [7:0] n3440_o;
  wire [21:0] n3442_o;
  wire [23:0] n3443_o;
  wire [3:0] n3467_o;
  wire n3469_o;
  wire n3470_o;
  wire n3471_o;
  wire [3:0] n3474_o;
  wire n3476_o;
  wire n3477_o;
  wire n3478_o;
  wire [1:0] n3481_o;
  wire n3483_o;
  wire n3484_o;
  wire n3485_o;
  wire n3486_o;
  wire [1:0] n3488_o;
  wire n3490_o;
  wire n3491_o;
  wire n3492_o;
  wire n3493_o;
  wire [1:0] n3494_o;
  wire [7:0] n3495_o;
  wire [1:0] n3496_o;
  wire [7:0] n3497_o;
  reg n3498_q;
  wire [1:0] n3499_o;
  wire [23:0] n3500_o;
  reg [23:0] n3501_q;
  wire [3:0] n3503_data; // mem_rd
  assign flag = n3499_o;
  assign addr_a = are0_addr;
  assign addr_b = are1_addr;
  assign ins_o_depth0 = n3324_o;
  assign ins_o_depth1 = n3325_o;
  assign ins_o_cmd = n3326_o;
  assign ins_o_param0 = n3327_o;
  assign ins_o_param1 = n3328_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4077:13  */
  assign n3322_o = {ins_i_param1, ins_i_param0, ins_i_cmd, ins_i_depth1, ins_i_depth0};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4077:13  */
  assign n3324_o = n3501_q[1:0];
  assign n3325_o = n3501_q[3:2];
  assign n3326_o = n3501_q[7:4];
  assign n3327_o = n3501_q[15:8];
  assign n3328_o = n3501_q[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2388:12  */
  assign rerst = n3334_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2388:19  */
  assign recycle = endedge_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2390:12  */
  assign en_0 = n3486_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2391:12  */
  assign i_d_0 = n3494_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2392:12  */
  assign i_p_0 = n3495_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2393:12  */
  assign o_p_0 = are0_o_p; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2395:12  */
  assign en_1 = n3493_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2396:12  */
  assign i_d_1 = n3496_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2397:12  */
  assign i_p_1 = n3497_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2398:12  */
  assign o_p_1 = are1_o_p; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2400:12  */
  assign endl = n3498_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2403:5  */
  addressresolutionengine are0 (
    .clk(clk),
    .rst(rerst),
    .en(en_0),
    .din(din_a),
    .i_d(i_d_0),
    .i_p(i_p_0),
    .addr(are0_addr),
    .o_p(are0_o_p));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2414:5  */
  addressresolutionengine are1 (
    .clk(clk),
    .rst(rerst),
    .en(en_1),
    .din(din_b),
    .i_d(i_d_1),
    .i_p(i_p_1),
    .addr(are1_addr),
    .o_p(are1_o_p));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2427:5  */
  edge_444d4678962b430a220e65fc651441febdde9a5b endedge (
    .clk(clk),
    .i(en),
    .o(endedge_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2435:21  */
  assign n3334_o = rst | recycle;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2449:30  */
  assign n3340_o = en_0 ? o_p_0 : n3341_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2449:57  */
  assign n3341_o = n3322_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2450:30  */
  assign n3342_o = en_1 ? o_p_1 : n3343_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2450:57  */
  assign n3343_o = n3322_o[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2453:42  */
  assign n3346_o = n3322_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2454:42  */
  assign n3348_o = n3322_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2455:31  */
  assign n3350_o = n3322_o[7:4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:957:17  */
  assign n3371_o = n3350_o == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:958:17  */
  assign n3374_o = n3350_o == 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:959:17  */
  assign n3377_o = n3350_o == 4'b0010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:960:17  */
  assign n3380_o = n3350_o == 4'b0011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:961:17  */
  assign n3383_o = n3350_o == 4'b0100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:962:17  */
  assign n3386_o = n3350_o == 4'b0101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:963:17  */
  assign n3389_o = n3350_o == 4'b0110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:964:17  */
  assign n3392_o = n3350_o == 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:965:17  */
  assign n3395_o = n3350_o == 4'b1000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:966:17  */
  assign n3398_o = n3350_o == 4'b1001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:967:17  */
  assign n3401_o = n3350_o == 4'b1010;
  assign n3402_o = {n3401_o, n3398_o, n3395_o, n3392_o, n3389_o, n3386_o, n3383_o, n3380_o, n3377_o, n3374_o, n3371_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:956:13  */
  always @*
    case (n3402_o)
      11'b10000000000: n3404_o = 4'b1010;
      11'b01000000000: n3404_o = 4'b1001;
      11'b00100000000: n3404_o = 4'b1000;
      11'b00010000000: n3404_o = 4'b0111;
      11'b00001000000: n3404_o = 4'b0110;
      11'b00000100000: n3404_o = 4'b0101;
      11'b00000010000: n3404_o = 4'b0100;
      11'b00000001000: n3404_o = 4'b0011;
      11'b00000000100: n3404_o = 4'b0010;
      11'b00000000010: n3404_o = 4'b0001;
      11'b00000000001: n3404_o = 4'b0000;
      default: n3404_o = 4'bX;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1010:27  */
  assign n3408_o = {n3346_o, n3348_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1010:35  */
  assign n3409_o = {n3408_o, n3404_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1010:42  */
  assign n3410_o = {n3409_o, n3340_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1010:50  */
  assign n3411_o = {n3410_o, n3342_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:979:32  */
  assign n3421_o = n3411_o[23:22];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:980:32  */
  assign n3423_o = n3411_o[21:20];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:951:50  */
  assign n3430_o = n3411_o[19:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:951:29  */
  assign n3433_o = 4'b1111 - n3430_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:982:23  */
  assign n3438_o = n3411_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:983:23  */
  assign n3440_o = n3411_o[7:0];
  assign n3442_o = {n3440_o, n3438_o, n3503_data, n3423_o};
  assign n3443_o = {n3442_o, n3421_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2463:31  */
  assign n3467_o = n3501_q[7:4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2463:35  */
  assign n3469_o = n3467_o == 4'b0110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2463:41  */
  assign n3470_o = endl & n3469_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2463:20  */
  assign n3471_o = n3470_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2464:31  */
  assign n3474_o = n3501_q[7:4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2464:35  */
  assign n3476_o = n3474_o == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2464:41  */
  assign n3477_o = endl & n3476_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2464:20  */
  assign n3478_o = n3477_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2466:28  */
  assign n3481_o = n3322_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2466:35  */
  assign n3483_o = n3481_o == 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2466:43  */
  assign n3484_o = |(n3499_o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2466:39  */
  assign n3485_o = n3483_o | n3484_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2466:17  */
  assign n3486_o = n3485_o ? 1'b0 : en;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2467:28  */
  assign n3488_o = n3322_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2467:35  */
  assign n3490_o = n3488_o == 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2467:43  */
  assign n3491_o = |(n3499_o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2467:39  */
  assign n3492_o = n3490_o | n3491_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2467:17  */
  assign n3493_o = n3492_o ? 1'b0 : en;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2469:20  */
  assign n3494_o = n3322_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2470:20  */
  assign n3495_o = n3322_o[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2472:20  */
  assign n3496_o = n3322_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2473:20  */
  assign n3497_o = n3322_o[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2445:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3498_q <= 1'b0;
    else
      n3498_q <= en;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2442:9  */
  assign n3499_o = {n3471_o, n3478_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2445:9  */
  assign n3500_o = en ? n3443_o : n3501_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2445:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3501_q <= 24'b000000000000000000000000;
    else
      n3501_q <= n3500_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:2434:20  */
  reg [3:0] n3502[15:0] ; // memory
  initial begin
    n3502[15] = 4'b0000;
    n3502[14] = 4'b0001;
    n3502[13] = 4'b0010;
    n3502[12] = 4'b0011;
    n3502[11] = 4'b0100;
    n3502[10] = 4'b0101;
    n3502[9] = 4'b0110;
    n3502[8] = 4'b0111;
    n3502[7] = 4'b1000;
    n3502[6] = 4'b1001;
    n3502[5] = 4'b1010;
    n3502[4] = 4'b0000;
    n3502[3] = 4'b0000;
    n3502[2] = 4'b0000;
    n3502[1] = 4'b0000;
    n3502[0] = 4'b0000;
    end
  assign n3503_data = n3502[n3433_o];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:951:29  */
endmodule

module bitwiseoperationsengine
  (input  clk,
   input  rst,
   input  mmmu,
   input  [7:0] mmmx,
   input  [7:0] mmma,
   input  [7:0] mmmb,
   output mmsu,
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
  wire n2971_o;
  wire [1:0] n2973_o;
  wire n2976_o;
  wire n2978_o;
  wire n2980_o;
  wire [3:0] n2981_o;
  reg [1:0] n2985_o;
  wire n2989_o;
  wire n2991_o;
  wire [7:0] n2992_o;
  wire n2994_o;
  wire [7:0] n2995_o;
  wire n2997_o;
  wire [7:0] n2998_o;
  wire n3000_o;
  wire [7:0] n3001_o;
  wire n3003_o;
  wire [7:0] n3004_o;
  wire [7:0] n3005_o;
  wire n3007_o;
  wire [7:0] n3008_o;
  wire [7:0] n3009_o;
  wire n3011_o;
  wire [7:0] n3012_o;
  wire [7:0] n3013_o;
  wire n3015_o;
  wire [7:0] n3016_o;
  wire n3018_o;
  wire [7:0] n3019_o;
  wire [7:0] n3020_o;
  wire n3022_o;
  wire [2:0] n3023_o;
  wire [30:0] n3024_o;
  wire [7:0] n3025_o;
  wire n3027_o;
  wire [2:0] n3028_o;
  wire [30:0] n3029_o;
  wire [7:0] n3030_o;
  wire n3032_o;
  wire [2:0] n3033_o;
  wire [30:0] n3034_o;
  wire n3037_o;
  wire [2:0] n3038_o;
  wire [30:0] n3039_o;
  wire n3042_o;
  wire [2:0] n3043_o;
  wire [30:0] n3044_o;
  wire [7:0] n3045_o;
  wire n3047_o;
  wire n3048_o;
  wire [7:0] n3050_o;
  wire n3052_o;
  wire n3053_o;
  wire [7:0] n3055_o;
  wire n3057_o;
  wire n3058_o;
  wire [7:0] n3060_o;
  wire n3062_o;
  wire n3063_o;
  wire n3064_o;
  wire [7:0] n3066_o;
  wire n3068_o;
  wire n3069_o;
  wire n3070_o;
  wire [7:0] n3072_o;
  wire n3074_o;
  wire n3075_o;
  wire n3076_o;
  wire [7:0] n3078_o;
  wire n3080_o;
  wire n3081_o;
  wire n3082_o;
  wire n3083_o;
  wire n3084_o;
  wire n3085_o;
  wire n3086_o;
  wire n3087_o;
  wire n3088_o;
  wire [7:0] n3091_o;
  wire [7:0] n3093_o;
  wire [7:0] n3095_o;
  wire [7:0] n3097_o;
  wire [7:0] n3099_o;
  wire [7:0] n3101_o;
  wire [7:0] n3103_o;
  wire [7:0] n3105_o;
  wire n3107_o;
  wire n3108_o;
  wire n3109_o;
  wire n3110_o;
  wire n3111_o;
  wire n3112_o;
  wire n3113_o;
  wire n3114_o;
  wire n3115_o;
  wire [7:0] n3118_o;
  wire [7:0] n3120_o;
  wire [7:0] n3122_o;
  wire [7:0] n3124_o;
  wire [7:0] n3126_o;
  wire [7:0] n3128_o;
  wire [7:0] n3130_o;
  wire [7:0] n3132_o;
  wire n3134_o;
  wire n3135_o;
  wire [7:0] n3137_o;
  wire n3138_o;
  wire [7:0] n3140_o;
  wire [7:0] n3141_o;
  wire n3142_o;
  wire [7:0] n3144_o;
  wire [7:0] n3145_o;
  wire n3146_o;
  wire [7:0] n3148_o;
  wire [7:0] n3149_o;
  wire n3150_o;
  wire [7:0] n3152_o;
  wire [7:0] n3153_o;
  wire n3154_o;
  wire [7:0] n3156_o;
  wire [7:0] n3157_o;
  wire n3158_o;
  wire [7:0] n3160_o;
  wire [7:0] n3161_o;
  wire n3162_o;
  wire [7:0] n3164_o;
  wire [7:0] n3165_o;
  wire n3167_o;
  wire n3168_o;
  wire n3169_o;
  wire [1:0] n3170_o;
  wire n3171_o;
  wire [2:0] n3172_o;
  wire n3173_o;
  wire [3:0] n3174_o;
  wire n3175_o;
  wire [4:0] n3176_o;
  wire n3177_o;
  wire [5:0] n3178_o;
  wire n3179_o;
  wire [6:0] n3180_o;
  wire n3181_o;
  wire [7:0] n3182_o;
  wire n3184_o;
  wire [3:0] n3185_o;
  wire [3:0] n3186_o;
  wire [7:0] n3187_o;
  wire n3189_o;
  wire n3190_o;
  wire n3191_o;
  wire n3192_o;
  wire n3193_o;
  wire n3194_o;
  wire n3195_o;
  wire n3196_o;
  wire n3197_o;
  wire [3:0] n3198_o;
  wire [3:0] n3199_o;
  wire [7:0] n3200_o;
  wire n3202_o;
  wire n3203_o;
  wire n3204_o;
  wire n3205_o;
  wire n3206_o;
  wire n3207_o;
  wire n3208_o;
  wire n3209_o;
  wire n3210_o;
  wire n3211_o;
  wire n3212_o;
  wire n3213_o;
  wire n3214_o;
  wire n3215_o;
  wire n3216_o;
  wire n3217_o;
  wire n3218_o;
  wire n3219_o;
  wire n3220_o;
  wire n3221_o;
  wire n3222_o;
  wire n3223_o;
  wire [7:0] n3226_o;
  wire [7:0] n3228_o;
  wire [7:0] n3230_o;
  wire [7:0] n3232_o;
  wire [7:0] n3234_o;
  wire [7:0] n3236_o;
  wire [7:0] n3238_o;
  wire n3240_o;
  wire n3241_o;
  wire [7:0] n3243_o;
  wire n3245_o;
  wire n3246_o;
  wire [7:0] n3248_o;
  wire n3250_o;
  wire n3251_o;
  wire [7:0] n3253_o;
  wire n3255_o;
  wire n3256_o;
  wire [7:0] n3258_o;
  wire n3260_o;
  wire n3261_o;
  wire [7:0] n3263_o;
  wire n3265_o;
  wire n3266_o;
  wire [7:0] n3268_o;
  wire n3270_o;
  wire n3271_o;
  wire [7:0] n3273_o;
  wire n3275_o;
  wire n3276_o;
  wire [7:0] n3278_o;
  wire n3280_o;
  wire [34:0] n3281_o;
  reg [7:0] n3282_o;
  wire n3284_o;
  wire n3286_o;
  wire [3:0] n3287_o;
  reg n3290_o;
  reg [7:0] n3293_o;
  reg [7:0] n3296_o;
  reg [7:0] n3298_o;
  reg [7:0] n3300_o;
  reg [7:0] n3302_o;
  reg [1:0] n3304_q;
  reg [7:0] n3305_q;
  reg [7:0] n3306_q;
  reg [7:0] n3307_q;
  reg [7:0] n3308_q;
  wire [7:0] n3309_o;
  wire [2:0] n3311_o;
  wire [7:0] n3312_o;
  wire [7:0] n3313_o;
  wire [7:0] n3314_o;
  wire [2:0] n3316_o;
  wire [7:0] n3317_o;
  wire [7:0] n3318_o;
  assign mmsu = n3290_o;
  assign mmmq = n3293_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4066:16  */
  assign s = n3304_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4066:19  */
  assign sn = n2985_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4069:16  */
  assign q = n3296_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4069:19  */
  assign qff = n3305_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4070:16  */
  assign x = n3298_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4070:19  */
  assign xff = n3306_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4071:16  */
  assign a = n3300_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4071:19  */
  assign aff = n3307_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4072:16  */
  assign b = n3302_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4072:19  */
  assign bff = n3308_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4097:17  */
  assign n2971_o = s == 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4098:38  */
  assign n2973_o = mmmu ? 2'b10 : 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4098:17  */
  assign n2976_o = s == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4099:17  */
  assign n2978_o = s == 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4100:17  */
  assign n2980_o = s == 2'b11;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2981_o = {n2980_o, n2978_o, n2976_o, n2971_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4096:13  */
  always @*
    case (n2981_o)
      4'b1000: n2985_o = 2'b00;
      4'b0100: n2985_o = 2'b11;
      4'b0010: n2985_o = n2973_o;
      4'b0001: n2985_o = 2'b01;
      default: n2985_o = s;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4117:17  */
  assign n2989_o = s == 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4122:17  */
  assign n2991_o = s == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4130:48  */
  assign n2992_o = aff & bff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4130:25  */
  assign n2994_o = xff == 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4131:48  */
  assign n2995_o = aff | bff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4131:25  */
  assign n2997_o = xff == 8'b00000001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4132:48  */
  assign n2998_o = aff ^ bff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4132:25  */
  assign n3000_o = xff == 8'b00000010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4133:44  */
  assign n3001_o = ~aff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4133:25  */
  assign n3003_o = xff == 8'b00000011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4134:53  */
  assign n3004_o = aff & bff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4134:44  */
  assign n3005_o = ~n3004_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4134:25  */
  assign n3007_o = xff == 8'b00000100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4135:53  */
  assign n3008_o = aff | bff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4135:44  */
  assign n3009_o = ~n3008_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4135:25  */
  assign n3011_o = xff == 8'b00000101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4136:53  */
  assign n3012_o = aff ^ bff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4136:44  */
  assign n3013_o = ~n3012_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4136:25  */
  assign n3015_o = xff == 8'b00000110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4137:44  */
  assign n3016_o = ~bff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4137:25  */
  assign n3018_o = xff == 8'b00000111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4138:52  */
  assign n3019_o = ~bff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4138:48  */
  assign n3020_o = aff & n3019_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4138:25  */
  assign n3022_o = xff == 8'b00001000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4143:82  */
  assign n3023_o = bff[2:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4143:59  */
  assign n3024_o = {28'b0, n3023_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4143:33  */
  assign n3025_o = aff << n3024_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4141:25  */
  assign n3027_o = xff == 8'b00001001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4147:83  */
  assign n3028_o = bff[2:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4147:60  */
  assign n3029_o = {28'b0, n3028_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4147:33  */
  assign n3030_o = aff >> n3029_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4145:25  */
  assign n3032_o = xff == 8'b00001010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4151:83  */
  assign n3033_o = bff[2:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4151:60  */
  assign n3034_o = {28'b0, n3033_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4149:25  */
  assign n3037_o = xff == 8'b00001011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4155:84  */
  assign n3038_o = bff[2:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4155:61  */
  assign n3039_o = {28'b0, n3038_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4153:25  */
  assign n3042_o = xff == 8'b00001100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4159:81  */
  assign n3043_o = bff[2:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4159:58  */
  assign n3044_o = {28'b0, n3043_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4159:33  */
  assign n3045_o = $signed(aff) >> n3044_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4157:25  */
  assign n3047_o = xff == 8'b00001101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4162:57  */
  assign n3048_o = |(aff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4162:54  */
  assign n3050_o = {7'b0000000, n3048_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4162:25  */
  assign n3052_o = xff == 8'b00001110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4163:57  */
  assign n3053_o = &(aff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4163:54  */
  assign n3055_o = {7'b0000000, n3053_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4163:25  */
  assign n3057_o = xff == 8'b00001111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4164:57  */
  assign n3058_o = ^(aff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4164:54  */
  assign n3060_o = {7'b0000000, n3058_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4164:25  */
  assign n3062_o = xff == 8'b00010000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4165:62  */
  assign n3063_o = |(aff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4165:57  */
  assign n3064_o = ~n3063_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4165:54  */
  assign n3066_o = {7'b0000000, n3064_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4165:25  */
  assign n3068_o = xff == 8'b00010001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4166:62  */
  assign n3069_o = &(aff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4166:57  */
  assign n3070_o = ~n3069_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4166:54  */
  assign n3072_o = {7'b0000000, n3070_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4166:25  */
  assign n3074_o = xff == 8'b00010010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4167:62  */
  assign n3075_o = ^(aff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4167:57  */
  assign n3076_o = ~n3075_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4167:54  */
  assign n3078_o = {7'b0000000, n3076_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4167:25  */
  assign n3080_o = xff == 8'b00010011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4171:35  */
  assign n3081_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4172:38  */
  assign n3082_o = aff[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4173:38  */
  assign n3083_o = aff[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4174:38  */
  assign n3084_o = aff[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4175:38  */
  assign n3085_o = aff[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4176:38  */
  assign n3086_o = aff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4177:38  */
  assign n3087_o = aff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4178:38  */
  assign n3088_o = aff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4178:29  */
  assign n3091_o = n3088_o ? 8'b00000111 : 8'b00001000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4177:29  */
  assign n3093_o = n3087_o ? 8'b00000110 : n3091_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4176:29  */
  assign n3095_o = n3086_o ? 8'b00000101 : n3093_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4175:29  */
  assign n3097_o = n3085_o ? 8'b00000100 : n3095_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4174:29  */
  assign n3099_o = n3084_o ? 8'b00000011 : n3097_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4173:29  */
  assign n3101_o = n3083_o ? 8'b00000010 : n3099_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4172:29  */
  assign n3103_o = n3082_o ? 8'b00000001 : n3101_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4171:29  */
  assign n3105_o = n3081_o ? 8'b00000000 : n3103_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4170:25  */
  assign n3107_o = xff == 8'b00010100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4184:35  */
  assign n3108_o = aff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4185:38  */
  assign n3109_o = aff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4186:38  */
  assign n3110_o = aff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4187:38  */
  assign n3111_o = aff[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4188:38  */
  assign n3112_o = aff[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4189:38  */
  assign n3113_o = aff[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4190:38  */
  assign n3114_o = aff[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4191:38  */
  assign n3115_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4191:29  */
  assign n3118_o = n3115_o ? 8'b00000111 : 8'b00001000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4190:29  */
  assign n3120_o = n3114_o ? 8'b00000110 : n3118_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4189:29  */
  assign n3122_o = n3113_o ? 8'b00000101 : n3120_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4188:29  */
  assign n3124_o = n3112_o ? 8'b00000100 : n3122_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4187:29  */
  assign n3126_o = n3111_o ? 8'b00000011 : n3124_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4186:29  */
  assign n3128_o = n3110_o ? 8'b00000010 : n3126_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4185:29  */
  assign n3130_o = n3109_o ? 8'b00000001 : n3128_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4184:29  */
  assign n3132_o = n3108_o ? 8'b00000000 : n3130_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4183:25  */
  assign n3134_o = xff == 8'b00010101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4198:65  */
  assign n3135_o = aff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4198:60  */
  assign n3137_o = {7'b0000000, n3135_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4199:65  */
  assign n3138_o = aff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4199:60  */
  assign n3140_o = {7'b0000000, n3138_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4198:74  */
  assign n3141_o = n3137_o + n3140_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4200:65  */
  assign n3142_o = aff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4200:60  */
  assign n3144_o = {7'b0000000, n3142_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4199:74  */
  assign n3145_o = n3141_o + n3144_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4201:65  */
  assign n3146_o = aff[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4201:60  */
  assign n3148_o = {7'b0000000, n3146_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4200:74  */
  assign n3149_o = n3145_o + n3148_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4202:65  */
  assign n3150_o = aff[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4202:60  */
  assign n3152_o = {7'b0000000, n3150_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4201:74  */
  assign n3153_o = n3149_o + n3152_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4203:65  */
  assign n3154_o = aff[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4203:60  */
  assign n3156_o = {7'b0000000, n3154_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4202:74  */
  assign n3157_o = n3153_o + n3156_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4204:65  */
  assign n3158_o = aff[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4204:60  */
  assign n3160_o = {7'b0000000, n3158_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4203:74  */
  assign n3161_o = n3157_o + n3160_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4205:65  */
  assign n3162_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4205:60  */
  assign n3164_o = {7'b0000000, n3162_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4204:74  */
  assign n3165_o = n3161_o + n3164_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4196:25  */
  assign n3167_o = xff == 8'b00010110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4209:37  */
  assign n3168_o = aff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4209:46  */
  assign n3169_o = aff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4209:41  */
  assign n3170_o = {n3168_o, n3169_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4209:55  */
  assign n3171_o = aff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4209:50  */
  assign n3172_o = {n3170_o, n3171_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4209:64  */
  assign n3173_o = aff[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4209:59  */
  assign n3174_o = {n3172_o, n3173_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4210:36  */
  assign n3175_o = aff[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4209:68  */
  assign n3176_o = {n3174_o, n3175_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4210:45  */
  assign n3177_o = aff[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4210:40  */
  assign n3178_o = {n3176_o, n3177_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4210:54  */
  assign n3179_o = aff[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4210:49  */
  assign n3180_o = {n3178_o, n3179_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4210:63  */
  assign n3181_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4210:58  */
  assign n3182_o = {n3180_o, n3181_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4208:25  */
  assign n3184_o = xff == 8'b00010111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4214:37  */
  assign n3185_o = aff[3:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4214:55  */
  assign n3186_o = aff[7:4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4214:50  */
  assign n3187_o = {n3185_o, n3186_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4213:25  */
  assign n3189_o = xff == 8'b00011000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4218:48  */
  assign n3190_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4218:48  */
  assign n3191_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4218:48  */
  assign n3192_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4218:48  */
  assign n3193_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4218:48  */
  assign n3194_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4218:48  */
  assign n3195_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4218:48  */
  assign n3196_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4218:48  */
  assign n3197_o = aff[7];
  assign n3198_o = {n3190_o, n3191_o, n3192_o, n3193_o};
  assign n3199_o = {n3194_o, n3195_o, n3196_o, n3197_o};
  assign n3200_o = {n3198_o, n3199_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4217:25  */
  assign n3202_o = xff == 8'b00011001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4222:35  */
  assign n3203_o = aff[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4222:45  */
  assign n3204_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4222:39  */
  assign n3205_o = n3203_o != n3204_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4223:38  */
  assign n3206_o = aff[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4223:48  */
  assign n3207_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4223:42  */
  assign n3208_o = n3206_o != n3207_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4224:38  */
  assign n3209_o = aff[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4224:48  */
  assign n3210_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4224:42  */
  assign n3211_o = n3209_o != n3210_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4225:38  */
  assign n3212_o = aff[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4225:48  */
  assign n3213_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4225:42  */
  assign n3214_o = n3212_o != n3213_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4226:38  */
  assign n3215_o = aff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4226:48  */
  assign n3216_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4226:42  */
  assign n3217_o = n3215_o != n3216_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4227:38  */
  assign n3218_o = aff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4227:48  */
  assign n3219_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4227:42  */
  assign n3220_o = n3218_o != n3219_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4228:38  */
  assign n3221_o = aff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4228:48  */
  assign n3222_o = aff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4228:42  */
  assign n3223_o = n3221_o != n3222_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4228:29  */
  assign n3226_o = n3223_o ? 8'b00000110 : 8'b00000111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4227:29  */
  assign n3228_o = n3220_o ? 8'b00000101 : n3226_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4226:29  */
  assign n3230_o = n3217_o ? 8'b00000100 : n3228_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4225:29  */
  assign n3232_o = n3214_o ? 8'b00000011 : n3230_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4224:29  */
  assign n3234_o = n3211_o ? 8'b00000010 : n3232_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4223:29  */
  assign n3236_o = n3208_o ? 8'b00000001 : n3234_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4222:29  */
  assign n3238_o = n3205_o ? 8'b00000000 : n3236_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4221:25  */
  assign n3240_o = xff == 8'b00011010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4234:46  */
  assign n3241_o = $unsigned(aff) < $unsigned(bff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4234:29  */
  assign n3243_o = n3241_o ? 8'b00000001 : qff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4233:25  */
  assign n3245_o = xff == 8'b00011011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4237:46  */
  assign n3246_o = $unsigned(aff) > $unsigned(bff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4237:29  */
  assign n3248_o = n3246_o ? 8'b00000001 : qff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4236:25  */
  assign n3250_o = xff == 8'b00011100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4240:46  */
  assign n3251_o = $unsigned(aff) <= $unsigned(bff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4240:29  */
  assign n3253_o = n3251_o ? 8'b00000001 : qff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4239:25  */
  assign n3255_o = xff == 8'b00011101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4243:46  */
  assign n3256_o = $unsigned(aff) >= $unsigned(bff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4243:29  */
  assign n3258_o = n3256_o ? 8'b00000001 : qff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4242:25  */
  assign n3260_o = xff == 8'b00011110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4247:44  */
  assign n3261_o = $signed(aff) < $signed(bff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4247:29  */
  assign n3263_o = n3261_o ? 8'b00000001 : qff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4246:25  */
  assign n3265_o = xff == 8'b00011111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4250:44  */
  assign n3266_o = $signed(aff) > $signed(bff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4250:29  */
  assign n3268_o = n3266_o ? 8'b00000001 : qff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4249:25  */
  assign n3270_o = xff == 8'b00100000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4253:44  */
  assign n3271_o = $signed(aff) <= $signed(bff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4253:29  */
  assign n3273_o = n3271_o ? 8'b00000001 : qff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4252:25  */
  assign n3275_o = xff == 8'b00100001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4256:44  */
  assign n3276_o = $signed(aff) >= $signed(bff);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4256:29  */
  assign n3278_o = n3276_o ? 8'b00000001 : qff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4255:25  */
  assign n3280_o = xff == 8'b00100010;
  assign n3281_o = {n3280_o, n3275_o, n3270_o, n3265_o, n3260_o, n3255_o, n3250_o, n3245_o, n3240_o, n3202_o, n3189_o, n3184_o, n3167_o, n3134_o, n3107_o, n3080_o, n3074_o, n3068_o, n3062_o, n3057_o, n3052_o, n3047_o, n3042_o, n3037_o, n3032_o, n3027_o, n3022_o, n3018_o, n3015_o, n3011_o, n3007_o, n3003_o, n3000_o, n2997_o, n2994_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4127:21  */
  always @*
    case (n3281_o)
      35'b10000000000000000000000000000000000: n3282_o = n3278_o;
      35'b01000000000000000000000000000000000: n3282_o = n3273_o;
      35'b00100000000000000000000000000000000: n3282_o = n3268_o;
      35'b00010000000000000000000000000000000: n3282_o = n3263_o;
      35'b00001000000000000000000000000000000: n3282_o = n3258_o;
      35'b00000100000000000000000000000000000: n3282_o = n3253_o;
      35'b00000010000000000000000000000000000: n3282_o = n3248_o;
      35'b00000001000000000000000000000000000: n3282_o = n3243_o;
      35'b00000000100000000000000000000000000: n3282_o = n3238_o;
      35'b00000000010000000000000000000000000: n3282_o = n3200_o;
      35'b00000000001000000000000000000000000: n3282_o = n3187_o;
      35'b00000000000100000000000000000000000: n3282_o = n3182_o;
      35'b00000000000010000000000000000000000: n3282_o = n3165_o;
      35'b00000000000001000000000000000000000: n3282_o = n3132_o;
      35'b00000000000000100000000000000000000: n3282_o = n3105_o;
      35'b00000000000000010000000000000000000: n3282_o = n3078_o;
      35'b00000000000000001000000000000000000: n3282_o = n3072_o;
      35'b00000000000000000100000000000000000: n3282_o = n3066_o;
      35'b00000000000000000010000000000000000: n3282_o = n3060_o;
      35'b00000000000000000001000000000000000: n3282_o = n3055_o;
      35'b00000000000000000000100000000000000: n3282_o = n3050_o;
      35'b00000000000000000000010000000000000: n3282_o = n3045_o;
      35'b00000000000000000000001000000000000: n3282_o = n3318_o;
      35'b00000000000000000000000100000000000: n3282_o = n3313_o;
      35'b00000000000000000000000010000000000: n3282_o = n3030_o;
      35'b00000000000000000000000001000000000: n3282_o = n3025_o;
      35'b00000000000000000000000000100000000: n3282_o = n3020_o;
      35'b00000000000000000000000000010000000: n3282_o = n3016_o;
      35'b00000000000000000000000000001000000: n3282_o = n3013_o;
      35'b00000000000000000000000000000100000: n3282_o = n3009_o;
      35'b00000000000000000000000000000010000: n3282_o = n3005_o;
      35'b00000000000000000000000000000001000: n3282_o = n3001_o;
      35'b00000000000000000000000000000000100: n3282_o = n2998_o;
      35'b00000000000000000000000000000000010: n3282_o = n2995_o;
      35'b00000000000000000000000000000000001: n3282_o = n2992_o;
      default: n3282_o = qff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4126:17  */
  assign n3284_o = s == 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4260:17  */
  assign n3286_o = s == 2'b11;
  assign n3287_o = {n3286_o, n3284_o, n2991_o, n2989_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4116:13  */
  always @*
    case (n3287_o)
      4'b1000: n3290_o = 1'b1;
      4'b0100: n3290_o = 1'b0;
      4'b0010: n3290_o = 1'b0;
      4'b0001: n3290_o = 1'b0;
      default: n3290_o = 1'b0;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4116:13  */
  always @*
    case (n3287_o)
      4'b1000: n3293_o = qff;
      4'b0100: n3293_o = 8'b00000000;
      4'b0010: n3293_o = 8'b00000000;
      4'b0001: n3293_o = 8'b00000000;
      default: n3293_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4116:13  */
  always @*
    case (n3287_o)
      4'b1000: n3296_o = qff;
      4'b0100: n3296_o = n3282_o;
      4'b0010: n3296_o = qff;
      4'b0001: n3296_o = 8'b00000000;
      default: n3296_o = qff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4116:13  */
  always @*
    case (n3287_o)
      4'b1000: n3298_o = xff;
      4'b0100: n3298_o = xff;
      4'b0010: n3298_o = mmmx;
      4'b0001: n3298_o = 8'b00000000;
      default: n3298_o = xff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4116:13  */
  always @*
    case (n3287_o)
      4'b1000: n3300_o = aff;
      4'b0100: n3300_o = aff;
      4'b0010: n3300_o = mmma;
      4'b0001: n3300_o = 8'b00000000;
      default: n3300_o = aff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4116:13  */
  always @*
    case (n3287_o)
      4'b1000: n3302_o = bff;
      4'b0100: n3302_o = bff;
      4'b0010: n3302_o = mmmb;
      4'b0001: n3302_o = 8'b00000000;
      default: n3302_o = bff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3304_q <= 2'b00;
    else
      n3304_q <= sn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3305_q <= 8'b00000000;
    else
      n3305_q <= q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3306_q <= 8'b00000000;
    else
      n3306_q <= x;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3307_q <= 8'b00000000;
    else
      n3307_q <= a;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3308_q <= 8'b00000000;
    else
      n3308_q <= b;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4151:33  */
  assign n3309_o = aff << n3034_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4151:33  */
  assign n3311_o = 3'b000 - n3033_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4151:33  */
  assign n3312_o = aff >> n3311_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4151:33  */
  assign n3313_o = n3309_o | n3312_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4155:33  */
  assign n3314_o = aff >> n3039_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4155:33  */
  assign n3316_o = 3'b000 - n3038_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4155:33  */
  assign n3317_o = aff << n3316_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4155:33  */
  assign n3318_o = n3314_o | n3317_o;
endmodule

module mmiobankif_cc92828180ac9519547c9760317e014c3142fa1f
  (input  clk,
   input  rst,
   input  [1:0] rw,
   input  [4:0] addr,
   input  [7:0] mmmi,
   input  [255:0] mm_i,
   input  [31:0] mmui,
   input  [4:0] mmapa,
   input  [4:0] mmbpa,
   output [7:0] mmmo,
   output [255:0] mm_o,
   output [31:0] mmuo,
   output [7:0] mmapo,
   output [7:0] mmbpo);
  wire [255:0] mm;
  wire n1609_o;
  wire [4:0] n1612_o;
  wire [7:0] n1616_o;
  wire [4:0] n1620_o;
  wire [4:0] n1625_o;
  wire n1642_o;
  wire [7:0] n1643_o;
  wire n1647_o;
  wire [30:0] n1648_o;
  wire [31:0] n1649_o;
  wire n1651_o;
  wire n1652_o;
  wire n1655_o;
  wire n1672_o;
  wire [7:0] n1673_o;
  wire n1677_o;
  wire [30:0] n1678_o;
  wire [31:0] n1679_o;
  wire n1681_o;
  wire n1682_o;
  wire n1685_o;
  wire n1702_o;
  wire [7:0] n1703_o;
  wire n1707_o;
  wire [30:0] n1708_o;
  wire [31:0] n1709_o;
  wire n1711_o;
  wire n1712_o;
  wire n1715_o;
  wire n1732_o;
  wire [7:0] n1733_o;
  wire n1737_o;
  wire [30:0] n1738_o;
  wire [31:0] n1739_o;
  wire n1741_o;
  wire n1742_o;
  wire n1745_o;
  wire n1762_o;
  wire [7:0] n1763_o;
  wire n1767_o;
  wire [30:0] n1768_o;
  wire [31:0] n1769_o;
  wire n1771_o;
  wire n1772_o;
  wire n1775_o;
  wire n1792_o;
  wire [7:0] n1793_o;
  wire n1797_o;
  wire [30:0] n1798_o;
  wire [31:0] n1799_o;
  wire n1801_o;
  wire n1802_o;
  wire n1805_o;
  wire n1822_o;
  wire [30:0] n1823_o;
  wire [31:0] n1824_o;
  wire n1826_o;
  wire n1827_o;
  wire n1832_o;
  wire n1851_o;
  wire [7:0] n1852_o;
  wire n1856_o;
  wire [30:0] n1857_o;
  wire [31:0] n1858_o;
  wire n1860_o;
  wire n1861_o;
  wire n1864_o;
  wire n1881_o;
  wire [30:0] n1882_o;
  wire [31:0] n1883_o;
  wire n1885_o;
  wire n1886_o;
  wire n1891_o;
  wire n1910_o;
  wire [30:0] n1911_o;
  wire [31:0] n1912_o;
  wire n1914_o;
  wire n1915_o;
  wire n1920_o;
  wire n1939_o;
  wire [30:0] n1940_o;
  wire [31:0] n1941_o;
  wire n1943_o;
  wire n1944_o;
  wire n1949_o;
  wire n1968_o;
  wire [30:0] n1969_o;
  wire [31:0] n1970_o;
  wire n1972_o;
  wire n1973_o;
  wire n1978_o;
  wire n1997_o;
  wire [30:0] n1998_o;
  wire [31:0] n1999_o;
  wire n2001_o;
  wire n2002_o;
  wire n2007_o;
  wire n2026_o;
  wire [30:0] n2027_o;
  wire [31:0] n2028_o;
  wire n2030_o;
  wire n2031_o;
  wire n2036_o;
  wire n2055_o;
  wire [30:0] n2056_o;
  wire [31:0] n2057_o;
  wire n2059_o;
  wire n2060_o;
  wire n2065_o;
  wire n2084_o;
  wire [30:0] n2085_o;
  wire [31:0] n2086_o;
  wire n2088_o;
  wire n2089_o;
  wire n2094_o;
  wire n2113_o;
  wire [30:0] n2114_o;
  wire [31:0] n2115_o;
  wire n2117_o;
  wire n2118_o;
  wire n2123_o;
  wire n2142_o;
  wire [30:0] n2143_o;
  wire [31:0] n2144_o;
  wire n2146_o;
  wire n2147_o;
  wire n2152_o;
  wire n2171_o;
  wire [7:0] n2172_o;
  wire n2176_o;
  wire [30:0] n2177_o;
  wire [31:0] n2178_o;
  wire n2180_o;
  wire n2181_o;
  wire n2184_o;
  wire n2201_o;
  wire [30:0] n2202_o;
  wire [31:0] n2203_o;
  wire n2205_o;
  wire n2206_o;
  wire n2211_o;
  wire n2230_o;
  wire [30:0] n2231_o;
  wire [31:0] n2232_o;
  wire n2234_o;
  wire n2235_o;
  wire n2240_o;
  wire n2259_o;
  wire [30:0] n2260_o;
  wire [31:0] n2261_o;
  wire n2263_o;
  wire n2264_o;
  wire n2269_o;
  wire n2288_o;
  wire [7:0] n2289_o;
  wire n2293_o;
  wire [30:0] n2294_o;
  wire [31:0] n2295_o;
  wire n2297_o;
  wire n2298_o;
  wire n2301_o;
  wire n2318_o;
  wire [30:0] n2319_o;
  wire [31:0] n2320_o;
  wire n2322_o;
  wire n2323_o;
  wire n2328_o;
  wire n2347_o;
  wire [30:0] n2348_o;
  wire [31:0] n2349_o;
  wire n2351_o;
  wire n2352_o;
  wire n2357_o;
  wire n2376_o;
  wire [30:0] n2377_o;
  wire [31:0] n2378_o;
  wire n2380_o;
  wire n2381_o;
  wire n2386_o;
  wire n2405_o;
  wire [30:0] n2406_o;
  wire [31:0] n2407_o;
  wire n2409_o;
  wire n2410_o;
  wire n2415_o;
  wire n2434_o;
  wire [7:0] n2435_o;
  wire n2439_o;
  wire [30:0] n2440_o;
  wire [31:0] n2441_o;
  wire n2443_o;
  wire n2444_o;
  wire n2447_o;
  wire n2464_o;
  wire [30:0] n2465_o;
  wire [31:0] n2466_o;
  wire n2468_o;
  wire n2469_o;
  wire n2474_o;
  wire n2493_o;
  wire [30:0] n2494_o;
  wire [31:0] n2495_o;
  wire n2497_o;
  wire n2498_o;
  wire n2503_o;
  wire n2522_o;
  wire [7:0] n2523_o;
  wire n2527_o;
  wire [30:0] n2528_o;
  wire [31:0] n2529_o;
  wire n2531_o;
  wire n2532_o;
  wire n2535_o;
  wire n2552_o;
  wire [30:0] n2553_o;
  wire [31:0] n2554_o;
  wire n2556_o;
  wire n2557_o;
  wire n2562_o;
  wire [7:0] n2575_o;
  wire [7:0] n2576_o;
  reg [7:0] n2577_q;
  wire [7:0] n2578_o;
  wire [7:0] n2579_o;
  reg [7:0] n2580_q;
  wire [7:0] n2581_o;
  wire [7:0] n2582_o;
  reg [7:0] n2583_q;
  wire [7:0] n2584_o;
  wire [7:0] n2585_o;
  reg [7:0] n2586_q;
  wire [7:0] n2587_o;
  wire [7:0] n2588_o;
  reg [7:0] n2589_q;
  wire [7:0] n2590_o;
  wire [7:0] n2591_o;
  reg [7:0] n2592_q;
  wire [7:0] n2593_o;
  wire [7:0] n2594_o;
  reg [7:0] n2595_q;
  wire [7:0] n2596_o;
  wire [7:0] n2597_o;
  reg [7:0] n2598_q;
  wire [7:0] n2599_o;
  wire [7:0] n2600_o;
  reg [7:0] n2601_q;
  wire [7:0] n2602_o;
  wire [7:0] n2603_o;
  reg [7:0] n2604_q;
  wire [7:0] n2605_o;
  wire [7:0] n2606_o;
  reg [7:0] n2607_q;
  wire [7:0] n2608_o;
  wire [7:0] n2609_o;
  reg [7:0] n2610_q;
  wire [7:0] n2611_o;
  wire [7:0] n2612_o;
  reg [7:0] n2613_q;
  wire [7:0] n2614_o;
  wire [7:0] n2615_o;
  reg [7:0] n2616_q;
  wire [7:0] n2617_o;
  wire [7:0] n2618_o;
  reg [7:0] n2619_q;
  wire [7:0] n2620_o;
  wire [7:0] n2621_o;
  reg [7:0] n2622_q;
  wire [7:0] n2623_o;
  wire [7:0] n2624_o;
  reg [7:0] n2625_q;
  wire [7:0] n2626_o;
  wire [7:0] n2627_o;
  reg [7:0] n2628_q;
  wire [7:0] n2629_o;
  wire [7:0] n2630_o;
  reg [7:0] n2631_q;
  wire [7:0] n2632_o;
  wire [7:0] n2633_o;
  reg [7:0] n2634_q;
  wire [7:0] n2635_o;
  wire [7:0] n2636_o;
  reg [7:0] n2637_q;
  wire [7:0] n2638_o;
  wire [7:0] n2639_o;
  reg [7:0] n2640_q;
  wire [7:0] n2641_o;
  wire [7:0] n2642_o;
  reg [7:0] n2643_q;
  wire [7:0] n2644_o;
  wire [7:0] n2645_o;
  reg [7:0] n2646_q;
  wire [7:0] n2647_o;
  wire [7:0] n2648_o;
  reg [7:0] n2649_q;
  wire [7:0] n2650_o;
  wire [7:0] n2651_o;
  reg [7:0] n2652_q;
  wire [7:0] n2653_o;
  wire [7:0] n2654_o;
  reg [7:0] n2655_q;
  wire [7:0] n2656_o;
  wire [7:0] n2657_o;
  reg [7:0] n2658_q;
  wire [7:0] n2659_o;
  wire [7:0] n2660_o;
  reg [7:0] n2661_q;
  wire [7:0] n2662_o;
  wire [7:0] n2663_o;
  reg [7:0] n2664_q;
  wire [7:0] n2665_o;
  wire [7:0] n2666_o;
  reg [7:0] n2667_q;
  wire [7:0] n2668_o;
  wire [7:0] n2669_o;
  reg [7:0] n2670_q;
  wire [255:0] n2671_o;
  reg [7:0] n2672_q;
  wire [7:0] n2673_o;
  wire [7:0] n2674_o;
  reg [7:0] n2675_q;
  reg [7:0] n2676_q;
  wire [7:0] n2677_o;
  wire [7:0] n2678_o;
  reg [7:0] n2679_q;
  wire [7:0] n2680_o;
  wire [7:0] n2681_o;
  reg [7:0] n2682_q;
  reg [7:0] n2683_q;
  wire [7:0] n2684_o;
  wire [7:0] n2685_o;
  reg [7:0] n2686_q;
  wire [7:0] n2687_o;
  wire [7:0] n2688_o;
  reg [7:0] n2689_q;
  wire [7:0] n2690_o;
  wire [7:0] n2691_o;
  reg [7:0] n2692_q;
  wire [7:0] n2693_o;
  wire [7:0] n2694_o;
  reg [7:0] n2695_q;
  reg [7:0] n2696_q;
  wire [7:0] n2697_o;
  wire [7:0] n2698_o;
  reg [7:0] n2699_q;
  wire [7:0] n2700_o;
  wire [7:0] n2701_o;
  reg [7:0] n2702_q;
  wire [7:0] n2703_o;
  wire [7:0] n2704_o;
  reg [7:0] n2705_q;
  reg [7:0] n2706_q;
  wire [7:0] n2707_o;
  wire [7:0] n2708_o;
  reg [7:0] n2709_q;
  wire [7:0] n2710_o;
  wire [7:0] n2711_o;
  reg [7:0] n2712_q;
  wire [7:0] n2713_o;
  wire [7:0] n2714_o;
  reg [7:0] n2715_q;
  wire [7:0] n2716_o;
  wire [7:0] n2717_o;
  reg [7:0] n2718_q;
  wire [7:0] n2719_o;
  wire [7:0] n2720_o;
  reg [7:0] n2721_q;
  wire [7:0] n2722_o;
  wire [7:0] n2723_o;
  reg [7:0] n2724_q;
  wire [7:0] n2725_o;
  wire [7:0] n2726_o;
  reg [7:0] n2727_q;
  wire [7:0] n2728_o;
  wire [7:0] n2729_o;
  reg [7:0] n2730_q;
  wire [7:0] n2731_o;
  wire [7:0] n2732_o;
  reg [7:0] n2733_q;
  wire [7:0] n2734_o;
  wire [7:0] n2735_o;
  reg [7:0] n2736_q;
  reg [7:0] n2737_q;
  wire [7:0] n2738_o;
  wire [7:0] n2739_o;
  reg [7:0] n2740_q;
  reg [7:0] n2741_q;
  reg [7:0] n2742_q;
  reg [7:0] n2743_q;
  reg [7:0] n2744_q;
  reg [7:0] n2745_q;
  reg [7:0] n2746_q;
  wire [255:0] n2747_o;
  reg n2748_q;
  reg n2749_q;
  reg n2750_q;
  reg n2751_q;
  reg n2752_q;
  reg n2753_q;
  reg n2754_q;
  reg n2755_q;
  reg n2756_q;
  reg n2757_q;
  reg n2758_q;
  reg n2759_q;
  reg n2760_q;
  reg n2761_q;
  reg n2762_q;
  reg n2763_q;
  reg n2764_q;
  reg n2765_q;
  reg n2766_q;
  reg n2767_q;
  reg n2768_q;
  reg n2769_q;
  reg n2770_q;
  reg n2771_q;
  reg n2772_q;
  reg n2773_q;
  reg n2774_q;
  reg n2775_q;
  reg n2776_q;
  reg n2777_q;
  reg n2778_q;
  reg n2779_q;
  wire [31:0] n2780_o;
  wire n2781_o;
  wire [7:0] n2782_o;
  reg [7:0] n2783_q;
  wire n2784_o;
  wire [7:0] n2785_o;
  reg [7:0] n2786_q;
  wire [7:0] n2787_o;
  wire [7:0] n2788_o;
  wire [7:0] n2789_o;
  wire [7:0] n2790_o;
  wire [7:0] n2791_o;
  wire [7:0] n2792_o;
  wire [7:0] n2793_o;
  wire [7:0] n2794_o;
  wire [7:0] n2795_o;
  wire [7:0] n2796_o;
  wire [7:0] n2797_o;
  wire [7:0] n2798_o;
  wire [7:0] n2799_o;
  wire [7:0] n2800_o;
  wire [7:0] n2801_o;
  wire [7:0] n2802_o;
  wire [7:0] n2803_o;
  wire [7:0] n2804_o;
  wire [7:0] n2805_o;
  wire [7:0] n2806_o;
  wire [7:0] n2807_o;
  wire [7:0] n2808_o;
  wire [7:0] n2809_o;
  wire [7:0] n2810_o;
  wire [7:0] n2811_o;
  wire [7:0] n2812_o;
  wire [7:0] n2813_o;
  wire [7:0] n2814_o;
  wire [7:0] n2815_o;
  wire [7:0] n2816_o;
  wire [7:0] n2817_o;
  wire [7:0] n2818_o;
  wire [1:0] n2819_o;
  reg [7:0] n2820_o;
  wire [1:0] n2821_o;
  reg [7:0] n2822_o;
  wire [1:0] n2823_o;
  reg [7:0] n2824_o;
  wire [1:0] n2825_o;
  reg [7:0] n2826_o;
  wire [1:0] n2827_o;
  reg [7:0] n2828_o;
  wire [1:0] n2829_o;
  reg [7:0] n2830_o;
  wire [1:0] n2831_o;
  reg [7:0] n2832_o;
  wire [1:0] n2833_o;
  reg [7:0] n2834_o;
  wire [1:0] n2835_o;
  reg [7:0] n2836_o;
  wire [1:0] n2837_o;
  reg [7:0] n2838_o;
  wire n2839_o;
  wire [7:0] n2840_o;
  wire [7:0] n2841_o;
  wire [7:0] n2842_o;
  wire [7:0] n2843_o;
  wire [7:0] n2844_o;
  wire [7:0] n2845_o;
  wire [7:0] n2846_o;
  wire [7:0] n2847_o;
  wire [7:0] n2848_o;
  wire [7:0] n2849_o;
  wire [7:0] n2850_o;
  wire [7:0] n2851_o;
  wire [7:0] n2852_o;
  wire [7:0] n2853_o;
  wire [7:0] n2854_o;
  wire [7:0] n2855_o;
  wire [7:0] n2856_o;
  wire [7:0] n2857_o;
  wire [7:0] n2858_o;
  wire [7:0] n2859_o;
  wire [7:0] n2860_o;
  wire [7:0] n2861_o;
  wire [7:0] n2862_o;
  wire [7:0] n2863_o;
  wire [7:0] n2864_o;
  wire [7:0] n2865_o;
  wire [7:0] n2866_o;
  wire [7:0] n2867_o;
  wire [7:0] n2868_o;
  wire [7:0] n2869_o;
  wire [7:0] n2870_o;
  wire [7:0] n2871_o;
  wire [7:0] n2872_o;
  wire [1:0] n2873_o;
  reg [7:0] n2874_o;
  wire [1:0] n2875_o;
  reg [7:0] n2876_o;
  wire [1:0] n2877_o;
  reg [7:0] n2878_o;
  wire [1:0] n2879_o;
  reg [7:0] n2880_o;
  wire [1:0] n2881_o;
  reg [7:0] n2882_o;
  wire [1:0] n2883_o;
  reg [7:0] n2884_o;
  wire [1:0] n2885_o;
  reg [7:0] n2886_o;
  wire [1:0] n2887_o;
  reg [7:0] n2888_o;
  wire [1:0] n2889_o;
  reg [7:0] n2890_o;
  wire [1:0] n2891_o;
  reg [7:0] n2892_o;
  wire n2893_o;
  wire [7:0] n2894_o;
  wire [7:0] n2895_o;
  wire [7:0] n2896_o;
  wire [7:0] n2897_o;
  wire [7:0] n2898_o;
  wire [7:0] n2899_o;
  wire [7:0] n2900_o;
  wire [7:0] n2901_o;
  wire [7:0] n2902_o;
  wire [7:0] n2903_o;
  wire [7:0] n2904_o;
  wire [7:0] n2905_o;
  wire [7:0] n2906_o;
  wire [7:0] n2907_o;
  wire [7:0] n2908_o;
  wire [7:0] n2909_o;
  wire [7:0] n2910_o;
  wire [7:0] n2911_o;
  wire [7:0] n2912_o;
  wire [7:0] n2913_o;
  wire [7:0] n2914_o;
  wire [7:0] n2915_o;
  wire [7:0] n2916_o;
  wire [7:0] n2917_o;
  wire [7:0] n2918_o;
  wire [7:0] n2919_o;
  wire [7:0] n2920_o;
  wire [7:0] n2921_o;
  wire [7:0] n2922_o;
  wire [7:0] n2923_o;
  wire [7:0] n2924_o;
  wire [7:0] n2925_o;
  wire [7:0] n2926_o;
  wire [1:0] n2927_o;
  reg [7:0] n2928_o;
  wire [1:0] n2929_o;
  reg [7:0] n2930_o;
  wire [1:0] n2931_o;
  reg [7:0] n2932_o;
  wire [1:0] n2933_o;
  reg [7:0] n2934_o;
  wire [1:0] n2935_o;
  reg [7:0] n2936_o;
  wire [1:0] n2937_o;
  reg [7:0] n2938_o;
  wire [1:0] n2939_o;
  reg [7:0] n2940_o;
  wire [1:0] n2941_o;
  reg [7:0] n2942_o;
  wire [1:0] n2943_o;
  reg [7:0] n2944_o;
  wire [1:0] n2945_o;
  reg [7:0] n2946_o;
  wire n2947_o;
  wire [7:0] n2948_o;
  assign mmmo = n2672_q;
  assign mm_o = n2747_o;
  assign mmuo = n2780_o;
  assign mmapo = n2783_q;
  assign mmbpo = n2786_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3596:12  */
  assign mm = n2671_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3605:19  */
  assign n1609_o = rw == 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:28  */
  assign n1612_o = 5'b11111 - addr;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3605:13  */
  assign n1616_o = n1609_o ? n2840_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:25  */
  assign n1620_o = 5'b11111 - mmapa;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:25  */
  assign n1625_o = 5'b11111 - mmbpa;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n1642_o = mmui[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n1643_o = mm_i[255:248];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n1647_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n1648_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1649_o = {1'b0, n1648_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1651_o = n1649_o == 32'b00000000000000000000000000000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n1652_o = n1651_o & n1647_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n1655_o = n1652_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n1672_o = mmui[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n1673_o = mm_i[247:240];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n1677_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n1678_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1679_o = {1'b0, n1678_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1681_o = n1679_o == 32'b00000000000000000000000000000001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n1682_o = n1681_o & n1677_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n1685_o = n1682_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n1702_o = mmui[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n1703_o = mm_i[239:232];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n1707_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n1708_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1709_o = {1'b0, n1708_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1711_o = n1709_o == 32'b00000000000000000000000000000010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n1712_o = n1711_o & n1707_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n1715_o = n1712_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n1732_o = mmui[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n1733_o = mm_i[231:224];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n1737_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n1738_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1739_o = {1'b0, n1738_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1741_o = n1739_o == 32'b00000000000000000000000000000011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n1742_o = n1741_o & n1737_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n1745_o = n1742_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n1762_o = mmui[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n1763_o = mm_i[223:216];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n1767_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n1768_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1769_o = {1'b0, n1768_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1771_o = n1769_o == 32'b00000000000000000000000000000100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n1772_o = n1771_o & n1767_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n1775_o = n1772_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n1792_o = mmui[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n1793_o = mm_i[215:208];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n1797_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n1798_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1799_o = {1'b0, n1798_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1801_o = n1799_o == 32'b00000000000000000000000000000101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n1802_o = n1801_o & n1797_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n1805_o = n1802_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n1822_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n1823_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1824_o = {1'b0, n1823_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1826_o = n1824_o == 32'b00000000000000000000000000000110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n1827_o = n1826_o & n1822_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n1832_o = n1827_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n1851_o = mmui[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n1852_o = mm_i[199:192];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n1856_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n1857_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1858_o = {1'b0, n1857_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n1860_o = n1858_o == 32'b00000000000000000000000000000111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n1861_o = n1860_o & n1856_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n1864_o = n1861_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n1881_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n1882_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1883_o = {1'b0, n1882_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1885_o = n1883_o == 32'b00000000000000000000000000001000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n1886_o = n1885_o & n1881_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n1891_o = n1886_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n1910_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n1911_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1912_o = {1'b0, n1911_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1914_o = n1912_o == 32'b00000000000000000000000000001001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n1915_o = n1914_o & n1910_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n1920_o = n1915_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n1939_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n1940_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1941_o = {1'b0, n1940_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1943_o = n1941_o == 32'b00000000000000000000000000001010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n1944_o = n1943_o & n1939_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n1949_o = n1944_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n1968_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n1969_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1970_o = {1'b0, n1969_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1972_o = n1970_o == 32'b00000000000000000000000000001011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n1973_o = n1972_o & n1968_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n1978_o = n1973_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n1997_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n1998_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n1999_o = {1'b0, n1998_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2001_o = n1999_o == 32'b00000000000000000000000000001100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2002_o = n2001_o & n1997_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2007_o = n2002_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2026_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2027_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2028_o = {1'b0, n2027_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2030_o = n2028_o == 32'b00000000000000000000000000001101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2031_o = n2030_o & n2026_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2036_o = n2031_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2055_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2056_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2057_o = {1'b0, n2056_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2059_o = n2057_o == 32'b00000000000000000000000000001110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2060_o = n2059_o & n2055_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2065_o = n2060_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2084_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2085_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2086_o = {1'b0, n2085_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2088_o = n2086_o == 32'b00000000000000000000000000001111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2089_o = n2088_o & n2084_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2094_o = n2089_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2113_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2114_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2115_o = {1'b0, n2114_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2117_o = n2115_o == 32'b00000000000000000000000000010000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2118_o = n2117_o & n2113_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2123_o = n2118_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2142_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2143_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2144_o = {1'b0, n2143_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2146_o = n2144_o == 32'b00000000000000000000000000010001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2147_o = n2146_o & n2142_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2152_o = n2147_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n2171_o = mmui[18];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n2172_o = mm_i[111:104];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n2176_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n2177_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n2178_o = {1'b0, n2177_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n2180_o = n2178_o == 32'b00000000000000000000000000010010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n2181_o = n2180_o & n2176_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n2184_o = n2181_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2201_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2202_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2203_o = {1'b0, n2202_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2205_o = n2203_o == 32'b00000000000000000000000000010011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2206_o = n2205_o & n2201_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2211_o = n2206_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2230_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2231_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2232_o = {1'b0, n2231_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2234_o = n2232_o == 32'b00000000000000000000000000010100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2235_o = n2234_o & n2230_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2240_o = n2235_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2259_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2260_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2261_o = {1'b0, n2260_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2263_o = n2261_o == 32'b00000000000000000000000000010101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2264_o = n2263_o & n2259_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2269_o = n2264_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n2288_o = mmui[22];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n2289_o = mm_i[79:72];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n2293_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n2294_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n2295_o = {1'b0, n2294_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n2297_o = n2295_o == 32'b00000000000000000000000000010110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n2298_o = n2297_o & n2293_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n2301_o = n2298_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2318_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2319_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2320_o = {1'b0, n2319_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2322_o = n2320_o == 32'b00000000000000000000000000010111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2323_o = n2322_o & n2318_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2328_o = n2323_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2347_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2348_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2349_o = {1'b0, n2348_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2351_o = n2349_o == 32'b00000000000000000000000000011000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2352_o = n2351_o & n2347_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2357_o = n2352_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2376_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2377_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2378_o = {1'b0, n2377_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2380_o = n2378_o == 32'b00000000000000000000000000011001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2381_o = n2380_o & n2376_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2386_o = n2381_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2405_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2406_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2407_o = {1'b0, n2406_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2409_o = n2407_o == 32'b00000000000000000000000000011010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2410_o = n2409_o & n2405_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2415_o = n2410_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n2434_o = mmui[27];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n2435_o = mm_i[39:32];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n2439_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n2440_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n2441_o = {1'b0, n2440_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n2443_o = n2441_o == 32'b00000000000000000000000000011011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n2444_o = n2443_o & n2439_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n2447_o = n2444_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2464_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2465_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2466_o = {1'b0, n2465_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2468_o = n2466_o == 32'b00000000000000000000000000011100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2469_o = n2468_o & n2464_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2474_o = n2469_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2493_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2494_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2495_o = {1'b0, n2494_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2497_o = n2495_o == 32'b00000000000000000000000000011101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2498_o = n2497_o & n2493_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2503_o = n2498_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3642:28  */
  assign n2522_o = mmui[30];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3643:38  */
  assign n2523_o = mm_i[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:27  */
  assign n2527_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:38  */
  assign n2528_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n2529_o = {1'b0, n2528_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:55  */
  assign n2531_o = n2529_o == 32'b00000000000000000000000000011110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:34  */
  assign n2532_o = n2531_o & n2527_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3646:21  */
  assign n2535_o = n2532_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:27  */
  assign n2552_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:38  */
  assign n2553_o = {26'b0, addr};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2554_o = {1'b0, n2553_o};  //  uext
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:55  */
  assign n2556_o = n2554_o == 32'b00000000000000000000000000011111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:34  */
  assign n2557_o = n2556_o & n2552_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3623:21  */
  assign n2562_o = n2557_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2575_o = mm[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2576_o = n2557_o ? mmmi : n2575_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2577_q <= 8'b00000000;
    else
      n2577_q <= n2576_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2578_o = mm[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2579_o = n2522_o ? n2523_o : n2578_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2580_q <= 8'b00000000;
    else
      n2580_q <= n2579_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2581_o = mm[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2582_o = n2498_o ? mmmi : n2581_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2583_q <= 8'b00000000;
    else
      n2583_q <= n2582_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2584_o = mm[31:24];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2585_o = n2469_o ? mmmi : n2584_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2586_q <= 8'b00000000;
    else
      n2586_q <= n2585_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2587_o = mm[39:32];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2588_o = n2434_o ? n2435_o : n2587_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2589_q <= 8'b00000000;
    else
      n2589_q <= n2588_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2590_o = mm[47:40];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2591_o = n2410_o ? mmmi : n2590_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2592_q <= 8'b00000000;
    else
      n2592_q <= n2591_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2593_o = mm[55:48];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2594_o = n2381_o ? mmmi : n2593_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2595_q <= 8'b00000000;
    else
      n2595_q <= n2594_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2596_o = mm[63:56];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2597_o = n2352_o ? mmmi : n2596_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2598_q <= 8'b00000000;
    else
      n2598_q <= n2597_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2599_o = mm[71:64];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2600_o = n2323_o ? mmmi : n2599_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2601_q <= 8'b00000000;
    else
      n2601_q <= n2600_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2602_o = mm[79:72];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2603_o = n2288_o ? n2289_o : n2602_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2604_q <= 8'b00000000;
    else
      n2604_q <= n2603_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2605_o = mm[87:80];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2606_o = n2264_o ? mmmi : n2605_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2607_q <= 8'b00000000;
    else
      n2607_q <= n2606_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2608_o = mm[95:88];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2609_o = n2235_o ? mmmi : n2608_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2610_q <= 8'b00000000;
    else
      n2610_q <= n2609_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2611_o = mm[103:96];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2612_o = n2206_o ? mmmi : n2611_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2613_q <= 8'b00000000;
    else
      n2613_q <= n2612_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2614_o = mm[111:104];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2615_o = n2171_o ? n2172_o : n2614_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2616_q <= 8'b00000000;
    else
      n2616_q <= n2615_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2617_o = mm[119:112];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2618_o = n2147_o ? mmmi : n2617_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2619_q <= 8'b00000000;
    else
      n2619_q <= n2618_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2620_o = mm[127:120];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2621_o = n2118_o ? mmmi : n2620_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2622_q <= 8'b00000000;
    else
      n2622_q <= n2621_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2623_o = mm[135:128];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2624_o = n2089_o ? mmmi : n2623_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2625_q <= 8'b00000000;
    else
      n2625_q <= n2624_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2626_o = mm[143:136];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2627_o = n2060_o ? mmmi : n2626_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2628_q <= 8'b00000000;
    else
      n2628_q <= n2627_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2629_o = mm[151:144];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2630_o = n2031_o ? mmmi : n2629_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2631_q <= 8'b00000000;
    else
      n2631_q <= n2630_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2632_o = mm[159:152];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2633_o = n2002_o ? mmmi : n2632_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2634_q <= 8'b00000000;
    else
      n2634_q <= n2633_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2635_o = mm[167:160];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2636_o = n1973_o ? mmmi : n2635_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2637_q <= 8'b00000000;
    else
      n2637_q <= n2636_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2638_o = mm[175:168];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2639_o = n1944_o ? mmmi : n2638_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2640_q <= 8'b00000000;
    else
      n2640_q <= n2639_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2641_o = mm[183:176];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2642_o = n1915_o ? mmmi : n2641_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2643_q <= 8'b00000000;
    else
      n2643_q <= n2642_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2644_o = mm[191:184];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2645_o = n1886_o ? mmmi : n2644_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2646_q <= 8'b00000000;
    else
      n2646_q <= n2645_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2647_o = mm[199:192];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2648_o = n1851_o ? n1852_o : n2647_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2649_q <= 8'b00000000;
    else
      n2649_q <= n2648_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2650_o = mm[207:200];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2651_o = n1827_o ? mmmi : n2650_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2652_q <= 8'b00000000;
    else
      n2652_q <= n2651_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2653_o = mm[215:208];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2654_o = n1792_o ? n1793_o : n2653_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2655_q <= 8'b00000000;
    else
      n2655_q <= n2654_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2656_o = mm[223:216];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2657_o = n1762_o ? n1763_o : n2656_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2658_q <= 8'b00000000;
    else
      n2658_q <= n2657_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2659_o = mm[231:224];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2660_o = n1732_o ? n1733_o : n2659_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2661_q <= 8'b00000000;
    else
      n2661_q <= n2660_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2662_o = mm[239:232];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2663_o = n1702_o ? n1703_o : n2662_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2664_q <= 8'b00000000;
    else
      n2664_q <= n2663_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2665_o = mm[247:240];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2666_o = n1672_o ? n1673_o : n2665_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2667_q <= 8'b00000000;
    else
      n2667_q <= n2666_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2668_o = mm[255:248];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2669_o = n1642_o ? n1643_o : n2668_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2670_q <= 8'b00000000;
    else
      n2670_q <= n2669_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3635:17  */
  assign n2671_o = {n2670_q, n2667_q, n2664_q, n2661_q, n2658_q, n2655_q, n2652_q, n2649_q, n2646_q, n2643_q, n2640_q, n2637_q, n2634_q, n2631_q, n2628_q, n2625_q, n2622_q, n2619_q, n2616_q, n2613_q, n2610_q, n2607_q, n2604_q, n2601_q, n2598_q, n2595_q, n2592_q, n2589_q, n2586_q, n2583_q, n2580_q, n2577_q};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3602:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2672_q <= 8'b00000000;
    else
      n2672_q <= n1616_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2673_o = n2747_o[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2674_o = n2557_o ? mmmi : n2673_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2675_q <= 8'b00000000;
    else
      n2675_q <= n2674_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2676_q <= 8'b00000000;
    else
      n2676_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2677_o = n2747_o[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2678_o = n2498_o ? mmmi : n2677_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2679_q <= 8'b00000000;
    else
      n2679_q <= n2678_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2680_o = n2747_o[31:24];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2681_o = n2469_o ? mmmi : n2680_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2682_q <= 8'b00000000;
    else
      n2682_q <= n2681_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2683_q <= 8'b00000000;
    else
      n2683_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2684_o = n2747_o[47:40];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2685_o = n2410_o ? mmmi : n2684_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2686_q <= 8'b00000000;
    else
      n2686_q <= n2685_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2687_o = n2747_o[55:48];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2688_o = n2381_o ? mmmi : n2687_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2689_q <= 8'b00000000;
    else
      n2689_q <= n2688_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2690_o = n2747_o[63:56];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2691_o = n2352_o ? mmmi : n2690_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2692_q <= 8'b00000000;
    else
      n2692_q <= n2691_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2693_o = n2747_o[71:64];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2694_o = n2323_o ? mmmi : n2693_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2695_q <= 8'b00000000;
    else
      n2695_q <= n2694_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2696_q <= 8'b00000000;
    else
      n2696_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2697_o = n2747_o[87:80];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2698_o = n2264_o ? mmmi : n2697_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2699_q <= 8'b00000000;
    else
      n2699_q <= n2698_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2700_o = n2747_o[95:88];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2701_o = n2235_o ? mmmi : n2700_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2702_q <= 8'b00000000;
    else
      n2702_q <= n2701_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2703_o = n2747_o[103:96];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2704_o = n2206_o ? mmmi : n2703_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2705_q <= 8'b00000000;
    else
      n2705_q <= n2704_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2706_q <= 8'b00000000;
    else
      n2706_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2707_o = n2747_o[119:112];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2708_o = n2147_o ? mmmi : n2707_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2709_q <= 8'b00000000;
    else
      n2709_q <= n2708_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2710_o = n2747_o[127:120];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2711_o = n2118_o ? mmmi : n2710_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2712_q <= 8'b00000000;
    else
      n2712_q <= n2711_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2713_o = n2747_o[135:128];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2714_o = n2089_o ? mmmi : n2713_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2715_q <= 8'b00000000;
    else
      n2715_q <= n2714_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2716_o = n2747_o[143:136];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2717_o = n2060_o ? mmmi : n2716_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2718_q <= 8'b00000000;
    else
      n2718_q <= n2717_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2719_o = n2747_o[151:144];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2720_o = n2031_o ? mmmi : n2719_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2721_q <= 8'b00000000;
    else
      n2721_q <= n2720_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2722_o = n2747_o[159:152];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2723_o = n2002_o ? mmmi : n2722_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2724_q <= 8'b00000000;
    else
      n2724_q <= n2723_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2725_o = n2747_o[167:160];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2726_o = n1973_o ? mmmi : n2725_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2727_q <= 8'b00000000;
    else
      n2727_q <= n2726_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2728_o = n2747_o[175:168];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2729_o = n1944_o ? mmmi : n2728_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2730_q <= 8'b00000000;
    else
      n2730_q <= n2729_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2731_o = n2747_o[183:176];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2732_o = n1915_o ? mmmi : n2731_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2733_q <= 8'b00000000;
    else
      n2733_q <= n2732_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2734_o = n2747_o[191:184];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2735_o = n1886_o ? mmmi : n2734_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2736_q <= 8'b00000000;
    else
      n2736_q <= n2735_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2737_q <= 8'b00000000;
    else
      n2737_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2738_o = n2747_o[207:200];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2739_o = n1827_o ? mmmi : n2738_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2740_q <= 8'b00000000;
    else
      n2740_q <= n2739_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2741_q <= 8'b00000000;
    else
      n2741_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2742_q <= 8'b00000000;
    else
      n2742_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2743_q <= 8'b00000000;
    else
      n2743_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2744_q <= 8'b00000000;
    else
      n2744_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2745_q <= 8'b00000000;
    else
      n2745_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2746_q <= 8'b00000000;
    else
      n2746_q <= 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3635:17  */
  assign n2747_o = {n2746_q, n2745_q, n2744_q, n2743_q, n2742_q, n2741_q, n2740_q, n2737_q, n2736_q, n2733_q, n2730_q, n2727_q, n2724_q, n2721_q, n2718_q, n2715_q, n2712_q, n2709_q, n2706_q, n2705_q, n2702_q, n2699_q, n2696_q, n2695_q, n2692_q, n2689_q, n2686_q, n2683_q, n2682_q, n2679_q, n2676_q, n2675_q};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2748_q <= 1'b0;
    else
      n2748_q <= n2562_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2749_q <= 1'b0;
    else
      n2749_q <= n2535_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2750_q <= 1'b0;
    else
      n2750_q <= n2503_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2751_q <= 1'b0;
    else
      n2751_q <= n2474_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2752_q <= 1'b0;
    else
      n2752_q <= n2447_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2753_q <= 1'b0;
    else
      n2753_q <= n2415_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2754_q <= 1'b0;
    else
      n2754_q <= n2386_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2755_q <= 1'b0;
    else
      n2755_q <= n2357_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2756_q <= 1'b0;
    else
      n2756_q <= n2328_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2757_q <= 1'b0;
    else
      n2757_q <= n2301_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2758_q <= 1'b0;
    else
      n2758_q <= n2269_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2759_q <= 1'b0;
    else
      n2759_q <= n2240_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2760_q <= 1'b0;
    else
      n2760_q <= n2211_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2761_q <= 1'b0;
    else
      n2761_q <= n2184_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2762_q <= 1'b0;
    else
      n2762_q <= n2152_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2763_q <= 1'b0;
    else
      n2763_q <= n2123_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2764_q <= 1'b0;
    else
      n2764_q <= n2094_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2765_q <= 1'b0;
    else
      n2765_q <= n2065_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2766_q <= 1'b0;
    else
      n2766_q <= n2036_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2767_q <= 1'b0;
    else
      n2767_q <= n2007_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2768_q <= 1'b0;
    else
      n2768_q <= n1978_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2769_q <= 1'b0;
    else
      n2769_q <= n1949_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2770_q <= 1'b0;
    else
      n2770_q <= n1920_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2771_q <= 1'b0;
    else
      n2771_q <= n1891_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2772_q <= 1'b0;
    else
      n2772_q <= n1864_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2773_q <= 1'b0;
    else
      n2773_q <= n1832_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2774_q <= 1'b0;
    else
      n2774_q <= n1805_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2775_q <= 1'b0;
    else
      n2775_q <= n1775_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2776_q <= 1'b0;
    else
      n2776_q <= n1745_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2777_q <= 1'b0;
    else
      n2777_q <= n1715_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2778_q <= 1'b0;
    else
      n2778_q <= n1685_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2779_q <= 1'b0;
    else
      n2779_q <= n1655_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3635:17  */
  assign n2780_o = {n2748_q, n2749_q, n2750_q, n2751_q, n2752_q, n2753_q, n2754_q, n2755_q, n2756_q, n2757_q, n2758_q, n2759_q, n2760_q, n2761_q, n2762_q, n2763_q, n2764_q, n2765_q, n2766_q, n2767_q, n2768_q, n2769_q, n2770_q, n2771_q, n2772_q, n2773_q, n2774_q, n2775_q, n2776_q, n2777_q, n2778_q, n2779_q};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3598:5  */
  assign n2781_o = ~rst;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3602:9  */
  assign n2782_o = n2781_o ? n2894_o : n2783_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3602:9  */
  always @(posedge clk)
    n2783_q <= n2782_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3598:5  */
  assign n2784_o = ~rst;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3602:9  */
  assign n2785_o = n2784_o ? n2948_o : n2786_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3602:9  */
  always @(posedge clk)
    n2786_q <= n2785_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3591:9  */
  assign n2787_o = mm[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3588:9  */
  assign n2788_o = mm[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3584:9  */
  assign n2789_o = mm[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3583:9  */
  assign n2790_o = mm[31:24];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3577:9  */
  assign n2791_o = mm[39:32];
  assign n2792_o = mm[47:40];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2793_o = mm[55:48];
  assign n2794_o = mm[63:56];
  assign n2795_o = mm[71:64];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2796_o = mm[79:72];
  assign n2797_o = mm[87:80];
  assign n2798_o = mm[95:88];
  assign n2799_o = mm[103:96];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3616:13  */
  assign n2800_o = mm[111:104];
  assign n2801_o = mm[119:112];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2802_o = mm[127:120];
  assign n2803_o = mm[135:128];
  assign n2804_o = mm[143:136];
  assign n2805_o = mm[151:144];
  assign n2806_o = mm[159:152];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3633:13  */
  assign n2807_o = mm[167:160];
  assign n2808_o = mm[175:168];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2809_o = mm[183:176];
  assign n2810_o = mm[191:184];
  assign n2811_o = mm[199:192];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2812_o = mm[207:200];
  assign n2813_o = mm[215:208];
  assign n2814_o = mm[223:216];
  assign n2815_o = mm[231:224];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3616:13  */
  assign n2816_o = mm[239:232];
  assign n2817_o = mm[247:240];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2818_o = mm[255:248];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2819_o = n1612_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  always @*
    case (n2819_o)
      2'b00: n2820_o = n2787_o;
      2'b01: n2820_o = n2788_o;
      2'b10: n2820_o = n2789_o;
      2'b11: n2820_o = n2790_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2821_o = n1612_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  always @*
    case (n2821_o)
      2'b00: n2822_o = n2791_o;
      2'b01: n2822_o = n2792_o;
      2'b10: n2822_o = n2793_o;
      2'b11: n2822_o = n2794_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2823_o = n1612_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  always @*
    case (n2823_o)
      2'b00: n2824_o = n2795_o;
      2'b01: n2824_o = n2796_o;
      2'b10: n2824_o = n2797_o;
      2'b11: n2824_o = n2798_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2825_o = n1612_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  always @*
    case (n2825_o)
      2'b00: n2826_o = n2799_o;
      2'b01: n2826_o = n2800_o;
      2'b10: n2826_o = n2801_o;
      2'b11: n2826_o = n2802_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2827_o = n1612_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  always @*
    case (n2827_o)
      2'b00: n2828_o = n2803_o;
      2'b01: n2828_o = n2804_o;
      2'b10: n2828_o = n2805_o;
      2'b11: n2828_o = n2806_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2829_o = n1612_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  always @*
    case (n2829_o)
      2'b00: n2830_o = n2807_o;
      2'b01: n2830_o = n2808_o;
      2'b10: n2830_o = n2809_o;
      2'b11: n2830_o = n2810_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2831_o = n1612_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  always @*
    case (n2831_o)
      2'b00: n2832_o = n2811_o;
      2'b01: n2832_o = n2812_o;
      2'b10: n2832_o = n2813_o;
      2'b11: n2832_o = n2814_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2833_o = n1612_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  always @*
    case (n2833_o)
      2'b00: n2834_o = n2815_o;
      2'b01: n2834_o = n2816_o;
      2'b10: n2834_o = n2817_o;
      2'b11: n2834_o = n2818_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2835_o = n1612_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  always @*
    case (n2835_o)
      2'b00: n2836_o = n2820_o;
      2'b01: n2836_o = n2822_o;
      2'b10: n2836_o = n2824_o;
      2'b11: n2836_o = n2826_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2837_o = n1612_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  always @*
    case (n2837_o)
      2'b00: n2838_o = n2828_o;
      2'b01: n2838_o = n2830_o;
      2'b10: n2838_o = n2832_o;
      2'b11: n2838_o = n2834_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2839_o = n1612_o[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2840_o = n2839_o ? n2838_o : n2836_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:27  */
  assign n2841_o = mm[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3606:28  */
  assign n2842_o = mm[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3616:13  */
  assign n2843_o = mm[23:16];
  assign n2844_o = mm[31:24];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2845_o = mm[39:32];
  assign n2846_o = mm[47:40];
  assign n2847_o = mm[55:48];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2848_o = mm[63:56];
  assign n2849_o = mm[71:64];
  assign n2850_o = mm[79:72];
  assign n2851_o = mm[87:80];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3616:13  */
  assign n2852_o = mm[95:88];
  assign n2853_o = mm[103:96];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2854_o = mm[111:104];
  assign n2855_o = mm[119:112];
  assign n2856_o = mm[127:120];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2857_o = mm[135:128];
  assign n2858_o = mm[143:136];
  assign n2859_o = mm[151:144];
  assign n2860_o = mm[159:152];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3616:13  */
  assign n2861_o = mm[167:160];
  assign n2862_o = mm[175:168];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2863_o = mm[183:176];
  assign n2864_o = mm[191:184];
  assign n2865_o = mm[199:192];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2866_o = mm[207:200];
  assign n2867_o = mm[215:208];
  assign n2868_o = mm[223:216];
  assign n2869_o = mm[231:224];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3616:13  */
  assign n2870_o = mm[239:232];
  assign n2871_o = mm[247:240];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2872_o = mm[255:248];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2873_o = n1620_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  always @*
    case (n2873_o)
      2'b00: n2874_o = n2841_o;
      2'b01: n2874_o = n2842_o;
      2'b10: n2874_o = n2843_o;
      2'b11: n2874_o = n2844_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2875_o = n1620_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  always @*
    case (n2875_o)
      2'b00: n2876_o = n2845_o;
      2'b01: n2876_o = n2846_o;
      2'b10: n2876_o = n2847_o;
      2'b11: n2876_o = n2848_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2877_o = n1620_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  always @*
    case (n2877_o)
      2'b00: n2878_o = n2849_o;
      2'b01: n2878_o = n2850_o;
      2'b10: n2878_o = n2851_o;
      2'b11: n2878_o = n2852_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2879_o = n1620_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  always @*
    case (n2879_o)
      2'b00: n2880_o = n2853_o;
      2'b01: n2880_o = n2854_o;
      2'b10: n2880_o = n2855_o;
      2'b11: n2880_o = n2856_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2881_o = n1620_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  always @*
    case (n2881_o)
      2'b00: n2882_o = n2857_o;
      2'b01: n2882_o = n2858_o;
      2'b10: n2882_o = n2859_o;
      2'b11: n2882_o = n2860_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2883_o = n1620_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  always @*
    case (n2883_o)
      2'b00: n2884_o = n2861_o;
      2'b01: n2884_o = n2862_o;
      2'b10: n2884_o = n2863_o;
      2'b11: n2884_o = n2864_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2885_o = n1620_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  always @*
    case (n2885_o)
      2'b00: n2886_o = n2865_o;
      2'b01: n2886_o = n2866_o;
      2'b10: n2886_o = n2867_o;
      2'b11: n2886_o = n2868_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2887_o = n1620_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  always @*
    case (n2887_o)
      2'b00: n2888_o = n2869_o;
      2'b01: n2888_o = n2870_o;
      2'b10: n2888_o = n2871_o;
      2'b11: n2888_o = n2872_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2889_o = n1620_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  always @*
    case (n2889_o)
      2'b00: n2890_o = n2874_o;
      2'b01: n2890_o = n2876_o;
      2'b10: n2890_o = n2878_o;
      2'b11: n2890_o = n2880_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2891_o = n1620_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  always @*
    case (n2891_o)
      2'b00: n2892_o = n2882_o;
      2'b01: n2892_o = n2884_o;
      2'b10: n2892_o = n2886_o;
      2'b11: n2892_o = n2888_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2893_o = n1620_o[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2894_o = n2893_o ? n2892_o : n2890_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:24  */
  assign n2895_o = mm[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3609:25  */
  assign n2896_o = mm[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3616:13  */
  assign n2897_o = mm[23:16];
  assign n2898_o = mm[31:24];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2899_o = mm[39:32];
  assign n2900_o = mm[47:40];
  assign n2901_o = mm[55:48];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2902_o = mm[63:56];
  assign n2903_o = mm[71:64];
  assign n2904_o = mm[79:72];
  assign n2905_o = mm[87:80];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3616:13  */
  assign n2906_o = mm[95:88];
  assign n2907_o = mm[103:96];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3639:17  */
  assign n2908_o = mm[111:104];
  assign n2909_o = mm[119:112];
  assign n2910_o = mm[127:120];
  assign n2911_o = mm[135:128];
  assign n2912_o = mm[143:136];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3633:13  */
  assign n2913_o = mm[151:144];
  assign n2914_o = mm[159:152];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2915_o = mm[167:160];
  assign n2916_o = mm[175:168];
  assign n2917_o = mm[183:176];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2918_o = mm[191:184];
  assign n2919_o = mm[199:192];
  assign n2920_o = mm[207:200];
  assign n2921_o = mm[215:208];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3616:13  */
  assign n2922_o = mm[223:216];
  assign n2923_o = mm[231:224];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3622:17  */
  assign n2924_o = mm[239:232];
  assign n2925_o = mm[247:240];
  assign n2926_o = mm[255:248];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2927_o = n1625_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  always @*
    case (n2927_o)
      2'b00: n2928_o = n2895_o;
      2'b01: n2928_o = n2896_o;
      2'b10: n2928_o = n2897_o;
      2'b11: n2928_o = n2898_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2929_o = n1625_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  always @*
    case (n2929_o)
      2'b00: n2930_o = n2899_o;
      2'b01: n2930_o = n2900_o;
      2'b10: n2930_o = n2901_o;
      2'b11: n2930_o = n2902_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2931_o = n1625_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  always @*
    case (n2931_o)
      2'b00: n2932_o = n2903_o;
      2'b01: n2932_o = n2904_o;
      2'b10: n2932_o = n2905_o;
      2'b11: n2932_o = n2906_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2933_o = n1625_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  always @*
    case (n2933_o)
      2'b00: n2934_o = n2907_o;
      2'b01: n2934_o = n2908_o;
      2'b10: n2934_o = n2909_o;
      2'b11: n2934_o = n2910_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2935_o = n1625_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  always @*
    case (n2935_o)
      2'b00: n2936_o = n2911_o;
      2'b01: n2936_o = n2912_o;
      2'b10: n2936_o = n2913_o;
      2'b11: n2936_o = n2914_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2937_o = n1625_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  always @*
    case (n2937_o)
      2'b00: n2938_o = n2915_o;
      2'b01: n2938_o = n2916_o;
      2'b10: n2938_o = n2917_o;
      2'b11: n2938_o = n2918_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2939_o = n1625_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  always @*
    case (n2939_o)
      2'b00: n2940_o = n2919_o;
      2'b01: n2940_o = n2920_o;
      2'b10: n2940_o = n2921_o;
      2'b11: n2940_o = n2922_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2941_o = n1625_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  always @*
    case (n2941_o)
      2'b00: n2942_o = n2923_o;
      2'b01: n2942_o = n2924_o;
      2'b10: n2942_o = n2925_o;
      2'b11: n2942_o = n2926_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2943_o = n1625_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  always @*
    case (n2943_o)
      2'b00: n2944_o = n2928_o;
      2'b01: n2944_o = n2930_o;
      2'b10: n2944_o = n2932_o;
      2'b11: n2944_o = n2934_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2945_o = n1625_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  always @*
    case (n2945_o)
      2'b00: n2946_o = n2936_o;
      2'b01: n2946_o = n2938_o;
      2'b10: n2946_o = n2940_o;
      2'b11: n2946_o = n2942_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2947_o = n1625_o[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3610:24  */
  assign n2948_o = n2947_o ? n2946_o : n2944_o;
endmodule

module registerbank
  (input  clk,
   input  rst,
   input  [1:0] phase_o,
   input  [1:0] phase_advp,
   input  phase_adv,
   input  rotate,
   input  [1:0] rw,
   input  [7:0] addr,
   input  [7:0] din,
   input  [7:0] addr_a,
   input  [7:0] addr_b,
   input  [2:0] mmsc,
   input  [7:0] mmsa,
   input  [7:0] mmsi,
   input  [2:0] exc,
   input  [7:0] exa,
   input  [7:0] exi,
   input  [7:0] mmmo,
   input  [7:0] mmapo,
   input  [7:0] mmbpo,
   input  [7:0] ms0o0,
   input  [7:0] ms0o1,
   input  [7:0] ms1o0,
   input  [7:0] ms1o1,
   input  [7:0] ss0o0,
   input  [7:0] ss0o1,
   input  [7:0] ss1o0,
   input  [7:0] ss1o1,
   output [7:0] dout,
   output [7:0] dout_a,
   output [7:0] dout_b,
   output [7:0] mmso,
   output mmsu,
   output [7:0] exo,
   output [1:0] mmmc,
   output [4:0] mmma,
   output [7:0] mmmi,
   output [4:0] mmapa,
   output [4:0] mmbpa,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1);
  wire [4:0] n1171_o;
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
  wire fdelay_o;
  wire n1209_o;
  wire [1:0] n1210_o;
  wire n1212_o;
  wire n1213_o;
  wire n1214_o;
  wire [2:0] n1236_o;
  wire n1237_o;
  wire n1262_o;
  wire [1:0] n1264_o;
  wire n1265_o;
  wire [2:0] n1266_o;
  wire n1269_o;
  wire n1271_o;
  wire [1:0] n1273_o;
  wire n1275_o;
  wire n1276_o;
  wire [2:0] n1277_o;
  wire n1280_o;
  wire [1:0] n1282_o;
  wire n1284_o;
  wire [2:0] n1285_o;
  wire [1:0] n1287_o;
  wire n1289_o;
  wire [2:0] n1290_o;
  wire n1293_o;
  wire n1295_o;
  wire n1297_o;
  wire n1299_o;
  wire [7:0] n1300_o;
  reg [2:0] n1306_o;
  wire n1310_o;
  wire n1312_o;
  wire n1314_o;
  wire n1316_o;
  wire n1318_o;
  wire n1320_o;
  wire n1322_o;
  wire [1:0] n1323_o;
  wire n1325_o;
  wire [7:0] n1327_o;
  wire n1329_o;
  wire [7:0] n1330_o;
  reg [7:0] n1332_o;
  reg n1336_o;
  reg [2:0] n1339_o;
  reg [7:0] n1341_o;
  reg [7:0] n1343_o;
  reg [7:0] n1345_o;
  reg [2:0] n1347_o;
  reg [7:0] n1350_o;
  reg [7:0] n1353_o;
  wire [7:0] mergem0_t_o;
  wire mergem0_s0w;
  wire [6:0] mergem0_s0a;
  wire [7:0] mergem0_s0i;
  wire mergem0_s1w;
  wire [6:0] mergem0_s1a;
  wire [7:0] mergem0_s1i;
  wire [7:0] mergem1_t_o;
  wire mergem1_s0w;
  wire [6:0] mergem1_s0a;
  wire [7:0] mergem1_s0i;
  wire mergem1_s1w;
  wire [6:0] mergem1_s1a;
  wire [7:0] mergem1_s1i;
  wire [7:0] merges0_t_o;
  wire merges0_s0w;
  wire [6:0] merges0_s0a;
  wire [7:0] merges0_s0i;
  wire merges0_s1w;
  wire [6:0] merges0_s1a;
  wire [7:0] merges0_s1i;
  wire [7:0] merges1_t_o;
  wire merges1_s0w;
  wire [6:0] merges1_s0a;
  wire [7:0] merges1_s0i;
  wire merges1_s1w;
  wire [6:0] merges1_s1a;
  wire [7:0] merges1_s1i;
  wire [7:0] muxifa_tao;
  wire [7:0] muxifa_tbo;
  wire muxifa_saw;
  wire [7:0] muxifa_saa;
  wire [7:0] muxifa_sai;
  wire muxifa_sbw;
  wire [7:0] muxifa_sba;
  wire [7:0] muxifa_sbi;
  wire [7:0] muxifb_tao;
  wire [7:0] muxifb_tbo;
  wire muxifb_saw;
  wire [7:0] muxifb_saa;
  wire [7:0] muxifb_sai;
  wire muxifb_sbw;
  wire [7:0] muxifb_sba;
  wire [7:0] muxifb_sbi;
  wire muxguard_o;
  wire [1:0] n1403_o;
  wire [2:0] n1404_o;
  wire n1405_o;
  wire [2:0] n1406_o;
  wire n1407_o;
  wire n1408_o;
  wire [4:0] n1409_o;
  wire [7:0] n1410_o;
  wire [4:0] n1412_o;
  wire [7:0] n1414_o;
  wire n1415_o;
  wire [4:0] n1416_o;
  wire [7:0] n1417_o;
  wire [4:0] n1419_o;
  wire [7:0] n1421_o;
  wire n1423_o;
  wire [2:0] n1424_o;
  wire n1425_o;
  wire n1426_o;
  wire [4:0] n1427_o;
  wire n1430_o;
  wire n1431_o;
  wire [7:0] n1433_o;
  wire [1:0] n1435_o;
  wire [4:0] n1437_o;
  wire [7:0] n1439_o;
  wire n1441_o;
  wire [7:0] n1443_o;
  wire [7:0] n1445_o;
  wire n1447_o;
  wire n1448_o;
  wire [1:0] n1450_o;
  wire n1452_o;
  wire n1453_o;
  wire [1:0] n1456_o;
  wire n1458_o;
  wire n1459_o;
  wire n1462_o;
  wire [7:0] n1464_o;
  wire [7:0] n1466_o;
  wire n1468_o;
  wire [7:0] n1470_o;
  wire [7:0] n1472_o;
  wire [7:0] n1473_o;
  wire n1475_o;
  wire [2:0] n1476_o;
  wire n1477_o;
  wire n1478_o;
  wire [1:0] n1479_o;
  wire [4:0] n1480_o;
  wire [1:0] n1482_o;
  wire n1484_o;
  wire n1485_o;
  wire [7:0] n1487_o;
  wire [1:0] n1489_o;
  wire [4:0] n1491_o;
  wire [7:0] n1493_o;
  wire n1495_o;
  wire [7:0] n1497_o;
  wire [7:0] n1499_o;
  wire [1:0] n1501_o;
  wire n1503_o;
  wire n1504_o;
  wire [7:0] n1506_o;
  wire [1:0] n1508_o;
  wire [4:0] n1510_o;
  wire [7:0] n1512_o;
  wire n1514_o;
  wire [7:0] n1516_o;
  wire [7:0] n1518_o;
  wire n1520_o;
  wire [7:0] n1522_o;
  wire [7:0] n1524_o;
  wire [2:0] n1525_o;
  reg [7:0] n1527_o;
  reg [7:0] n1530_o;
  reg [7:0] n1533_o;
  reg [7:0] n1536_o;
  reg [1:0] n1539_o;
  reg [4:0] n1542_o;
  reg [7:0] n1545_o;
  reg [4:0] n1548_o;
  reg [4:0] n1551_o;
  reg n1554_o;
  reg [7:0] n1556_o;
  reg [7:0] n1559_o;
  reg [7:0] n1562_o;
  reg n1565_o;
  reg [7:0] n1568_o;
  reg [7:0] n1571_o;
  reg [7:0] n1574_o;
  reg n1577_o;
  reg n1580_o;
  reg [2:0] n1588_q;
  reg [2:0] n1592_q;
  reg [7:0] n1593_q;
  reg [7:0] n1594_q;
  reg [7:0] n1595_q;
  reg n1596_q;
  reg n1597_q;
  reg n1598_q;
  reg n1599_q;
  reg n1600_q;
  assign dout = n1527_o;
  assign dout_a = n1530_o;
  assign dout_b = n1533_o;
  assign mmso = n1332_o;
  assign mmsu = n1336_o;
  assign exo = n1536_o;
  assign mmmc = n1539_o;
  assign mmma = n1542_o;
  assign mmmi = n1545_o;
  assign mmapa = n1548_o;
  assign mmbpa = n1551_o;
  assign ms0w0 = mergem0_s0w;
  assign ms0a0 = mergem0_s0a;
  assign ms0i0 = mergem0_s0i;
  assign ms0w1 = mergem1_s0w;
  assign ms0a1 = mergem1_s0a;
  assign ms0i1 = mergem1_s0i;
  assign ms1w0 = mergem0_s1w;
  assign ms1a0 = mergem0_s1a;
  assign ms1i0 = mergem0_s1i;
  assign ms1w1 = mergem1_s1w;
  assign ms1a1 = mergem1_s1a;
  assign ms1i1 = mergem1_s1i;
  assign ss0w0 = merges0_s0w;
  assign ss0a0 = merges0_s0a;
  assign ss0i0 = merges0_s0i;
  assign ss0w1 = merges1_s0w;
  assign ss0a1 = merges1_s0a;
  assign ss0i1 = merges1_s0i;
  assign ss1w0 = merges0_s1w;
  assign ss1a0 = merges0_s1a;
  assign ss1i0 = merges0_s1i;
  assign ss1w1 = merges1_s1w;
  assign ss1a1 = merges1_s1a;
  assign ss1i1 = merges1_s1i;
  assign n1171_o = {phase_adv, phase_advp, phase_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3136:16  */
  assign ss = n1588_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3136:20  */
  assign ssn = n1306_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3137:16  */
  assign phasef = n1214_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3137:24  */
  assign phasestillf = fdelay_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3140:16  */
  assign m0w = muxifa_saw; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3141:16  */
  assign m0a = muxifa_saa; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3142:16  */
  assign m0i = muxifa_sai; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3143:16  */
  assign m0o = mergem0_t_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3145:16  */
  assign m1w = muxifb_saw; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3146:16  */
  assign m1a = muxifb_saa; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3147:16  */
  assign m1i = muxifb_sai; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3148:16  */
  assign m1o = mergem1_t_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3150:16  */
  assign s0w = muxifa_sbw; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3151:16  */
  assign s0a = muxifa_sba; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3152:16  */
  assign s0i = muxifa_sbi; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3153:16  */
  assign s0o = merges0_t_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3155:16  */
  assign s1w = muxifb_sbw; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3156:16  */
  assign s1a = muxifb_sba; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3157:16  */
  assign s1i = muxifb_sbi; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3158:16  */
  assign s1o = merges1_t_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3161:16  */
  assign maw = n1554_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3162:16  */
  assign maa = n1556_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3163:16  */
  assign mai = n1559_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3164:16  */
  assign mao = muxifa_tao; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3166:16  */
  assign mbw = 1'b0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3167:16  */
  assign mba = n1562_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3168:16  */
  assign mbi = 8'b00000000; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3169:16  */
  assign mbo = muxifb_tao; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3171:16  */
  assign saw = n1565_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3172:16  */
  assign saa = n1568_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3173:16  */
  assign sai = n1571_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3174:16  */
  assign sao = muxifa_tbo; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3176:16  */
  assign sbw = 1'bX; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3177:16  */
  assign sba = 8'bX; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3178:16  */
  assign sbi = 8'bX; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3182:16  */
  assign sc = n1339_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3182:20  */
  assign scff = n1592_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3183:16  */
  assign sa = n1341_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3183:20  */
  assign saff = n1593_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3184:16  */
  assign si = n1343_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3184:20  */
  assign siff = n1594_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3185:16  */
  assign so = n1345_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3185:20  */
  assign soff = n1595_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3187:16  */
  assign isc = n1347_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3188:16  */
  assign isa = n1350_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3189:16  */
  assign isi = n1353_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3190:16  */
  assign iso = n1574_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3193:16  */
  assign rotint = muxguard_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3194:16  */
  assign amms = n1596_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3194:22  */
  assign bmms = n1597_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3195:16  */
  assign amma = n1577_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3195:22  */
  assign bmma = n1580_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3196:16  */
  assign ammi = n1598_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3196:22  */
  assign bmmi = n1599_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3197:16  */
  assign mmasliceff = n1600_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3200:9  */
  n_delay_3 fdelay (
    .clk(clk),
    .rst(rst),
    .i(phasef),
    .o(fdelay_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3209:37  */
  assign n1209_o = n1171_o[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3209:57  */
  assign n1210_o = n1171_o[3:2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3209:62  */
  assign n1212_o = n1210_o == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3209:47  */
  assign n1213_o = n1212_o & n1209_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3209:26  */
  assign n1214_o = n1213_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3225:63  */
  assign n1236_o = addr[7:5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3225:55  */
  assign n1237_o = &(n1236_o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3254:17  */
  assign n1262_o = ss == 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3255:53  */
  assign n1264_o = mmsc[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3255:45  */
  assign n1265_o = ^(n1264_o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3255:39  */
  assign n1266_o = n1265_o ? 3'b010 : 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3255:17  */
  assign n1269_o = ss == 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3256:17  */
  assign n1271_o = ss == 3'b010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3257:50  */
  assign n1273_o = n1171_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3257:52  */
  assign n1275_o = n1273_o == 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3257:56  */
  assign n1276_o = n1275_o | phasestillf;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3257:39  */
  assign n1277_o = n1276_o ? 3'b100 : 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3257:17  */
  assign n1280_o = ss == 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3258:48  */
  assign n1282_o = scff[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3258:61  */
  assign n1284_o = n1282_o == 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3258:39  */
  assign n1285_o = n1284_o ? 3'b110 : n1290_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3259:48  */
  assign n1287_o = scff[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3259:61  */
  assign n1289_o = n1287_o == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3259:31  */
  assign n1290_o = n1289_o ? 3'b101 : 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3258:17  */
  assign n1293_o = ss == 3'b100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3261:17  */
  assign n1295_o = ss == 3'b110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3262:17  */
  assign n1297_o = ss == 3'b101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3263:17  */
  assign n1299_o = ss == 3'b111;
  assign n1300_o = {n1299_o, n1297_o, n1295_o, n1293_o, n1280_o, n1271_o, n1269_o, n1262_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3253:13  */
  always @*
    case (n1300_o)
      8'b10000000: n1306_o = 3'b000;
      8'b01000000: n1306_o = 3'b111;
      8'b00100000: n1306_o = 3'b111;
      8'b00010000: n1306_o = n1285_o;
      8'b00001000: n1306_o = n1277_o;
      8'b00000100: n1306_o = 3'b011;
      8'b00000010: n1306_o = n1266_o;
      8'b00000001: n1306_o = 3'b001;
      default: n1306_o = ss;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3283:17  */
  assign n1310_o = ss == 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3289:17  */
  assign n1312_o = ss == 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3293:17  */
  assign n1314_o = ss == 3'b010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3294:17  */
  assign n1316_o = ss == 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3295:17  */
  assign n1318_o = ss == 3'b100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3299:17  */
  assign n1320_o = ss == 3'b101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3303:17  */
  assign n1322_o = ss == 3'b110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3307:43  */
  assign n1323_o = scff[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3307:56  */
  assign n1325_o = n1323_o == 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3307:21  */
  assign n1327_o = n1325_o ? soff : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3305:17  */
  assign n1329_o = ss == 3'b111;
  assign n1330_o = {n1329_o, n1322_o, n1320_o, n1318_o, n1316_o, n1314_o, n1312_o, n1310_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3282:13  */
  always @*
    case (n1330_o)
      8'b10000000: n1332_o = n1327_o;
      8'b01000000: n1332_o = 8'b00000000;
      8'b00100000: n1332_o = 8'b00000000;
      8'b00010000: n1332_o = 8'b00000000;
      8'b00001000: n1332_o = 8'b00000000;
      8'b00000100: n1332_o = 8'b00000000;
      8'b00000010: n1332_o = 8'b00000000;
      8'b00000001: n1332_o = 8'b00000000;
      default: n1332_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3282:13  */
  always @*
    case (n1330_o)
      8'b10000000: n1336_o = 1'b1;
      8'b01000000: n1336_o = 1'b0;
      8'b00100000: n1336_o = 1'b0;
      8'b00010000: n1336_o = 1'b0;
      8'b00001000: n1336_o = 1'b0;
      8'b00000100: n1336_o = 1'b0;
      8'b00000010: n1336_o = 1'b0;
      8'b00000001: n1336_o = 1'b0;
      default: n1336_o = 1'b0;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3282:13  */
  always @*
    case (n1330_o)
      8'b10000000: n1339_o = scff;
      8'b01000000: n1339_o = scff;
      8'b00100000: n1339_o = scff;
      8'b00010000: n1339_o = scff;
      8'b00001000: n1339_o = scff;
      8'b00000100: n1339_o = scff;
      8'b00000010: n1339_o = mmsc;
      8'b00000001: n1339_o = 3'b000;
      default: n1339_o = scff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3282:13  */
  always @*
    case (n1330_o)
      8'b10000000: n1341_o = saff;
      8'b01000000: n1341_o = saff;
      8'b00100000: n1341_o = saff;
      8'b00010000: n1341_o = saff;
      8'b00001000: n1341_o = saff;
      8'b00000100: n1341_o = saff;
      8'b00000010: n1341_o = mmsa;
      8'b00000001: n1341_o = 8'b00000000;
      default: n1341_o = saff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3282:13  */
  always @*
    case (n1330_o)
      8'b10000000: n1343_o = siff;
      8'b01000000: n1343_o = siff;
      8'b00100000: n1343_o = siff;
      8'b00010000: n1343_o = siff;
      8'b00001000: n1343_o = siff;
      8'b00000100: n1343_o = siff;
      8'b00000010: n1343_o = mmsi;
      8'b00000001: n1343_o = 8'b00000000;
      default: n1343_o = siff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3282:13  */
  always @*
    case (n1330_o)
      8'b10000000: n1345_o = soff;
      8'b01000000: n1345_o = iso;
      8'b00100000: n1345_o = soff;
      8'b00010000: n1345_o = soff;
      8'b00001000: n1345_o = soff;
      8'b00000100: n1345_o = soff;
      8'b00000010: n1345_o = soff;
      8'b00000001: n1345_o = 8'b00000000;
      default: n1345_o = soff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3282:13  */
  always @*
    case (n1330_o)
      8'b10000000: n1347_o = 3'b000;
      8'b01000000: n1347_o = 3'b000;
      8'b00100000: n1347_o = sc;
      8'b00010000: n1347_o = sc;
      8'b00001000: n1347_o = 3'b000;
      8'b00000100: n1347_o = 3'b000;
      8'b00000010: n1347_o = 3'b000;
      8'b00000001: n1347_o = 3'b000;
      default: n1347_o = 3'b000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3282:13  */
  always @*
    case (n1330_o)
      8'b10000000: n1350_o = 8'b00000000;
      8'b01000000: n1350_o = 8'b00000000;
      8'b00100000: n1350_o = sa;
      8'b00010000: n1350_o = sa;
      8'b00001000: n1350_o = 8'b00000000;
      8'b00000100: n1350_o = 8'b00000000;
      8'b00000010: n1350_o = 8'b00000000;
      8'b00000001: n1350_o = 8'b00000000;
      default: n1350_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3282:13  */
  always @*
    case (n1330_o)
      8'b10000000: n1353_o = 8'b00000000;
      8'b01000000: n1353_o = 8'b00000000;
      8'b00100000: n1353_o = si;
      8'b00010000: n1353_o = si;
      8'b00001000: n1353_o = 8'b00000000;
      8'b00000100: n1353_o = 8'b00000000;
      8'b00000010: n1353_o = 8'b00000000;
      8'b00000001: n1353_o = 8'b00000000;
      default: n1353_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3312:9  */
  srammergeif mergem0 (
    .clk(clk),
    .rst(rst),
    .t_w(m0w),
    .t_a(m0a),
    .t_i(m0i),
    .s0o(ms0o0),
    .s1o(ms1o0),
    .t_o(mergem0_t_o),
    .s0w(mergem0_s0w),
    .s0a(mergem0_s0a),
    .s0i(mergem0_s0i),
    .s1w(mergem0_s1w),
    .s1a(mergem0_s1a),
    .s1i(mergem0_s1i));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3329:9  */
  srammergeif mergem1 (
    .clk(clk),
    .rst(rst),
    .t_w(m1w),
    .t_a(m1a),
    .t_i(m1i),
    .s0o(ms0o1),
    .s1o(ms1o1),
    .t_o(mergem1_t_o),
    .s0w(mergem1_s0w),
    .s0a(mergem1_s0a),
    .s0i(mergem1_s0i),
    .s1w(mergem1_s1w),
    .s1a(mergem1_s1a),
    .s1i(mergem1_s1i));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3346:9  */
  srammergeif merges0 (
    .clk(clk),
    .rst(rst),
    .t_w(s0w),
    .t_a(s0a),
    .t_i(s0i),
    .s0o(ss0o0),
    .s1o(ss1o0),
    .t_o(merges0_t_o),
    .s0w(merges0_s0w),
    .s0a(merges0_s0a),
    .s0i(merges0_s0i),
    .s1w(merges0_s1w),
    .s1a(merges0_s1a),
    .s1i(merges0_s1i));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3363:9  */
  srammergeif merges1 (
    .clk(clk),
    .rst(rst),
    .t_w(s1w),
    .t_a(s1a),
    .t_i(s1i),
    .s0o(ss0o1),
    .s1o(ss1o1),
    .t_o(merges1_t_o),
    .s0w(merges1_s0w),
    .s0a(merges1_s0a),
    .s0i(merges1_s0i),
    .s1w(merges1_s1w),
    .s1a(merges1_s1a),
    .s1i(merges1_s1i));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3381:9  */
  sramcrossoverif muxifa (
    .sel(rotint),
    .taw(maw),
    .taa(maa),
    .tai(mai),
    .tbw(saw),
    .tba(saa),
    .tbi(sai),
    .sao(m0o),
    .sbo(s0o),
    .tao(muxifa_tao),
    .tbo(muxifa_tbo),
    .saw(muxifa_saw),
    .saa(muxifa_saa),
    .sai(muxifa_sai),
    .sbw(muxifa_sbw),
    .sba(muxifa_sba),
    .sbi(muxifa_sbi));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3404:9  */
  sramcrossoverif muxifb (
    .sel(rotint),
    .taw(mbw),
    .taa(mba),
    .tai(mbi),
    .tbw(sbw),
    .tba(sba),
    .tbi(sbi),
    .sao(m1o),
    .sbo(s1o),
    .tao(muxifb_tao),
    .tbo(),
    .saw(muxifb_saw),
    .saa(muxifb_saa),
    .sai(muxifb_sai),
    .sbw(muxifb_sbw),
    .sba(muxifb_sba),
    .sbi(muxifb_sbi));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3428:9  */
  phasedupdateguardif muxguard (
    .clk(clk),
    .rst(rst),
    .phase_allow(phasef),
    .trq(rotate),
    .o(muxguard_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:24  */
  assign n1403_o = n1171_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3473:39  */
  assign n1404_o = addr_a[7:5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3473:29  */
  assign n1405_o = &(n1404_o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3474:39  */
  assign n1406_o = addr_b[7:5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3474:29  */
  assign n1407_o = &(n1406_o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3476:30  */
  assign n1408_o = amms | ammi;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3477:40  */
  assign n1409_o = addr_a[4:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3476:21  */
  assign n1410_o = n1408_o ? mmapo : mao;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3476:21  */
  assign n1412_o = n1408_o ? n1409_o : 5'b00000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3476:21  */
  assign n1414_o = n1408_o ? 8'b00000000 : addr_a;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3486:30  */
  assign n1415_o = bmms | bmmi;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3487:40  */
  assign n1416_o = addr_b[4:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3486:21  */
  assign n1417_o = n1415_o ? mmbpo : mbo;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3486:21  */
  assign n1419_o = n1415_o ? n1416_o : 5'b00000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3486:21  */
  assign n1421_o = n1415_o ? 8'b00000000 : addr_b;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3472:17  */
  assign n1423_o = n1403_o == 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3496:41  */
  assign n1424_o = addr[7:5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3496:33  */
  assign n1425_o = &(n1424_o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3498:34  */
  assign n1426_o = n1425_o | mmasliceff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3500:37  */
  assign n1427_o = addr[4:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3504:44  */
  assign n1430_o = rw == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3504:36  */
  assign n1431_o = n1430_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3498:21  */
  assign n1433_o = n1426_o ? mmmo : mao;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3498:21  */
  assign n1435_o = n1426_o ? rw : 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3498:21  */
  assign n1437_o = n1426_o ? n1427_o : 5'b00000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3498:21  */
  assign n1439_o = n1426_o ? din : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3498:21  */
  assign n1441_o = n1426_o ? 1'b0 : n1431_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3498:21  */
  assign n1443_o = n1426_o ? 8'b00000000 : addr;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3498:21  */
  assign n1445_o = n1426_o ? 8'b00000000 : din;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3495:17  */
  assign n1447_o = n1403_o == 2'b11;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3510:27  */
  assign n1448_o = isc[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3511:44  */
  assign n1450_o = isc[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3511:57  */
  assign n1452_o = n1450_o == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3511:36  */
  assign n1453_o = n1452_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3516:44  */
  assign n1456_o = isc[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3516:57  */
  assign n1458_o = n1456_o == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3516:36  */
  assign n1459_o = n1458_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3510:21  */
  assign n1462_o = n1448_o ? n1453_o : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3510:21  */
  assign n1464_o = n1448_o ? isa : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3510:21  */
  assign n1466_o = n1448_o ? isi : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3510:21  */
  assign n1468_o = n1448_o ? 1'b0 : n1459_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3510:21  */
  assign n1470_o = n1448_o ? 8'b00000000 : isa;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3510:21  */
  assign n1472_o = n1448_o ? 8'b00000000 : isi;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3510:21  */
  assign n1473_o = n1448_o ? mao : sao;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3509:17  */
  assign n1475_o = n1403_o == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3522:40  */
  assign n1476_o = exa[7:5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3522:33  */
  assign n1477_o = &(n1476_o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:27  */
  assign n1478_o = exc[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3525:40  */
  assign n1479_o = exc[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3526:40  */
  assign n1480_o = exa[4:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3530:48  */
  assign n1482_o = exc[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3530:61  */
  assign n1484_o = n1482_o == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3530:40  */
  assign n1485_o = n1484_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3524:25  */
  assign n1487_o = n1477_o ? mmmo : mao;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3524:25  */
  assign n1489_o = n1477_o ? n1479_o : 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3524:25  */
  assign n1491_o = n1477_o ? n1480_o : 5'b00000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3524:25  */
  assign n1493_o = n1477_o ? exi : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3524:25  */
  assign n1495_o = n1477_o ? 1'b0 : n1485_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3524:25  */
  assign n1497_o = n1477_o ? 8'b00000000 : exa;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3524:25  */
  assign n1499_o = n1477_o ? 8'b00000000 : exi;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3536:44  */
  assign n1501_o = exc[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3536:57  */
  assign n1503_o = n1501_o == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3536:36  */
  assign n1504_o = n1503_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:21  */
  assign n1506_o = n1478_o ? n1487_o : sao;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:21  */
  assign n1508_o = n1478_o ? n1489_o : 2'b00;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:21  */
  assign n1510_o = n1478_o ? n1491_o : 5'b00000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:21  */
  assign n1512_o = n1478_o ? n1493_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:21  */
  assign n1514_o = n1478_o ? n1495_o : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:21  */
  assign n1516_o = n1478_o ? n1497_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:21  */
  assign n1518_o = n1478_o ? n1499_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:21  */
  assign n1520_o = n1478_o ? 1'b0 : n1504_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:21  */
  assign n1522_o = n1478_o ? 8'b00000000 : exa;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3523:21  */
  assign n1524_o = n1478_o ? 8'b00000000 : exi;
  assign n1525_o = {n1475_o, n1447_o, n1423_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1527_o = 8'b00000000;
      3'b010: n1527_o = n1433_o;
      3'b001: n1527_o = 8'b00000000;
      default: n1527_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1530_o = 8'b00000000;
      3'b010: n1530_o = 8'b00000000;
      3'b001: n1530_o = n1410_o;
      default: n1530_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1533_o = 8'b00000000;
      3'b010: n1533_o = 8'b00000000;
      3'b001: n1533_o = n1417_o;
      default: n1533_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1536_o = 8'b00000000;
      3'b010: n1536_o = 8'b00000000;
      3'b001: n1536_o = 8'b00000000;
      default: n1536_o = n1506_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1539_o = 2'b00;
      3'b010: n1539_o = n1435_o;
      3'b001: n1539_o = 2'b00;
      default: n1539_o = n1508_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1542_o = 5'b00000;
      3'b010: n1542_o = n1437_o;
      3'b001: n1542_o = 5'b00000;
      default: n1542_o = n1510_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1545_o = 8'b00000000;
      3'b010: n1545_o = n1439_o;
      3'b001: n1545_o = 8'b00000000;
      default: n1545_o = n1512_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1548_o = 5'b00000;
      3'b010: n1548_o = 5'b00000;
      3'b001: n1548_o = n1412_o;
      default: n1548_o = 5'b00000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1551_o = 5'b00000;
      3'b010: n1551_o = 5'b00000;
      3'b001: n1551_o = n1419_o;
      default: n1551_o = 5'b00000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1554_o = n1462_o;
      3'b010: n1554_o = n1441_o;
      3'b001: n1554_o = 1'b0;
      default: n1554_o = n1514_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1556_o = n1464_o;
      3'b010: n1556_o = n1443_o;
      3'b001: n1556_o = n1414_o;
      default: n1556_o = n1516_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1559_o = n1466_o;
      3'b010: n1559_o = n1445_o;
      3'b001: n1559_o = 8'b00000000;
      default: n1559_o = n1518_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1562_o = 8'b00000000;
      3'b010: n1562_o = 8'b00000000;
      3'b001: n1562_o = n1421_o;
      default: n1562_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1565_o = n1468_o;
      3'b010: n1565_o = 1'b0;
      3'b001: n1565_o = 1'b0;
      default: n1565_o = n1520_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1568_o = n1470_o;
      3'b010: n1568_o = 8'b00000000;
      3'b001: n1568_o = 8'b00000000;
      default: n1568_o = n1522_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1571_o = n1472_o;
      3'b010: n1571_o = 8'b00000000;
      3'b001: n1571_o = 8'b00000000;
      default: n1571_o = n1524_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1574_o = n1473_o;
      3'b010: n1574_o = 8'b00000000;
      3'b001: n1574_o = 8'b00000000;
      default: n1574_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1577_o = 1'b0;
      3'b010: n1577_o = 1'b0;
      3'b001: n1577_o = n1405_o;
      default: n1577_o = 1'b0;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3471:13  */
  always @*
    case (n1525_o)
      3'b100: n1580_o = 1'b0;
      3'b010: n1580_o = 1'b0;
      3'b001: n1580_o = n1407_o;
      default: n1580_o = 1'b0;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1588_q <= 3'b000;
    else
      n1588_q <= ssn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1592_q <= 3'b000;
    else
      n1592_q <= sc;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1593_q <= 8'b00000000;
    else
      n1593_q <= sa;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1594_q <= 8'b00000000;
    else
      n1594_q <= si;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1595_q <= 8'b00000000;
    else
      n1595_q <= so;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3213:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1596_q <= 1'b0;
    else
      n1596_q <= ammi;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3219:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1597_q <= 1'b0;
    else
      n1597_q <= bmmi;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3213:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1598_q <= 1'b0;
    else
      n1598_q <= amma;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3219:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1599_q <= 1'b0;
    else
      n1599_q <= bmma;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3225:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1600_q <= 1'b0;
    else
      n1600_q <= n1237_o;
endmodule

module fsmphaseif_3_6_5_4
  (input  clk,
   input  rst,
   input  en,
   output [1:0] p_o,
   output [1:0] p_advp,
   output p_adv);
  wire [1:0] n1096_o;
  wire [1:0] n1097_o;
  wire n1098_o;
  wire [2:0] cf;
  wire [2:0] ca;
  wire [2:0] ce;
  wire n1102_o;
  wire n1104_o;
  wire n1106_o;
  wire [2:0] n1108_o;
  wire [4:0] n1111_o;
  wire [2:0] n1113_o;
  wire [2:0] n1115_o;
  wire [2:0] n1117_o;
  wire n1119_o;
  wire [2:0] n1121_o;
  wire [2:0] n1123_o;
  wire [4:0] n1126_o;
  wire [2:0] n1127_o;
  wire [4:0] n1128_o;
  wire n1129_o;
  wire [2:0] n1130_o;
  wire [2:0] n1131_o;
  wire n1133_o;
  wire [2:0] n1135_o;
  wire [2:0] n1137_o;
  wire [4:0] n1140_o;
  wire [2:0] n1141_o;
  wire [4:0] n1142_o;
  wire [2:0] n1143_o;
  wire [2:0] n1144_o;
  wire n1145_o;
  wire [4:0] n1147_o;
  wire [2:0] n1149_o;
  wire [2:0] n1151_o;
  wire [2:0] n1153_o;
  reg [2:0] n1167_q;
  reg [2:0] n1168_q;
  reg [2:0] n1169_q;
  reg [4:0] n1170_q;
  assign p_o = n1096_o;
  assign p_advp = n1097_o;
  assign p_adv = n1098_o;
  assign n1096_o = n1170_q[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:407:17  */
  assign n1097_o = n1170_q[3:2];
  assign n1098_o = n1170_q[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1859:12  */
  assign cf = n1167_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1859:15  */
  assign ca = n1168_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1859:18  */
  assign ce = n1169_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1872:23  */
  assign n1102_o = cf == 3'b110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1874:27  */
  assign n1104_o = ca == 3'b101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1876:31  */
  assign n1106_o = ce == 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1883:38  */
  assign n1108_o = ce + 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1876:25  */
  assign n1111_o = n1106_o ? 5'b10111 : 5'b00111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1874:21  */
  assign n1113_o = n1129_o ? 3'b000 : cf;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1876:25  */
  assign n1115_o = n1106_o ? 3'b000 : ca;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1876:25  */
  assign n1117_o = n1106_o ? 3'b000 : n1108_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1887:31  */
  assign n1119_o = ca == 3'b100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1888:38  */
  assign n1121_o = ca + 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1891:38  */
  assign n1123_o = ca + 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1887:25  */
  assign n1126_o = n1119_o ? 5'b11110 : 5'b01110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1887:25  */
  assign n1127_o = n1119_o ? n1121_o : n1123_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1874:21  */
  assign n1128_o = n1104_o ? n1111_o : n1126_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1874:21  */
  assign n1129_o = n1106_o & n1104_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1874:21  */
  assign n1130_o = n1104_o ? n1115_o : n1127_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1872:17  */
  assign n1131_o = n1145_o ? n1117_o : ce;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1896:27  */
  assign n1133_o = cf == 3'b101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1897:34  */
  assign n1135_o = cf + 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1900:34  */
  assign n1137_o = cf + 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1896:21  */
  assign n1140_o = n1133_o ? 5'b11001 : 5'b01001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1896:21  */
  assign n1141_o = n1133_o ? n1135_o : n1137_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1872:17  */
  assign n1142_o = n1102_o ? n1128_o : n1140_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1872:17  */
  assign n1143_o = n1102_o ? n1113_o : n1141_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1872:17  */
  assign n1144_o = n1102_o ? n1130_o : ca;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1872:17  */
  assign n1145_o = n1104_o & n1102_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1871:13  */
  assign n1147_o = en ? n1142_o : 5'b00000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1871:13  */
  assign n1149_o = en ? n1143_o : 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1871:13  */
  assign n1151_o = en ? n1144_o : 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1871:13  */
  assign n1153_o = en ? n1131_o : 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1167_q <= 3'b000;
    else
      n1167_q <= n1149_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1168_q <= 3'b000;
    else
      n1168_q <= n1151_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1169_q <= 3'b000;
    else
      n1169_q <= n1153_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1170_q <= 5'b00000;
    else
      n1170_q <= n1147_o;
endmodule

module edgendr_618693d4c2afb4e3ef2e619ba31282512d1bc813
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n1092_o;
  reg n1094_q;
  assign o = n1092_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:393:16  */
  always @*
    prev = n1094_q; // (isignal)
  initial
    prev = 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:408:28  */
  assign n1092_o = i ^ prev;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:400:21  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1094_q <= 1'b0;
    else
      n1094_q <= i;
endmodule

module den_ffn_2
  (input  clk,
   input  rst,
   input  en,
   input  [1:0] i,
   output [1:0] o);
  wire [1:0] n1078_o;
  reg [1:0] n1079_q;
  assign o = n1079_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:117:13  */
  assign n1078_o = en ? i : n1079_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:117:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1079_q <= 2'b00;
    else
      n1079_q <= n1078_o;
endmodule

module sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e
  (input  clk,
   input  s,
   input  r,
   output o);
  wire n1064_o;
  wire n1066_o;
  reg n1069_q;
  assign o = n1069_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:150:21  */
  assign n1064_o = s ? 1'b1 : n1069_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:148:21  */
  assign n1066_o = r ? 1'b0 : n1064_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:147:17  */
  always @(posedge clk)
    n1069_q <= n1066_o;
  initial
    n1069_q = 1'b0;
endmodule

module edgendr_5040372d2656ec5c7d07bb1171905cc70d066a1a
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n1054_o;
  wire n1055_o;
  reg n1057_q;
  assign o = n1055_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:393:16  */
  always @*
    prev = n1057_q; // (isignal)
  initial
    prev = 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:425:33  */
  assign n1054_o = ~prev;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:425:28  */
  assign n1055_o = i & n1054_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:417:21  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1057_q <= 1'b0;
    else
      n1057_q <= i;
endmodule

module uartrxif
  (input  clk,
   input  rst,
   input  [23:0] ticks,
   input  rx,
   input  ack,
   output av,
   output [7:0] o);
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
  wire rx_sync_o;
  wire rxf_edge_o;
  wire rxen_o;
  wire clkif_cx;
  wire clkif_cy;
  wire n909_o;
  wire [3:0] n911_o;
  wire n914_o;
  wire [3:0] n916_o;
  wire n919_o;
  wire n921_o;
  wire [3:0] n922_o;
  wire n925_o;
  wire [3:0] n927_o;
  wire n930_o;
  wire n933_o;
  wire [3:0] n934_o;
  wire n937_o;
  wire [3:0] n939_o;
  wire n942_o;
  wire [3:0] n944_o;
  wire n947_o;
  wire [3:0] n949_o;
  wire n952_o;
  wire [8:0] n953_o;
  reg [3:0] n955_o;
  wire n959_o;
  wire n961_o;
  wire n963_o;
  wire n965_o;
  wire n967_o;
  wire [2:0] n969_o;
  wire n974_o;
  wire n976_o;
  wire n978_o;
  wire n980_o;
  wire [8:0] n981_o;
  reg n985_o;
  reg [7:0] n989_o;
  reg n995_o;
  reg [2:0] n999_o;
  reg [7:0] n1002_o;
  reg [3:0] n1004_q;
  reg [2:0] n1005_q;
  reg [7:0] n1006_q;
  wire n1007_o;
  wire n1008_o;
  wire n1009_o;
  wire n1010_o;
  wire n1011_o;
  wire n1012_o;
  wire n1013_o;
  wire n1014_o;
  wire n1015_o;
  wire n1016_o;
  wire n1017_o;
  wire n1018_o;
  wire n1019_o;
  wire n1020_o;
  wire n1021_o;
  wire n1022_o;
  wire n1023_o;
  wire n1024_o;
  wire n1025_o;
  wire n1026_o;
  wire n1027_o;
  wire n1028_o;
  wire n1029_o;
  wire n1030_o;
  wire n1031_o;
  wire n1032_o;
  wire n1033_o;
  wire n1034_o;
  wire n1035_o;
  wire n1036_o;
  wire n1037_o;
  wire n1038_o;
  wire n1039_o;
  wire n1040_o;
  wire [7:0] n1041_o;
  assign av = n985_o;
  assign o = n989_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1555:12  */
  assign s = n1004_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1555:15  */
  assign sn = n955_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1557:12  */
  assign rxs = rx_sync_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1557:17  */
  assign rxf = rxf_edge_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1558:12  */
  assign rx_en = rxen_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1560:12  */
  assign cdr = n995_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1560:17  */
  assign cd = clkif_cy; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1562:12  */
  assign bc = n999_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1562:16  */
  assign bcff = n1005_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1563:12  */
  assign d = n1002_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1563:15  */
  assign dff = n1006_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1566:9  */
  sync2 rx_sync (
    .clk(clk),
    .rst(rst),
    .i(rx),
    .o(rx_sync_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1573:9  */
  edger_444d4678962b430a220e65fc651441febdde9a5b rxf_edge (
    .clk(clk),
    .rst(rst),
    .i(rxs),
    .o(rxf_edge_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1583:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e rxen (
    .clk(clk),
    .s(rxf),
    .r(cdr),
    .o(rxen_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1592:9  */
  uartclkif clkif (
    .clk(clk),
    .rst(rst),
    .en(rx_en),
    .ticks(ticks),
    .cx(),
    .cy(clkif_cy));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1622:17  */
  assign n909_o = s == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1623:39  */
  assign n911_o = rxf ? 4'b0010 : 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1623:17  */
  assign n914_o = s == 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1624:38  */
  assign n916_o = cd ? 4'b0011 : 4'b0010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1624:17  */
  assign n919_o = s == 4'b0010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1625:48  */
  assign n921_o = ~rxs;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1625:39  */
  assign n922_o = n921_o ? 4'b0100 : 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1625:17  */
  assign n925_o = s == 4'b0011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1626:38  */
  assign n927_o = cd ? 4'b0101 : 4'b0100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1626:17  */
  assign n930_o = s == 4'b0100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1627:49  */
  assign n933_o = bcff == 3'b111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1627:39  */
  assign n934_o = n933_o ? 4'b0110 : 4'b0100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1627:17  */
  assign n937_o = s == 4'b0101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1628:38  */
  assign n939_o = cd ? 4'b0111 : 4'b0110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1628:17  */
  assign n942_o = s == 4'b0110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1629:39  */
  assign n944_o = rxs ? 4'b1000 : 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1629:17  */
  assign n947_o = s == 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1630:39  */
  assign n949_o = ack ? 4'b0000 : 4'b1000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1630:17  */
  assign n952_o = s == 4'b1000;
  assign n953_o = {n952_o, n947_o, n942_o, n937_o, n930_o, n925_o, n919_o, n914_o, n909_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1621:13  */
  always @*
    case (n953_o)
      9'b100000000: n955_o = n949_o;
      9'b010000000: n955_o = n944_o;
      9'b001000000: n955_o = n939_o;
      9'b000100000: n955_o = n934_o;
      9'b000010000: n955_o = n927_o;
      9'b000001000: n955_o = n922_o;
      9'b000000100: n955_o = n916_o;
      9'b000000010: n955_o = n911_o;
      9'b000000001: n955_o = 4'b0001;
      default: n955_o = s;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1646:17  */
  assign n959_o = s == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1650:17  */
  assign n961_o = s == 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1651:17  */
  assign n963_o = s == 4'b0010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1652:17  */
  assign n965_o = s == 4'b0011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1653:17  */
  assign n967_o = s == 4'b0100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1655:32  */
  assign n969_o = bcff + 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1654:17  */
  assign n974_o = s == 4'b0101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1657:17  */
  assign n976_o = s == 4'b0110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1658:17  */
  assign n978_o = s == 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1660:17  */
  assign n980_o = s == 4'b1000;
  assign n981_o = {n980_o, n978_o, n976_o, n974_o, n967_o, n965_o, n963_o, n961_o, n959_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1645:13  */
  always @*
    case (n981_o)
      9'b100000000: n985_o = 1'b1;
      9'b010000000: n985_o = 1'b0;
      9'b001000000: n985_o = 1'b0;
      9'b000100000: n985_o = 1'b0;
      9'b000010000: n985_o = 1'b0;
      9'b000001000: n985_o = 1'b0;
      9'b000000100: n985_o = 1'b0;
      9'b000000010: n985_o = 1'b0;
      9'b000000001: n985_o = 1'b0;
      default: n985_o = 1'bX;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1645:13  */
  always @*
    case (n981_o)
      9'b100000000: n989_o = dff;
      9'b010000000: n989_o = 8'b00000000;
      9'b001000000: n989_o = 8'b00000000;
      9'b000100000: n989_o = 8'b00000000;
      9'b000010000: n989_o = 8'b00000000;
      9'b000001000: n989_o = 8'b00000000;
      9'b000000100: n989_o = 8'b00000000;
      9'b000000010: n989_o = 8'b00000000;
      9'b000000001: n989_o = 8'b00000000;
      default: n989_o = 8'bX;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1645:13  */
  always @*
    case (n981_o)
      9'b100000000: n995_o = 1'b0;
      9'b010000000: n995_o = 1'b1;
      9'b001000000: n995_o = 1'b0;
      9'b000100000: n995_o = 1'b0;
      9'b000010000: n995_o = 1'b0;
      9'b000001000: n995_o = 1'b0;
      9'b000000100: n995_o = 1'b0;
      9'b000000010: n995_o = 1'b0;
      9'b000000001: n995_o = 1'b1;
      default: n995_o = 1'bX;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1645:13  */
  always @*
    case (n981_o)
      9'b100000000: n999_o = bcff;
      9'b010000000: n999_o = bcff;
      9'b001000000: n999_o = bcff;
      9'b000100000: n999_o = n969_o;
      9'b000010000: n999_o = bcff;
      9'b000001000: n999_o = bcff;
      9'b000000100: n999_o = bcff;
      9'b000000010: n999_o = bcff;
      9'b000000001: n999_o = 3'b000;
      default: n999_o = 3'bX;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1645:13  */
  always @*
    case (n981_o)
      9'b100000000: n1002_o = dff;
      9'b010000000: n1002_o = dff;
      9'b001000000: n1002_o = dff;
      9'b000100000: n1002_o = n1041_o;
      9'b000010000: n1002_o = dff;
      9'b000001000: n1002_o = dff;
      9'b000000100: n1002_o = dff;
      9'b000000010: n1002_o = dff;
      9'b000000001: n1002_o = 8'b00000000;
      default: n1002_o = 8'bX;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1611:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1004_q <= 4'b0000;
    else
      n1004_q <= sn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1611:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1005_q <= 3'b000;
    else
      n1005_q <= bc;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1611:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1006_q <= 8'b00000000;
    else
      n1006_q <= d;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1007_o = bcff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1008_o = ~n1007_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1009_o = bcff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1010_o = ~n1009_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1011_o = n1008_o & n1010_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1012_o = n1008_o & n1009_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1013_o = n1007_o & n1010_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1014_o = n1007_o & n1009_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1015_o = bcff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1016_o = ~n1015_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1017_o = n1011_o & n1016_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1018_o = n1011_o & n1015_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1019_o = n1012_o & n1016_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1020_o = n1012_o & n1015_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1021_o = n1013_o & n1016_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1022_o = n1013_o & n1015_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1023_o = n1014_o & n1016_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1024_o = n1014_o & n1015_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1606:13  */
  assign n1025_o = dff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1026_o = n1017_o ? rxs : n1025_o;
  assign n1027_o = dff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1028_o = n1018_o ? rxs : n1027_o;
  assign n1029_o = dff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1030_o = n1019_o ? rxs : n1029_o;
  assign n1031_o = dff[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1032_o = n1020_o ? rxs : n1031_o;
  assign n1033_o = dff[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1034_o = n1021_o ? rxs : n1033_o;
  assign n1035_o = dff[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1036_o = n1022_o ? rxs : n1035_o;
  assign n1037_o = dff[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1038_o = n1023_o ? rxs : n1037_o;
  assign n1039_o = dff[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1656:21  */
  assign n1040_o = n1024_o ? rxs : n1039_o;
  assign n1041_o = {n1040_o, n1038_o, n1036_o, n1034_o, n1032_o, n1030_o, n1028_o, n1026_o};
endmodule

module uarttxif
  (input  clk,
   input  rst,
   input  [23:0] ticks,
   input  en,
   input  [7:0] i,
   output tx,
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
  wire [7:0] ishift_o;
  wire clkif_cx;
  wire clkif_cy;
  wire n785_o;
  wire [2:0] n787_o;
  wire n790_o;
  wire n792_o;
  wire n795_o;
  wire [2:0] n796_o;
  wire n799_o;
  wire [2:0] n801_o;
  wire n804_o;
  wire [2:0] n806_o;
  wire n809_o;
  wire n811_o;
  wire [6:0] n812_o;
  reg [2:0] n816_o;
  wire n820_o;
  wire n822_o;
  wire [8:0] n824_o;
  wire [9:0] n826_o;
  wire n828_o;
  wire [7:0] n830_o;
  wire [3:0] n832_o;
  wire n836_o;
  wire n838_o;
  wire n840_o;
  wire n842_o;
  wire [6:0] n843_o;
  reg n846_o;
  reg n850_o;
  reg n857_o;
  reg [9:0] n859_o;
  reg [7:0] n861_o;
  reg n863_o;
  reg [2:0] n865_q;
  reg [9:0] n866_q;
  reg [7:0] n867_q;
  reg n868_q;
  wire n869_o;
  wire n870_o;
  wire n871_o;
  wire n872_o;
  wire n873_o;
  wire n874_o;
  wire n875_o;
  wire n876_o;
  wire n877_o;
  wire n878_o;
  wire [1:0] n879_o;
  reg n880_o;
  wire [1:0] n881_o;
  reg n882_o;
  wire n883_o;
  wire n884_o;
  wire n885_o;
  wire n886_o;
  wire n887_o;
  wire n888_o;
  assign tx = txff;
  assign rdy = n846_o;
  assign fin = n850_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1703:12  */
  assign s = n865_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1703:15  */
  assign sn = n816_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1705:12  */
  assign cx = clkif_cx; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1705:16  */
  assign txen = n857_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1707:12  */
  assign idly = ishift_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1709:12  */
  assign id = n859_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1709:16  */
  assign idff = n866_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1710:12  */
  assign c = n861_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1710:15  */
  assign cff = n867_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1711:12  */
  assign txn = n863_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1711:17  */
  assign txff = n868_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1714:9  */
  n_shift_1_8 ishift (
    .clk(clk),
    .rst(rst),
    .i(i),
    .o(ishift_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1727:9  */
  uartclkif clkif (
    .clk(clk),
    .rst(rst),
    .en(txen),
    .ticks(ticks),
    .cx(clkif_cx),
    .cy());
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1756:17  */
  assign n785_o = s == 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1757:38  */
  assign n787_o = en ? 3'b010 : 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1757:17  */
  assign n790_o = s == 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1758:17  */
  assign n792_o = s == 3'b010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1759:48  */
  assign n795_o = cff == 8'b00001001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1759:39  */
  assign n796_o = n795_o ? 3'b101 : 3'b100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1759:17  */
  assign n799_o = s == 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1760:38  */
  assign n801_o = cx ? 3'b011 : 3'b100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1760:17  */
  assign n804_o = s == 3'b100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1761:38  */
  assign n806_o = cx ? 3'b110 : 3'b101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1761:17  */
  assign n809_o = s == 3'b101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1762:17  */
  assign n811_o = s == 3'b110;
  assign n812_o = {n811_o, n809_o, n804_o, n799_o, n792_o, n790_o, n785_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1755:13  */
  always @*
    case (n812_o)
      7'b1000000: n816_o = 3'b000;
      7'b0100000: n816_o = n806_o;
      7'b0010000: n816_o = n801_o;
      7'b0001000: n816_o = n796_o;
      7'b0000100: n816_o = 3'b011;
      7'b0000010: n816_o = n787_o;
      7'b0000001: n816_o = 3'b001;
      default: n816_o = s;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1779:17  */
  assign n820_o = s == 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1782:17  */
  assign n822_o = s == 3'b001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1785:31  */
  assign n824_o = {1'b1, idly};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1785:38  */
  assign n826_o = {n824_o, 1'b0};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1784:17  */
  assign n828_o = s == 3'b010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1787:30  */
  assign n830_o = cff + 8'b00000001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1788:33  */
  assign n832_o = cff[3:0];  // trunc
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1786:17  */
  assign n836_o = s == 3'b011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1789:17  */
  assign n838_o = s == 3'b100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1790:17  */
  assign n840_o = s == 3'b101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1791:17  */
  assign n842_o = s == 3'b110;
  assign n843_o = {n842_o, n840_o, n838_o, n836_o, n828_o, n822_o, n820_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1778:13  */
  always @*
    case (n843_o)
      7'b1000000: n846_o = 1'b0;
      7'b0100000: n846_o = 1'b0;
      7'b0010000: n846_o = 1'b0;
      7'b0001000: n846_o = 1'b0;
      7'b0000100: n846_o = 1'b0;
      7'b0000010: n846_o = 1'b1;
      7'b0000001: n846_o = 1'b0;
      default: n846_o = 1'b0;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1778:13  */
  always @*
    case (n843_o)
      7'b1000000: n850_o = 1'b1;
      7'b0100000: n850_o = 1'b0;
      7'b0010000: n850_o = 1'b0;
      7'b0001000: n850_o = 1'b0;
      7'b0000100: n850_o = 1'b0;
      7'b0000010: n850_o = 1'b0;
      7'b0000001: n850_o = 1'b0;
      default: n850_o = 1'b0;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1778:13  */
  always @*
    case (n843_o)
      7'b1000000: n857_o = 1'b0;
      7'b0100000: n857_o = 1'b1;
      7'b0010000: n857_o = 1'b1;
      7'b0001000: n857_o = 1'b1;
      7'b0000100: n857_o = 1'b1;
      7'b0000010: n857_o = 1'b0;
      7'b0000001: n857_o = 1'b0;
      default: n857_o = 1'b0;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1778:13  */
  always @*
    case (n843_o)
      7'b1000000: n859_o = idff;
      7'b0100000: n859_o = idff;
      7'b0010000: n859_o = idff;
      7'b0001000: n859_o = idff;
      7'b0000100: n859_o = n826_o;
      7'b0000010: n859_o = idff;
      7'b0000001: n859_o = idff;
      default: n859_o = idff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1778:13  */
  always @*
    case (n843_o)
      7'b1000000: n861_o = cff;
      7'b0100000: n861_o = cff;
      7'b0010000: n861_o = cff;
      7'b0001000: n861_o = n830_o;
      7'b0000100: n861_o = cff;
      7'b0000010: n861_o = cff;
      7'b0000001: n861_o = 8'b00000000;
      default: n861_o = cff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1778:13  */
  always @*
    case (n843_o)
      7'b1000000: n863_o = txff;
      7'b0100000: n863_o = txff;
      7'b0010000: n863_o = txff;
      7'b0001000: n863_o = n888_o;
      7'b0000100: n863_o = txff;
      7'b0000010: n863_o = txff;
      7'b0000001: n863_o = 1'b1;
      default: n863_o = txff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n865_q <= 3'b000;
    else
      n865_q <= sn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n866_q <= 10'b0000000000;
    else
      n866_q <= id;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n867_q <= 8'b00000000;
    else
      n867_q <= c;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n868_q <= 1'b1;
    else
      n868_q <= txn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1733:23  */
  assign n869_o = idff[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1723:24  */
  assign n870_o = idff[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1697:9  */
  assign n871_o = idff[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1696:9  */
  assign n872_o = idff[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1691:9  */
  assign n873_o = idff[4];
  assign n874_o = idff[5];
  assign n875_o = idff[6];
  assign n876_o = idff[7];
  assign n877_o = idff[8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1788:33  */
  assign n878_o = idff[9];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1788:32  */
  assign n879_o = n832_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1788:32  */
  always @*
    case (n879_o)
      2'b00: n880_o = n869_o;
      2'b01: n880_o = n870_o;
      2'b10: n880_o = n871_o;
      2'b11: n880_o = n872_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1788:32  */
  assign n881_o = n832_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1788:32  */
  always @*
    case (n881_o)
      2'b00: n882_o = n873_o;
      2'b01: n882_o = n874_o;
      2'b10: n882_o = n875_o;
      2'b11: n882_o = n876_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1738:9  */
  assign n883_o = n832_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1788:32  */
  assign n884_o = n883_o ? n878_o : n877_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1740:13  */
  assign n885_o = n832_o[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1788:32  */
  assign n886_o = n885_o ? n882_o : n880_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1740:13  */
  assign n887_o = n832_o[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1788:32  */
  assign n888_o = n887_o ? n884_o : n886_o;
endmodule

module gpsmiif
  (input  clk,
   input  rst,
   input  [47:0] gpsmi_mm_i,
   input  [5:0] gpsmi_mm_u,
   input  [5:0] gpsmi_i,
   output [47:0] gpsmi_mm_o,
   output [5:0] gpsmi_mm_n,
   output [5:0] gpsmi_o);
  wire in_gpsmi_n1_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n1_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n1_gpsmi_gpsmi_u;
  localparam n706_o = 1'b0;
  localparam [7:0] n707_o = 8'b00000000;
  wire n710_o;
  wire in_gpsmi_n2_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n2_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n2_gpsmi_gpsmi_u;
  localparam n711_o = 1'b0;
  localparam [7:0] n712_o = 8'b00000000;
  wire n715_o;
  wire in_gpsmi_n3_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n3_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n3_gpsmi_gpsmi_u;
  localparam n716_o = 1'b0;
  localparam [7:0] n717_o = 8'b00000000;
  wire n720_o;
  wire in_gpsmi_n4_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n4_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n4_gpsmi_gpsmi_u;
  localparam n721_o = 1'b0;
  localparam [7:0] n722_o = 8'b00000000;
  wire n725_o;
  wire in_gpsmi_n5_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n5_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n5_gpsmi_gpsmi_u;
  localparam n726_o = 1'b0;
  localparam [7:0] n727_o = 8'b00000000;
  wire n730_o;
  wire in_gpsmi_n6_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n6_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n6_gpsmi_gpsmi_u;
  localparam n731_o = 1'b0;
  localparam [7:0] n732_o = 8'b00000000;
  wire n735_o;
  wire out_gpsmi_n1_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n1_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n1_gpsmi_gpsmi_u;
  wire n736_o;
  wire [7:0] n737_o;
  localparam n739_o = 1'b0;
  wire out_gpsmi_n2_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n2_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n2_gpsmi_gpsmi_u;
  wire n740_o;
  wire [7:0] n741_o;
  localparam n743_o = 1'b0;
  wire out_gpsmi_n3_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n3_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n3_gpsmi_gpsmi_u;
  wire n744_o;
  wire [7:0] n745_o;
  localparam n747_o = 1'b0;
  wire out_gpsmi_n4_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n4_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n4_gpsmi_gpsmi_u;
  wire n748_o;
  wire [7:0] n749_o;
  localparam n751_o = 1'b0;
  wire out_gpsmi_n5_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n5_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n5_gpsmi_gpsmi_u;
  wire n752_o;
  wire [7:0] n753_o;
  localparam n755_o = 1'b0;
  wire out_gpsmi_n6_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n6_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n6_gpsmi_gpsmi_u;
  wire n756_o;
  wire [7:0] n757_o;
  localparam n759_o = 1'b0;
  wire [47:0] n760_o;
  wire [5:0] n761_o;
  wire [5:0] n762_o;
  assign gpsmi_mm_o = n760_o;
  assign gpsmi_mm_n = n761_o;
  assign gpsmi_o = n762_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n1_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n706_o),
    .gpsmi_mm_i(n707_o),
    .gpsmi_i(n710_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n1_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n1_gpsmi_gpsmi_u));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3704:38  */
  assign n710_o = gpsmi_i[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n2_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n711_o),
    .gpsmi_mm_i(n712_o),
    .gpsmi_i(n715_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n2_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n2_gpsmi_gpsmi_u));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3704:38  */
  assign n715_o = gpsmi_i[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n3_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n716_o),
    .gpsmi_mm_i(n717_o),
    .gpsmi_i(n720_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n3_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n3_gpsmi_gpsmi_u));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3704:38  */
  assign n720_o = gpsmi_i[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n4_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n721_o),
    .gpsmi_mm_i(n722_o),
    .gpsmi_i(n725_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n4_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n4_gpsmi_gpsmi_u));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3704:38  */
  assign n725_o = gpsmi_i[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n5_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n726_o),
    .gpsmi_mm_i(n727_o),
    .gpsmi_i(n730_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n5_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n5_gpsmi_gpsmi_u));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3704:38  */
  assign n730_o = gpsmi_i[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n6_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n731_o),
    .gpsmi_mm_i(n732_o),
    .gpsmi_i(n735_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n6_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n6_gpsmi_gpsmi_u));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3704:38  */
  assign n735_o = gpsmi_i[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n1_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n736_o),
    .gpsmi_mm_i(n737_o),
    .gpsmi_i(n739_o),
    .gpsmi_o(out_gpsmi_n1_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3716:41  */
  assign n736_o = gpsmi_mm_u[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3717:41  */
  assign n737_o = gpsmi_mm_i[47:40];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n2_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n740_o),
    .gpsmi_mm_i(n741_o),
    .gpsmi_i(n743_o),
    .gpsmi_o(out_gpsmi_n2_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3716:41  */
  assign n740_o = gpsmi_mm_u[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3717:41  */
  assign n741_o = gpsmi_mm_i[39:32];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n3_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n744_o),
    .gpsmi_mm_i(n745_o),
    .gpsmi_i(n747_o),
    .gpsmi_o(out_gpsmi_n3_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3716:41  */
  assign n744_o = gpsmi_mm_u[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3717:41  */
  assign n745_o = gpsmi_mm_i[31:24];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n4_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n748_o),
    .gpsmi_mm_i(n749_o),
    .gpsmi_i(n751_o),
    .gpsmi_o(out_gpsmi_n4_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3716:41  */
  assign n748_o = gpsmi_mm_u[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3717:41  */
  assign n749_o = gpsmi_mm_i[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n5_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n752_o),
    .gpsmi_mm_i(n753_o),
    .gpsmi_i(n755_o),
    .gpsmi_o(out_gpsmi_n5_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3716:41  */
  assign n752_o = gpsmi_mm_u[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3717:41  */
  assign n753_o = gpsmi_mm_i[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n6_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n756_o),
    .gpsmi_mm_i(n757_o),
    .gpsmi_i(n759_o),
    .gpsmi_o(out_gpsmi_n6_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3716:41  */
  assign n756_o = gpsmi_mm_u[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:3717:41  */
  assign n757_o = gpsmi_mm_i[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4979:13  */
  assign n760_o = {in_gpsmi_n1_gpsmi_gpsmi_mm_o, in_gpsmi_n2_gpsmi_gpsmi_mm_o, in_gpsmi_n3_gpsmi_gpsmi_mm_o, in_gpsmi_n4_gpsmi_gpsmi_mm_o, in_gpsmi_n5_gpsmi_gpsmi_mm_o, in_gpsmi_n6_gpsmi_gpsmi_mm_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4978:13  */
  assign n761_o = {in_gpsmi_n6_gpsmi_gpsmi_u, in_gpsmi_n5_gpsmi_gpsmi_u, in_gpsmi_n4_gpsmi_gpsmi_u, in_gpsmi_n3_gpsmi_gpsmi_u, in_gpsmi_n2_gpsmi_gpsmi_u, in_gpsmi_n1_gpsmi_gpsmi_u};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4975:13  */
  assign n762_o = {out_gpsmi_n6_gpsmi_gpsmi_o, out_gpsmi_n5_gpsmi_gpsmi_o, out_gpsmi_n4_gpsmi_gpsmi_o, out_gpsmi_n3_gpsmi_gpsmi_o, out_gpsmi_n2_gpsmi_gpsmi_o, out_gpsmi_n1_gpsmi_gpsmi_o};
endmodule

module mmuartif
  (input  clk,
   input  rst,
   input  rx_av,
   input  [7:0] rx_o,
   input  tx_rdy,
   input  tx_fin,
   input  mmmu,
   input  [7:0] mmmo,
   input  msui,
   input  [23:0] mmmc,
   input  mmuc,
   output rx_ack,
   output [23:0] ux_ticks,
   output tx_en,
   output [7:0] tx_i,
   output [1:0] mmstp,
   output mustp,
   output mmsu,
   output [7:0] mmmi);
  wire txu;
  wire rxu;
  wire txrdyedge_o;
  wire rxavedge_o;
  wire [7:0] n688_o;
  wire [7:0] n689_o;
  wire [15:0] n690_o;
  wire [7:0] n691_o;
  wire [23:0] n692_o;
  wire [1:0] n698_o;
  wire n699_o;
  wire n700_o;
  wire [23:0] n701_o;
  reg [23:0] n702_q;
  assign rx_ack = msui;
  assign ux_ticks = n702_q;
  assign tx_en = mmmu;
  assign tx_i = mmmo;
  assign mmstp = n698_o;
  assign mustp = n700_o;
  assign mmsu = rxu;
  assign mmmi = rx_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4409:12  */
  assign txu = rxavedge_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4409:17  */
  assign rxu = txrdyedge_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4411:5  */
  edger_618693d4c2afb4e3ef2e619ba31282512d1bc813 txrdyedge (
    .clk(clk),
    .rst(rst),
    .i(rx_av),
    .o(txrdyedge_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4422:5  */
  edger_5040372d2656ec5c7d07bb1171905cc70d066a1a rxavedge (
    .clk(clk),
    .rst(rst),
    .i(tx_rdy),
    .o(rxavedge_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4439:33  */
  assign n688_o = mmmc[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4439:43  */
  assign n689_o = mmmc[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4439:37  */
  assign n690_o = {n688_o, n689_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4439:53  */
  assign n691_o = mmmc[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4439:47  */
  assign n692_o = {n690_o, n691_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4447:21  */
  assign n698_o = {tx_rdy, rx_av};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4448:18  */
  assign n699_o = txu | tx_fin;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4448:28  */
  assign n700_o = n699_o | rxu;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4437:9  */
  assign n701_o = mmuc ? n692_o : n702_q;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4437:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n702_q <= 24'b000000000000000011101010;
    else
      n702_q <= n701_o;
endmodule

module toplevel
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] dmi,
   input  [2:0] exc,
   input  [7:0] exa,
   input  [7:0] exi,
   input  [255:0] mmoi,
   input  [31:0] muoi,
   input  [7:0] ms0o0,
   input  [7:0] ms0o1,
   input  [7:0] ms1o0,
   input  [7:0] ms1o1,
   input  [7:0] ss0o0,
   input  [7:0] ss0o1,
   input  [7:0] ss1o0,
   input  [7:0] ss1o1,
   output [1:0] o,
   output [7:0] doe,
   output [7:0] dmo,
   output [7:0] exo,
   output [255:0] mmoo,
   output [31:0] muoo,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1);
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
  wire enedge_o;
  wire enff_o;
  wire n491_o;
  wire n492_o;
  wire [1:0] o_dff_o;
  wire enfedge_o;
  wire [1:0] phaseif_p_o;
  wire [1:0] phaseif_p_advp;
  wire phaseif_p_adv;
  wire [4:0] n495_o;
  wire [1:0] n498_o;
  wire n500_o;
  wire n501_o;
  wire [1:0] n504_o;
  wire n506_o;
  wire n507_o;
  wire [1:0] n510_o;
  wire n512_o;
  wire n513_o;
  wire n515_o;
  wire n516_o;
  wire n517_o;
  wire n518_o;
  wire n519_o;
  wire n520_o;
  wire n521_o;
  wire [7:0] regb_dout;
  wire [7:0] regb_dout_a;
  wire [7:0] regb_dout_b;
  wire [7:0] regb_mmso;
  wire regb_mmsu;
  wire [7:0] regb_exo;
  wire [1:0] regb_mmmc;
  wire [4:0] regb_mmma;
  wire [7:0] regb_mmmi;
  wire [4:0] regb_mmapa;
  wire [4:0] regb_mmbpa;
  wire regb_ms0w0;
  wire [6:0] regb_ms0a0;
  wire [7:0] regb_ms0i0;
  wire regb_ms0w1;
  wire [6:0] regb_ms0a1;
  wire [7:0] regb_ms0i1;
  wire regb_ms1w0;
  wire [6:0] regb_ms1a0;
  wire [7:0] regb_ms1i0;
  wire regb_ms1w1;
  wire [6:0] regb_ms1a1;
  wire [7:0] regb_ms1i1;
  wire regb_ss0w0;
  wire [6:0] regb_ss0a0;
  wire [7:0] regb_ss0i0;
  wire regb_ss0w1;
  wire [6:0] regb_ss0a1;
  wire [7:0] regb_ss0i1;
  wire regb_ss1w0;
  wire [6:0] regb_ss1a0;
  wire [7:0] regb_ss1i0;
  wire regb_ss1w1;
  wire [6:0] regb_ss1a1;
  wire [7:0] regb_ss1i1;
  wire [1:0] n522_o;
  wire [1:0] n523_o;
  wire n524_o;
  wire n525_o;
  wire [2:0] n529_o;
  wire [7:0] n530_o;
  wire [7:0] n531_o;
  wire [7:0] mmiob_mmmo;
  wire [255:0] mmiob_mm_o;
  wire [31:0] mmiob_mmuo;
  wire [7:0] mmiob_mmapo;
  wire [7:0] mmiob_mmbpo;
  wire [7:0] n569_o;
  wire n570_o;
  wire [7:0] n571_o;
  wire n572_o;
  wire [7:0] n573_o;
  wire n574_o;
  wire [7:0] n575_o;
  wire n576_o;
  wire [7:0] n577_o;
  wire n578_o;
  wire [7:0] n579_o;
  wire n580_o;
  wire [7:0] n581_o;
  wire n582_o;
  wire [7:0] n583_o;
  wire n584_o;
  wire [7:0] n585_o;
  wire n586_o;
  wire [7:0] n587_o;
  wire n588_o;
  wire [7:0] n589_o;
  wire n590_o;
  wire [7:0] n591_o;
  wire n592_o;
  wire [7:0] n593_o;
  wire n594_o;
  wire [7:0] n595_o;
  wire n596_o;
  wire [7:0] n597_o;
  wire n598_o;
  wire [7:0] n599_o;
  wire n600_o;
  wire [7:0] n601_o;
  wire n602_o;
  wire [7:0] n603_o;
  wire n604_o;
  wire [7:0] n605_o;
  wire n606_o;
  wire [7:0] n607_o;
  wire n608_o;
  wire n609_o;
  wire [7:0] n610_o;
  wire n611_o;
  wire [5:0] n612_o;
  wire n613_o;
  wire n614_o;
  wire bitwise_mmm_mmsu;
  wire [7:0] bitwise_mmm_mmmq;
  wire n615_o;
  wire [7:0] n617_o;
  wire [7:0] n618_o;
  wire [7:0] n619_o;
  wire [1:0] arif_flag;
  wire [7:0] arif_addr_a;
  wire [7:0] arif_addr_b;
  wire [1:0] arif_ins_o_depth0;
  wire [1:0] arif_ins_o_depth1;
  wire [3:0] arif_ins_o_cmd;
  wire [7:0] arif_ins_o_param0;
  wire [7:0] arif_ins_o_param1;
  wire [1:0] n624_o;
  wire [1:0] n625_o;
  wire [3:0] n626_o;
  wire [7:0] n627_o;
  wire [7:0] n628_o;
  wire [23:0] n629_o;
  wire [7:0] smif_doe;
  wire [7:0] smif_dmo;
  wire [1:0] smif_ins_depth0;
  wire [1:0] smif_ins_depth1;
  wire [3:0] smif_ins_cmd;
  wire [7:0] smif_ins_param0;
  wire [7:0] smif_ins_param1;
  wire [23:0] n633_o;
  wire [15:0] pcif_pc;
  wire [1:0] exu_pc_cmd;
  wire [15:0] exu_pc_ovr;
  wire [1:0] exu_reg_cmd;
  wire [7:0] exu_reg_addr;
  wire [7:0] exu_reg_din;
  wire [1:0] n641_o;
  wire [1:0] n642_o;
  wire [3:0] n643_o;
  wire [7:0] n644_o;
  wire [7:0] n645_o;
  wire n647_o;
  wire n648_o;
  wire n649_o;
  wire n650_o;
  wire [255:0] n657_o;
  wire [31:0] n664_o;
  wire [255:0] n670_o;
  wire [31:0] n675_o;
  assign o = o_dff_o;
  assign doe = smif_doe;
  assign dmo = smif_dmo;
  assign exo = regb_exo;
  assign mmoo = n670_o;
  assign muoo = n675_o;
  assign ms0w0 = regb_ms0w0;
  assign ms0a0 = regb_ms0a0;
  assign ms0i0 = regb_ms0i0;
  assign ms0w1 = regb_ms0w1;
  assign ms0a1 = regb_ms0a1;
  assign ms0i1 = regb_ms0i1;
  assign ms1w0 = regb_ms1w0;
  assign ms1a0 = regb_ms1a0;
  assign ms1i0 = regb_ms1i0;
  assign ms1w1 = regb_ms1w1;
  assign ms1a1 = regb_ms1a1;
  assign ms1i1 = regb_ms1i1;
  assign ss0w0 = regb_ss0w0;
  assign ss0a0 = regb_ss0a0;
  assign ss0i0 = regb_ss0i0;
  assign ss0w1 = regb_ss0w1;
  assign ss0a1 = regb_ss0a1;
  assign ss0i1 = regb_ss0i1;
  assign ss1w0 = regb_ss1w0;
  assign ss1a0 = regb_ss1a0;
  assign ss1i0 = regb_ss1i0;
  assign ss1w1 = regb_ss1w1;
  assign ss1a1 = regb_ss1a1;
  assign ss1i1 = regb_ss1i1;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5042:16  */
  assign p = n495_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5044:16  */
  assign advf = n517_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5044:22  */
  assign adva = n519_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5044:28  */
  assign adve = n521_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5045:16  */
  assign pf = n501_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5045:20  */
  assign pa = n507_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5045:24  */
  assign pe = n513_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5047:16  */
  assign enre = enedge_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5047:22  */
  assign enrst = n492_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5047:29  */
  assign ena = enff_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5047:34  */
  assign enu = enfedge_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5049:16  */
  assign rm_cmd = exu_reg_cmd; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5050:16  */
  assign rm_addr = exu_reg_addr; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5051:16  */
  assign rm_i = exu_reg_din; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5052:16  */
  assign rm_o = regb_dout; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5054:16  */
  assign rp_addr_a = arif_addr_a; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5055:16  */
  assign rp_addr_b = arif_addr_b; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5056:16  */
  assign rp_dout_a = regb_dout_a; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5057:16  */
  assign rp_dout_b = regb_dout_b; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5060:16  */
  assign pc_cmd = exu_pc_cmd; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5061:16  */
  assign pc_ovr = exu_pc_ovr; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5062:16  */
  assign pc_out = pcif_pc; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5065:16  */
  assign flag = arif_flag; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5066:16  */
  assign arif_en = n647_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5067:16  */
  assign arif_rst = n648_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5068:16  */
  assign arif_ins_o = n629_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5071:16  */
  assign exu_en = pe; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5074:16  */
  assign ins_o = n633_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5075:16  */
  assign sif_pre = n650_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5078:16  */
  assign mmmc = regb_mmmc; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5079:16  */
  assign mmma = regb_mmma; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5080:16  */
  assign mmmi = regb_mmmi; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5081:16  */
  assign mmmo = mmiob_mmmo; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5083:16  */
  assign mmii = n657_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5084:16  */
  assign mmio = mmiob_mm_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5085:16  */
  assign mmui = n664_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5086:16  */
  assign mmuo = mmiob_mmuo; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5089:16  */
  assign mmapa = regb_mmapa; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5090:16  */
  assign mmapo = mmiob_mmapo; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5092:16  */
  assign mmbpa = regb_mmbpa; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5093:16  */
  assign mmbpo = mmiob_mmbpo; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5097:9  */
  edgendr_5040372d2656ec5c7d07bb1171905cc70d066a1a enedge (
    .clk(clk),
    .rst(rst),
    .i(en),
    .o(enedge_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5108:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e enff (
    .clk(clk),
    .s(enre),
    .r(enrst),
    .o(enff_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5114:22  */
  assign n491_o = |(flag);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5114:31  */
  assign n492_o = n491_o | rst;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5116:9  */
  den_ffn_2 o_dff (
    .clk(clk),
    .rst(rst),
    .en(ena),
    .i(flag),
    .o(o_dff_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5127:9  */
  edgendr_618693d4c2afb4e3ef2e619ba31282512d1bc813 enfedge (
    .clk(clk),
    .rst(rst),
    .i(ena),
    .o(enfedge_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5139:9  */
  fsmphaseif_3_6_5_4 phaseif (
    .clk(clk),
    .rst(rst),
    .en(ena),
    .p_o(phaseif_p_o),
    .p_advp(phaseif_p_advp),
    .p_adv(phaseif_p_adv));
  assign n495_o = {phaseif_p_adv, phaseif_p_advp, phaseif_p_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5152:26  */
  assign n498_o = p[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5152:28  */
  assign n500_o = n498_o == 2'b01;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5152:19  */
  assign n501_o = n500_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5153:26  */
  assign n504_o = p[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5153:28  */
  assign n506_o = n504_o == 2'b10;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5153:19  */
  assign n507_o = n506_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5154:26  */
  assign n510_o = p[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5154:28  */
  assign n512_o = n510_o == 2'b11;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5154:19  */
  assign n513_o = n512_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5156:20  */
  assign n515_o = p[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5156:24  */
  assign n516_o = n515_o & pe;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5156:32  */
  assign n517_o = n516_o | enre;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5157:19  */
  assign n518_o = p[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5157:23  */
  assign n519_o = n518_o & pf;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5158:19  */
  assign n520_o = p[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5158:23  */
  assign n521_o = n520_o & pa;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5162:9  */
  registerbank regb (
    .clk(clk),
    .rst(rst),
    .phase_o(n522_o),
    .phase_advp(n523_o),
    .phase_adv(n524_o),
    .rotate(n525_o),
    .rw(rm_cmd),
    .addr(rm_addr),
    .din(rm_i),
    .addr_a(rp_addr_a),
    .addr_b(rp_addr_b),
    .mmsc(n529_o),
    .mmsa(n530_o),
    .mmsi(n531_o),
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
    .dout(regb_dout),
    .dout_a(regb_dout_a),
    .dout_b(regb_dout_b),
    .mmso(regb_mmso),
    .mmsu(regb_mmsu),
    .exo(regb_exo),
    .mmmc(regb_mmmc),
    .mmma(regb_mmma),
    .mmmi(regb_mmmi),
    .mmapa(regb_mmapa),
    .mmbpa(regb_mmbpa),
    .ms0w0(regb_ms0w0),
    .ms0a0(regb_ms0a0),
    .ms0i0(regb_ms0i0),
    .ms0w1(regb_ms0w1),
    .ms0a1(regb_ms0a1),
    .ms0i1(regb_ms0i1),
    .ms1w0(regb_ms1w0),
    .ms1a0(regb_ms1a0),
    .ms1i0(regb_ms1i0),
    .ms1w1(regb_ms1w1),
    .ms1a1(regb_ms1a1),
    .ms1i1(regb_ms1i1),
    .ss0w0(regb_ss0w0),
    .ss0a0(regb_ss0a0),
    .ss0i0(regb_ss0i0),
    .ss0w1(regb_ss0w1),
    .ss0a1(regb_ss0a1),
    .ss0i1(regb_ss0i1),
    .ss1w0(regb_ss1w0),
    .ss1a0(regb_ss1a0),
    .ss1i0(regb_ss1i0),
    .ss1w1(regb_ss1w1),
    .ss1a1(regb_ss1a1),
    .ss1i1(regb_ss1i1));
  assign n522_o = p[1:0];
  assign n523_o = p[3:2];
  assign n524_o = p[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5167:31  */
  assign n525_o = mmuo[31];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5176:41  */
  assign n529_o = mmio[98:96];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5177:40  */
  assign n530_o = mmio[95:88];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5178:31  */
  assign n531_o = mmio[87:80];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5228:13  */
  mmiobankif_cc92828180ac9519547c9760317e014c3142fa1f mmiob (
    .clk(clk),
    .rst(rst),
    .rw(mmmc),
    .addr(mmma),
    .mmmi(mmmi),
    .mm_i(mmii),
    .mmui(mmui),
    .mmapa(mmapa),
    .mmbpa(mmbpa),
    .mmmo(mmiob_mmmo),
    .mm_o(mmiob_mm_o),
    .mmuo(mmiob_mmuo),
    .mmapo(mmiob_mmapo),
    .mmbpo(mmiob_mmbpo));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5250:49  */
  assign n569_o = mmoi[255:248];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5251:49  */
  assign n570_o = muoi[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5250:49  */
  assign n571_o = mmoi[247:240];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5251:49  */
  assign n572_o = muoi[1];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5250:49  */
  assign n573_o = mmoi[239:232];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5251:49  */
  assign n574_o = muoi[2];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5250:49  */
  assign n575_o = mmoi[231:224];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5251:49  */
  assign n576_o = muoi[3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5250:49  */
  assign n577_o = mmoi[223:216];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5251:49  */
  assign n578_o = muoi[4];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5250:49  */
  assign n579_o = mmoi[215:208];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5251:49  */
  assign n580_o = muoi[5];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5255:49  */
  assign n581_o = mmio[191:184];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5256:49  */
  assign n582_o = mmuo[8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5255:49  */
  assign n583_o = mmio[183:176];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5256:49  */
  assign n584_o = mmuo[9];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5255:49  */
  assign n585_o = mmio[175:168];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5256:49  */
  assign n586_o = mmuo[10];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5255:49  */
  assign n587_o = mmio[167:160];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5256:49  */
  assign n588_o = mmuo[11];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5255:49  */
  assign n589_o = mmio[159:152];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5256:49  */
  assign n590_o = mmuo[12];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5255:49  */
  assign n591_o = mmio[151:144];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5256:49  */
  assign n592_o = mmuo[13];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5260:39  */
  assign n593_o = mmio[127:120];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5261:39  */
  assign n594_o = mmuo[16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5262:39  */
  assign n595_o = mmio[119:112];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5263:39  */
  assign n596_o = mmuo[17];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5265:39  */
  assign n597_o = mmoi[111:104];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5266:39  */
  assign n598_o = muoi[18];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5270:46  */
  assign n599_o = mmio[143:136];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5271:46  */
  assign n600_o = mmuo[14];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5270:46  */
  assign n601_o = mmio[135:128];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5271:46  */
  assign n602_o = mmuo[15];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5270:46  */
  assign n603_o = mmio[71:64];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5271:46  */
  assign n604_o = mmuo[23];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5274:39  */
  assign n605_o = mmio[207:200];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5275:39  */
  assign n606_o = mmuo[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5277:39  */
  assign n607_o = mmoi[199:192];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5278:39  */
  assign n608_o = muoi[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5279:39  */
  assign n609_o = mmuo[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5282:39  */
  assign n610_o = mmio[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5283:39  */
  assign n611_o = mmuo[29];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5286:38  */
  assign n612_o = mmoi[15:10];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5287:39  */
  assign n613_o = muoi[30];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5287:50  */
  assign n614_o = n613_o | enu;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5290:13  */
  bitwiseoperationsengine bitwise_mmm (
    .clk(clk),
    .rst(rst),
    .mmmu(n615_o),
    .mmmx(n617_o),
    .mmma(n618_o),
    .mmmb(n619_o),
    .mmsu(bitwise_mmm_mmsu),
    .mmmq(bitwise_mmm_mmmq));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5294:33  */
  assign n615_o = mmuo[24];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5296:33  */
  assign n617_o = mmio[63:56];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5297:33  */
  assign n618_o = mmio[55:48];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5298:33  */
  assign n619_o = mmio[47:40];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5307:9  */
  addressresolutionif arif (
    .clk(clk),
    .rst(arif_rst),
    .en(arif_en),
    .din_a(rp_dout_a),
    .din_b(rp_dout_b),
    .ins_i_depth0(n624_o),
    .ins_i_depth1(n625_o),
    .ins_i_cmd(n626_o),
    .ins_i_param0(n627_o),
    .ins_i_param1(n628_o),
    .flag(arif_flag),
    .addr_a(arif_addr_a),
    .addr_b(arif_addr_b),
    .ins_o_depth0(arif_ins_o_depth0),
    .ins_o_depth1(arif_ins_o_depth1),
    .ins_o_cmd(arif_ins_o_cmd),
    .ins_o_param0(arif_ins_o_param0),
    .ins_o_param1(arif_ins_o_param1));
  assign n624_o = ins_o[1:0];
  assign n625_o = ins_o[3:2];
  assign n626_o = ins_o[7:4];
  assign n627_o = ins_o[15:8];
  assign n628_o = ins_o[23:16];
  assign n629_o = {arif_ins_o_param1, arif_ins_o_param0, arif_ins_o_cmd, arif_ins_o_depth1, arif_ins_o_depth0};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5322:9  */
  serialinstructionif smif (
    .clk(clk),
    .rst(rst),
    .dmi(dmi),
    .pre(sif_pre),
    .sta(advf),
    .cpc(pc_out),
    .doe(smif_doe),
    .dmo(smif_dmo),
    .ins_depth0(smif_ins_depth0),
    .ins_depth1(smif_ins_depth1),
    .ins_cmd(smif_ins_cmd),
    .ins_param0(smif_ins_param0),
    .ins_param1(smif_ins_param1));
  assign n633_o = {smif_ins_param1, smif_ins_param0, smif_ins_cmd, smif_ins_depth1, smif_ins_depth0};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5336:9  */
  programcounterif pcif (
    .clk(clk),
    .rst(rst),
    .cmd(pc_cmd),
    .ovr(pc_ovr),
    .pc(pcif_pc));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5345:9  */
  executionunit exu (
    .clk(clk),
    .rst(rst),
    .en(exu_en),
    .reg_dout(rm_o),
    .ins_i_depth0(n641_o),
    .ins_i_depth1(n642_o),
    .ins_i_cmd(n643_o),
    .ins_i_param0(n644_o),
    .ins_i_param1(n645_o),
    .pc_cmd(exu_pc_cmd),
    .pc_ovr(exu_pc_ovr),
    .reg_cmd(exu_reg_cmd),
    .reg_addr(exu_reg_addr),
    .reg_din(exu_reg_din));
  assign n641_o = arif_ins_o[1:0];
  assign n642_o = arif_ins_o[3:2];
  assign n643_o = arif_ins_o[7:4];
  assign n644_o = arif_ins_o[15:8];
  assign n645_o = arif_ins_o[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5363:25  */
  assign n647_o = adva | pa;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5364:25  */
  assign n648_o = rst | enre;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5368:21  */
  assign n649_o = |(pc_cmd);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5368:32  */
  assign n650_o = n649_o | adve;
  assign n657_o = {n569_o, n571_o, n573_o, n575_o, n577_o, n579_o, 8'bZ, n607_o, 80'bZ, n597_o, 24'bZ, regb_mmso, 32'bZ, bitwise_mmm_mmmq, 16'bZ, n612_o, o_dff_o, 8'bZ};
  assign n664_o = {1'bZ, n614_o, 2'bZ, bitwise_mmm_mmsu, 4'bZ, regb_mmsu, 3'bZ, n598_o, 10'bZ, n608_o, 1'bZ, n580_o, n578_o, n576_o, n574_o, n572_o, n570_o};
  assign n670_o = {48'bZ, n605_o, 8'bZ, n581_o, n583_o, n585_o, n587_o, n589_o, n591_o, n599_o, n601_o, n593_o, n595_o, 40'bZ, n603_o, 40'bZ, n610_o, 16'bZ};
  assign n675_o = {2'bZ, n611_o, 5'bZ, n604_o, 5'bZ, n596_o, n594_o, n602_o, n600_o, n592_o, n590_o, n588_o, n586_o, n584_o, n582_o, n609_o, n606_o, 6'bZ};
endmodule

module uartifmuxif
  (input  sel,
   input  rx_av,
   input  [7:0] rx_o,
   input  tx_fin,
   input  tx_rdy,
   input  rx_0_ack,
   input  tx_0_en,
   input  [7:0] tx_0_i,
   input  rx_1_ack,
   input  tx_1_en,
   input  [7:0] tx_1_i,
   output rx_ack,
   output tx_en,
   output [7:0] tx_i,
   output rx_0_av,
   output [7:0] rx_0_o,
   output tx_0_fin,
   output tx_0_rdy,
   output rx_1_av,
   output [7:0] rx_1_o,
   output tx_1_fin,
   output tx_1_rdy);
  wire n439_o;
  wire n440_o;
  wire [7:0] n441_o;
  wire n443_o;
  wire [7:0] n445_o;
  wire n447_o;
  wire n449_o;
  wire n451_o;
  wire [7:0] n453_o;
  wire n455_o;
  wire n457_o;
  assign rx_ack = n439_o;
  assign tx_en = n440_o;
  assign tx_i = n441_o;
  assign rx_0_av = n443_o;
  assign rx_0_o = n445_o;
  assign tx_0_fin = n447_o;
  assign tx_0_rdy = n449_o;
  assign rx_1_av = n451_o;
  assign rx_1_o = n453_o;
  assign tx_1_fin = n455_o;
  assign tx_1_rdy = n457_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n439_o = sel ? rx_1_ack : rx_0_ack;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n440_o = sel ? tx_1_en : tx_0_en;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n441_o = sel ? tx_1_i : tx_0_i;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n443_o = sel ? 1'b0 : rx_av;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n445_o = sel ? 8'b00000000 : rx_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n447_o = sel ? 1'b0 : tx_fin;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n449_o = sel ? 1'b0 : tx_rdy;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n451_o = sel ? rx_av : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n453_o = sel ? rx_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n455_o = sel ? tx_fin : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4510:9  */
  assign n457_o = sel ? tx_rdy : 1'b0;
endmodule

module uartif
  (input  clk,
   input  rst,
   input  [23:0] ticks,
   input  rx,
   input  rx_ack,
   input  tx_en,
   input  [7:0] tx_i,
   output tx,
   output rx_av,
   output [7:0] rx_o,
   output tx_fin,
   output tx_rdy);
  wire txif_tx;
  wire txif_rdy;
  wire txif_fin;
  wire rxif_av;
  wire [7:0] rxif_o;
  assign tx = txif_tx;
  assign rx_av = rxif_av;
  assign rx_o = rxif_o;
  assign tx_fin = txif_fin;
  assign tx_rdy = txif_rdy;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1459:5  */
  uarttxif txif (
    .clk(clk),
    .rst(rst),
    .ticks(ticks),
    .en(tx_en),
    .i(tx_i),
    .tx(txif_tx),
    .rdy(txif_rdy),
    .fin(txif_fin));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1470:5  */
  uartrxif rxif (
    .clk(clk),
    .rst(rst),
    .ticks(ticks),
    .rx(rx),
    .ack(rx_ack),
    .av(rxif_av),
    .o(rxif_o));
endmodule

module registeruartif
  (input  clk,
   input  rst,
   input  rx_av,
   input  [7:0] rx_o,
   input  tx_rdy,
   input  [7:0] exo,
   output rx_ack,
   output tx_en,
   output [7:0] tx_i,
   output [2:0] exc,
   output [7:0] exa,
   output [7:0] exi);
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
  wire n253_o;
  wire [3:0] n255_o;
  wire n258_o;
  wire [3:0] n260_o;
  wire n263_o;
  wire [3:0] n265_o;
  wire n268_o;
  wire [3:0] n270_o;
  wire n273_o;
  wire [3:0] n275_o;
  wire n278_o;
  wire n280_o;
  wire [3:0] n282_o;
  wire n285_o;
  wire n287_o;
  wire [3:0] n289_o;
  wire n292_o;
  wire n294_o;
  wire [10:0] n295_o;
  reg [3:0] n300_o;
  wire n304_o;
  wire n306_o;
  wire [4:0] n307_o;
  wire n309_o;
  wire [1:0] n310_o;
  wire n311_o;
  wire n312_o;
  wire n315_o;
  wire n316_o;
  wire n317_o;
  wire n319_o;
  wire n321_o;
  wire n323_o;
  wire n325_o;
  wire n327_o;
  wire n328_o;
  wire n329_o;
  wire [2:0] n330_o;
  wire [2:0] n332_o;
  wire [7:0] n333_o;
  wire [7:0] n335_o;
  wire [2:0] n336_o;
  wire [7:0] n337_o;
  wire [7:0] n338_o;
  wire [2:0] n339_o;
  wire [7:0] n340_o;
  wire [7:0] n342_o;
  wire n344_o;
  wire n345_o;
  wire n346_o;
  wire [2:0] n347_o;
  wire [2:0] n349_o;
  wire [7:0] n350_o;
  wire [7:0] n352_o;
  wire [7:0] n353_o;
  wire [2:0] n355_o;
  wire [7:0] n357_o;
  wire [7:0] n358_o;
  wire n360_o;
  wire n362_o;
  wire n364_o;
  wire [10:0] n365_o;
  reg n370_o;
  reg n374_o;
  reg [7:0] n377_o;
  reg [2:0] n380_o;
  reg [7:0] n383_o;
  reg [7:0] n386_o;
  reg n389_o;
  reg n392_o;
  reg n396_o;
  wire [7:0] n398_o;
  reg [7:0] n399_o;
  wire [7:0] n401_o;
  reg [7:0] n402_o;
  wire [7:0] n404_o;
  reg [7:0] n405_o;
  reg [7:0] n409_o;
  reg [3:0] n411_q;
  reg n412_q;
  reg n413_q;
  wire [23:0] n414_o;
  reg [23:0] n415_q;
  reg [7:0] n416_q;
  assign rx_ack = n370_o;
  assign tx_en = n374_o;
  assign tx_i = n377_o;
  assign exc = n380_o;
  assign exa = n383_o;
  assign exi = n386_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4583:16  */
  assign s = n411_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4583:19  */
  assign sn = n300_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4586:16  */
  assign cmdv = n389_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4587:16  */
  assign cmd = n392_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4587:21  */
  assign cmdff = n412_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4588:16  */
  assign p = n396_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4588:19  */
  assign pff = n413_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4591:16  */
  assign rxn = n414_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4591:21  */
  assign rxff = n415_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4592:16  */
  assign txn = n409_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4592:21  */
  assign txff = n416_q; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4617:17  */
  assign n253_o = s == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4618:38  */
  assign n255_o = rx_av ? 4'b0010 : 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4618:17  */
  assign n258_o = s == 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4619:38  */
  assign n260_o = cmdv ? 4'b0011 : 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4619:17  */
  assign n263_o = s == 4'b0010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4620:38  */
  assign n265_o = rx_av ? 4'b0100 : 4'b0011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4620:17  */
  assign n268_o = s == 4'b0011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4621:38  */
  assign n270_o = cmdff ? 4'b0101 : 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4621:17  */
  assign n273_o = s == 4'b0100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4622:38  */
  assign n275_o = rx_av ? 4'b0110 : 4'b0101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4622:17  */
  assign n278_o = s == 4'b0101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4623:17  */
  assign n280_o = s == 4'b0110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4624:38  */
  assign n282_o = pff ? 4'b1000 : 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4624:17  */
  assign n285_o = s == 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4625:17  */
  assign n287_o = s == 4'b1000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4626:38  */
  assign n289_o = tx_rdy ? 4'b1010 : 4'b1001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4626:17  */
  assign n292_o = s == 4'b1001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4627:17  */
  assign n294_o = s == 4'b1010;
  assign n295_o = {n294_o, n292_o, n287_o, n285_o, n280_o, n278_o, n273_o, n268_o, n263_o, n258_o, n253_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4616:13  */
  always @*
    case (n295_o)
      11'b10000000000: n300_o = 4'b0000;
      11'b01000000000: n300_o = n289_o;
      11'b00100000000: n300_o = 4'b1001;
      11'b00010000000: n300_o = n282_o;
      11'b00001000000: n300_o = 4'b0111;
      11'b00000100000: n300_o = n275_o;
      11'b00000010000: n300_o = n270_o;
      11'b00000001000: n300_o = n265_o;
      11'b00000000100: n300_o = n260_o;
      11'b00000000010: n300_o = n255_o;
      11'b00000000001: n300_o = 4'b0001;
      default: n300_o = s;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4651:17  */
  assign n304_o = s == 4'b0000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4656:17  */
  assign n306_o = s == 4'b0001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4661:42  */
  assign n307_o = rx_o[7:3];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4661:59  */
  assign n309_o = n307_o == 5'b01011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4661:82  */
  assign n310_o = rx_o[1:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4661:74  */
  assign n311_o = ^(n310_o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4661:69  */
  assign n312_o = n311_o & n309_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4661:21  */
  assign n315_o = n312_o ? 1'b1 : 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4662:32  */
  assign n316_o = rx_o[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4662:21  */
  assign n317_o = cmdv ? n316_o : cmdff;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4657:17  */
  assign n319_o = s == 4'b0010;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4663:17  */
  assign n321_o = s == 4'b0011;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4664:17  */
  assign n323_o = s == 4'b0100;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4668:17  */
  assign n325_o = s == 4'b0101;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4669:17  */
  assign n327_o = s == 4'b0110;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4675:31  */
  assign n328_o = rxff[16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4675:35  */
  assign n329_o = ~n328_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4676:39  */
  assign n330_o = rxff[18:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4676:25  */
  assign n332_o = pff ? n330_o : 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4677:45  */
  assign n333_o = rxff[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4677:25  */
  assign n335_o = pff ? n333_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4679:39  */
  assign n336_o = rxff[18:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4680:45  */
  assign n337_o = rxff[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4681:36  */
  assign n338_o = rxff[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4675:21  */
  assign n339_o = n329_o ? n332_o : n336_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4675:21  */
  assign n340_o = n329_o ? n335_o : n337_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4675:21  */
  assign n342_o = n329_o ? 8'b00000000 : n338_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4673:17  */
  assign n344_o = s == 4'b0111;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4685:31  */
  assign n345_o = rxff[16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4685:35  */
  assign n346_o = ~n345_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4686:39  */
  assign n347_o = rxff[18:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4686:25  */
  assign n349_o = pff ? n347_o : 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4687:45  */
  assign n350_o = rxff[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4687:25  */
  assign n352_o = pff ? n350_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4690:36  */
  assign n353_o = rxff[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4685:21  */
  assign n355_o = n346_o ? n349_o : 3'b000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4685:21  */
  assign n357_o = n346_o ? n352_o : 8'b00000000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4685:21  */
  assign n358_o = n346_o ? exo : n353_o;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4683:17  */
  assign n360_o = s == 4'b1000;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4692:17  */
  assign n362_o = s == 4'b1001;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4693:17  */
  assign n364_o = s == 4'b1010;
  assign n365_o = {n364_o, n362_o, n360_o, n344_o, n327_o, n325_o, n323_o, n321_o, n319_o, n306_o, n304_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n370_o = 1'b0;
      11'b01000000000: n370_o = 1'b0;
      11'b00100000000: n370_o = 1'b0;
      11'b00010000000: n370_o = 1'b0;
      11'b00001000000: n370_o = 1'b1;
      11'b00000100000: n370_o = 1'b0;
      11'b00000010000: n370_o = 1'b1;
      11'b00000001000: n370_o = 1'b0;
      11'b00000000100: n370_o = 1'b1;
      11'b00000000010: n370_o = 1'b0;
      11'b00000000001: n370_o = 1'b0;
      default: n370_o = 1'b0;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n374_o = 1'b1;
      11'b01000000000: n374_o = 1'b0;
      11'b00100000000: n374_o = 1'b0;
      11'b00010000000: n374_o = 1'b0;
      11'b00001000000: n374_o = 1'b0;
      11'b00000100000: n374_o = 1'b0;
      11'b00000010000: n374_o = 1'b0;
      11'b00000001000: n374_o = 1'b0;
      11'b00000000100: n374_o = 1'b0;
      11'b00000000010: n374_o = 1'b0;
      11'b00000000001: n374_o = 1'b0;
      default: n374_o = 1'b0;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n377_o = txff;
      11'b01000000000: n377_o = 8'b00000000;
      11'b00100000000: n377_o = 8'b00000000;
      11'b00010000000: n377_o = 8'b00000000;
      11'b00001000000: n377_o = 8'b00000000;
      11'b00000100000: n377_o = 8'b00000000;
      11'b00000010000: n377_o = 8'b00000000;
      11'b00000001000: n377_o = 8'b00000000;
      11'b00000000100: n377_o = 8'b00000000;
      11'b00000000010: n377_o = 8'b00000000;
      11'b00000000001: n377_o = 8'b00000000;
      default: n377_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n380_o = 3'b000;
      11'b01000000000: n380_o = 3'b000;
      11'b00100000000: n380_o = n355_o;
      11'b00010000000: n380_o = n339_o;
      11'b00001000000: n380_o = 3'b000;
      11'b00000100000: n380_o = 3'b000;
      11'b00000010000: n380_o = 3'b000;
      11'b00000001000: n380_o = 3'b000;
      11'b00000000100: n380_o = 3'b000;
      11'b00000000010: n380_o = 3'b000;
      11'b00000000001: n380_o = 3'b000;
      default: n380_o = 3'b000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n383_o = 8'b00000000;
      11'b01000000000: n383_o = 8'b00000000;
      11'b00100000000: n383_o = n357_o;
      11'b00010000000: n383_o = n340_o;
      11'b00001000000: n383_o = 8'b00000000;
      11'b00000100000: n383_o = 8'b00000000;
      11'b00000010000: n383_o = 8'b00000000;
      11'b00000001000: n383_o = 8'b00000000;
      11'b00000000100: n383_o = 8'b00000000;
      11'b00000000010: n383_o = 8'b00000000;
      11'b00000000001: n383_o = 8'b00000000;
      default: n383_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n386_o = 8'b00000000;
      11'b01000000000: n386_o = 8'b00000000;
      11'b00100000000: n386_o = 8'b00000000;
      11'b00010000000: n386_o = n342_o;
      11'b00001000000: n386_o = 8'b00000000;
      11'b00000100000: n386_o = 8'b00000000;
      11'b00000010000: n386_o = 8'b00000000;
      11'b00000001000: n386_o = 8'b00000000;
      11'b00000000100: n386_o = 8'b00000000;
      11'b00000000010: n386_o = 8'b00000000;
      11'b00000000001: n386_o = 8'b00000000;
      default: n386_o = 8'b00000000;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n389_o = 1'b0;
      11'b01000000000: n389_o = 1'b0;
      11'b00100000000: n389_o = 1'b0;
      11'b00010000000: n389_o = 1'b0;
      11'b00001000000: n389_o = 1'b0;
      11'b00000100000: n389_o = 1'b0;
      11'b00000010000: n389_o = 1'b0;
      11'b00000001000: n389_o = 1'b0;
      11'b00000000100: n389_o = n315_o;
      11'b00000000010: n389_o = 1'b0;
      11'b00000000001: n389_o = 1'b0;
      default: n389_o = 1'b0;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n392_o = cmdff;
      11'b01000000000: n392_o = cmdff;
      11'b00100000000: n392_o = cmdff;
      11'b00010000000: n392_o = cmdff;
      11'b00001000000: n392_o = cmdff;
      11'b00000100000: n392_o = cmdff;
      11'b00000010000: n392_o = cmdff;
      11'b00000001000: n392_o = cmdff;
      11'b00000000100: n392_o = n317_o;
      11'b00000000010: n392_o = cmdff;
      11'b00000000001: n392_o = 1'b0;
      default: n392_o = cmdff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n396_o = pff;
      11'b01000000000: n396_o = pff;
      11'b00100000000: n396_o = 1'b0;
      11'b00010000000: n396_o = 1'b1;
      11'b00001000000: n396_o = pff;
      11'b00000100000: n396_o = pff;
      11'b00000010000: n396_o = pff;
      11'b00000001000: n396_o = pff;
      11'b00000000100: n396_o = pff;
      11'b00000000010: n396_o = pff;
      11'b00000000001: n396_o = 1'b0;
      default: n396_o = pff;
    endcase
  assign n398_o = rxff[7:0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n399_o = n398_o;
      11'b01000000000: n399_o = n398_o;
      11'b00100000000: n399_o = n398_o;
      11'b00010000000: n399_o = n398_o;
      11'b00001000000: n399_o = rx_o;
      11'b00000100000: n399_o = n398_o;
      11'b00000010000: n399_o = n398_o;
      11'b00000001000: n399_o = n398_o;
      11'b00000000100: n399_o = n398_o;
      11'b00000000010: n399_o = n398_o;
      11'b00000000001: n399_o = 8'b00000000;
      default: n399_o = n398_o;
    endcase
  assign n401_o = rxff[15:8];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n402_o = n401_o;
      11'b01000000000: n402_o = n401_o;
      11'b00100000000: n402_o = n401_o;
      11'b00010000000: n402_o = n401_o;
      11'b00001000000: n402_o = n401_o;
      11'b00000100000: n402_o = n401_o;
      11'b00000010000: n402_o = rx_o;
      11'b00000001000: n402_o = n401_o;
      11'b00000000100: n402_o = n401_o;
      11'b00000000010: n402_o = n401_o;
      11'b00000000001: n402_o = 8'b00000000;
      default: n402_o = n401_o;
    endcase
  assign n404_o = rxff[23:16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n405_o = n404_o;
      11'b01000000000: n405_o = n404_o;
      11'b00100000000: n405_o = n404_o;
      11'b00010000000: n405_o = n404_o;
      11'b00001000000: n405_o = n404_o;
      11'b00000100000: n405_o = n404_o;
      11'b00000010000: n405_o = n404_o;
      11'b00000001000: n405_o = n404_o;
      11'b00000000100: n405_o = rx_o;
      11'b00000000010: n405_o = n404_o;
      11'b00000000001: n405_o = 8'b00000000;
      default: n405_o = n404_o;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4650:13  */
  always @*
    case (n365_o)
      11'b10000000000: n409_o = txff;
      11'b01000000000: n409_o = txff;
      11'b00100000000: n409_o = n358_o;
      11'b00010000000: n409_o = txff;
      11'b00001000000: n409_o = txff;
      11'b00000100000: n409_o = txff;
      11'b00000010000: n409_o = txff;
      11'b00000001000: n409_o = txff;
      11'b00000000100: n409_o = txff;
      11'b00000000010: n409_o = txff;
      11'b00000000001: n409_o = 8'b00000000;
      default: n409_o = txff;
    endcase
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n411_q <= 4'b0000;
    else
      n411_q <= sn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n412_q <= 1'b0;
    else
      n412_q <= cmd;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n413_q <= 1'b0;
    else
      n413_q <= p;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4597:13  */
  assign n414_o = {n405_o, n402_o, n399_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n415_q <= 24'b000000000000000000000000;
    else
      n415_q <= rxn;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n416_q <= 8'b00000000;
    else
      n416_q <= txn;
endmodule

module sync2
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg meta;
  reg sync;
  reg n225_q;
  reg n226_q;
  assign o = sync;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:582:16  */
  always @*
    meta = n225_q; // (isignal)
  initial
    meta = 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:583:16  */
  always @*
    sync = n226_q; // (isignal)
  initial
    sync = 1'b0;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:590:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n225_q <= 1'b0;
    else
      n225_q <= i;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:590:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n226_q <= 1'b0;
    else
      n226_q <= meta;
endmodule

module esram_bf8b4530d8d246dd74ac53a13471bba17941dff7
  (input  clk,
   input  wren0,
   input  [6:0] addr0,
   input  [7:0] di0,
   input  wren1,
   input  [6:0] addr1,
   input  [7:0] di1,
   output [7:0] do0,
   output [7:0] do1);
  wire [6:0] a1;
  wire [6:0] a2;
  wire [7:0] d1;
  wire [7:0] d2;
  wire we1;
  wire we2;
  wire clk1;
  wire clk2;
  wire [7:0] q1;
  wire [7:0] q2;
  wire [7:0] dp_sram_q1;
  wire [7:0] dp_sram_q2;
  assign do0 = q1;
  assign do1 = q2;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1157:12  */
  assign a1 = addr0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1158:12  */
  assign a2 = addr1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1159:12  */
  assign d1 = di0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1160:12  */
  assign d2 = di1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1161:12  */
  assign we1 = wren0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1162:12  */
  assign we2 = wren1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1163:12  */
  assign clk1 = clk; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1164:12  */
  assign clk2 = clk; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1165:12  */
  assign q1 = dp_sram_q1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1166:12  */
  assign q2 = dp_sram_q2; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:1194:9  */
  DP8TRBlock_128x8 dp_sram (
    .a1(a1),
    .a2(a2),
    .d1(d1),
    .d2(d2),
    .we1(we1),
    .we2(we2),
    .clk1(clk1),
    .clk2(clk2),
    .q1(dp_sram_q1),
    .q2(dp_sram_q2));
endmodule

module asic_harness
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] dmi,
   input  [5:0] gpsmi_i,
   input  rx,
   input  [7:0] t3_mq,
   input  t3_mu,
   input  [7:0] ms0o0,
   input  [7:0] ms0o1,
   input  [7:0] ms1o0,
   input  [7:0] ms1o1,
   input  [7:0] ss0o0,
   input  [7:0] ss0o1,
   input  [7:0] ss1o0,
   input  [7:0] ss1o1,
   output [1:0] o,
   output [7:0] doe,
   output [7:0] dmo,
   output [5:0] gpsmi_o,
   output tx,
   output [7:0] t3_ma,
   output [7:0] t3_mb,
   output t3_mp,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1);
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
  wire ensync_o;
  wire i_registeruartif_rx_ack;
  wire i_registeruartif_tx_en;
  wire [7:0] i_registeruartif_tx_i;
  wire [2:0] i_registeruartif_exc;
  wire [7:0] i_registeruartif_exa;
  wire [7:0] i_registeruartif_exi;
  wire uartif_tx;
  wire uartif_rx_av;
  wire [7:0] uartif_rx_o;
  wire uartif_tx_fin;
  wire uartif_tx_rdy;
  wire i_uartmuxif_rx_ack;
  wire i_uartmuxif_tx_en;
  wire [7:0] i_uartmuxif_tx_i;
  wire i_uartmuxif_rx_0_av;
  wire [7:0] i_uartmuxif_rx_0_o;
  wire i_uartmuxif_tx_0_fin;
  wire i_uartmuxif_tx_0_rdy;
  wire i_uartmuxif_rx_1_av;
  wire [7:0] i_uartmuxif_rx_1_o;
  wire i_uartmuxif_tx_1_fin;
  wire i_uartmuxif_tx_1_rdy;
  wire [1:0] i_toplevel_o;
  wire [7:0] i_toplevel_doe;
  wire [7:0] i_toplevel_dmo;
  wire [7:0] i_toplevel_exo;
  wire [255:0] i_toplevel_mmoo;
  wire [31:0] i_toplevel_muoo;
  wire i_toplevel_ms0w0;
  wire [6:0] i_toplevel_ms0a0;
  wire [7:0] i_toplevel_ms0i0;
  wire i_toplevel_ms0w1;
  wire [6:0] i_toplevel_ms0a1;
  wire [7:0] i_toplevel_ms0i1;
  wire i_toplevel_ms1w0;
  wire [6:0] i_toplevel_ms1a0;
  wire [7:0] i_toplevel_ms1i0;
  wire i_toplevel_ms1w1;
  wire [6:0] i_toplevel_ms1a1;
  wire [7:0] i_toplevel_ms1i1;
  wire i_toplevel_ss0w0;
  wire [6:0] i_toplevel_ss0a0;
  wire [7:0] i_toplevel_ss0i0;
  wire i_toplevel_ss0w1;
  wire [6:0] i_toplevel_ss0a1;
  wire [7:0] i_toplevel_ss0i1;
  wire i_toplevel_ss1w0;
  wire [6:0] i_toplevel_ss1a0;
  wire [7:0] i_toplevel_ss1i0;
  wire i_toplevel_ss1w1;
  wire [6:0] i_toplevel_ss1a1;
  wire [7:0] i_toplevel_ss1i1;
  wire mm_uart_rx_ack;
  wire [23:0] mm_uart_ux_ticks;
  wire mm_uart_tx_en;
  wire [7:0] mm_uart_tx_i;
  wire [1:0] mm_uart_mmstp;
  wire mm_uart_mustp;
  wire mm_uart_mmsu;
  wire [7:0] mm_uart_mmmi;
  wire n177_o;
  wire [3:0] n179_o;
  wire [7:0] n181_o;
  wire [7:0] n182_o;
  wire n183_o;
  wire [7:0] n184_o;
  wire [7:0] n185_o;
  wire [7:0] n186_o;
  wire [9:0] n187_o;
  wire n188_o;
  wire [7:0] n189_o;
  wire [7:0] n190_o;
  wire n191_o;
  wire [47:0] gpsmiif_gpsmi_mm_o;
  wire [5:0] gpsmiif_gpsmi_mm_n;
  wire [5:0] gpsmiif_gpsmi_o;
  wire [47:0] n192_o;
  wire [5:0] n193_o;
  wire [23:0] n197_o;
  wire [255:0] n202_o;
  wire [31:0] n207_o;
  assign o = i_toplevel_o;
  assign doe = i_toplevel_doe;
  assign dmo = i_toplevel_dmo;
  assign gpsmi_o = gpsmiif_gpsmi_o;
  assign tx = uartif_tx;
  assign t3_ma = n189_o;
  assign t3_mb = n190_o;
  assign t3_mp = n191_o;
  assign ms0w0 = i_toplevel_ms0w0;
  assign ms0a0 = i_toplevel_ms0a0;
  assign ms0i0 = i_toplevel_ms0i0;
  assign ms0w1 = i_toplevel_ms0w1;
  assign ms0a1 = i_toplevel_ms0a1;
  assign ms0i1 = i_toplevel_ms0i1;
  assign ms1w0 = i_toplevel_ms1w0;
  assign ms1a0 = i_toplevel_ms1a0;
  assign ms1i0 = i_toplevel_ms1i0;
  assign ms1w1 = i_toplevel_ms1w1;
  assign ms1a1 = i_toplevel_ms1a1;
  assign ms1i1 = i_toplevel_ms1i1;
  assign ss0w0 = i_toplevel_ss0w0;
  assign ss0a0 = i_toplevel_ss0a0;
  assign ss0i0 = i_toplevel_ss0i0;
  assign ss0w1 = i_toplevel_ss0w1;
  assign ss0a1 = i_toplevel_ss0a1;
  assign ss0i1 = i_toplevel_ss0i1;
  assign ss1w0 = i_toplevel_ss1w0;
  assign ss1a0 = i_toplevel_ss1a0;
  assign ss1i0 = i_toplevel_ss1i0;
  assign ss1w1 = i_toplevel_ss1w1;
  assign ss1a1 = i_toplevel_ss1a1;
  assign ss1i1 = i_toplevel_ss1i1;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5646:12  */
  assign ens = ensync_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5649:16  */
  assign exc = i_registeruartif_exc; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5650:16  */
  assign exa = i_registeruartif_exa; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5651:16  */
  assign exi = i_registeruartif_exi; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5652:16  */
  assign exo = i_toplevel_exo; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5655:16  */
  assign rx_av = uartif_rx_av; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5656:16  */
  assign rx_o = uartif_rx_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5657:16  */
  assign rx_ack = i_uartmuxif_rx_ack; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5658:16  */
  assign tx_en = i_uartmuxif_tx_en; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5659:16  */
  assign tx_i = i_uartmuxif_tx_i; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5660:16  */
  assign tx_fin = uartif_tx_fin; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5661:16  */
  assign tx_rdy = uartif_tx_rdy; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5663:16  */
  assign rx_0_av = i_uartmuxif_rx_0_av; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5664:16  */
  assign rx_0_o = i_uartmuxif_rx_0_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5665:16  */
  assign rx_0_ack = i_registeruartif_rx_ack; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5666:16  */
  assign tx_0_en = i_registeruartif_tx_en; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5667:16  */
  assign tx_0_i = i_registeruartif_tx_i; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5669:16  */
  assign tx_0_rdy = i_uartmuxif_tx_0_rdy; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5671:16  */
  assign rx_1_av = i_uartmuxif_rx_1_av; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5672:16  */
  assign rx_1_o = i_uartmuxif_rx_1_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5673:16  */
  assign rx_1_ack = mm_uart_rx_ack; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5674:16  */
  assign tx_1_en = mm_uart_tx_en; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5675:16  */
  assign tx_1_i = mm_uart_tx_i; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5676:16  */
  assign tx_1_fin = i_uartmuxif_tx_1_fin; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5677:16  */
  assign tx_1_rdy = i_uartmuxif_tx_1_rdy; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5680:16  */
  assign ticks = mm_uart_ux_ticks; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5681:16  */
  assign uart_mmstp = mm_uart_mmstp; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5682:16  */
  assign uart_mustp = mm_uart_mustp; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5683:16  */
  assign uart_mmmu = n183_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5684:16  */
  assign uart_mmmo = n182_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5685:16  */
  assign uart_mmsu = mm_uart_mmsu; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5686:16  */
  assign uart_mmmi = mm_uart_mmmi; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5687:16  */
  assign uart_mmmc = n197_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5688:16  */
  assign uart_mmuc = n188_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5691:16  */
  assign mmoi = n202_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5692:16  */
  assign mmoo = i_toplevel_mmoo; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5693:16  */
  assign muoi = n207_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5694:16  */
  assign muoo = i_toplevel_muoo; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5698:9  */
  sync2 ensync (
    .clk(clk),
    .rst(rst),
    .i(en),
    .o(ensync_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5707:9  */
  registeruartif i_registeruartif (
    .clk(clk),
    .rst(rst),
    .rx_av(rx_0_av),
    .rx_o(rx_0_o),
    .tx_rdy(tx_0_rdy),
    .exo(exo),
    .rx_ack(i_registeruartif_rx_ack),
    .tx_en(i_registeruartif_tx_en),
    .tx_i(i_registeruartif_tx_i),
    .exc(i_registeruartif_exc),
    .exa(i_registeruartif_exa),
    .exi(i_registeruartif_exi));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5724:9  */
  uartif uartif (
    .clk(clk),
    .rst(rst),
    .ticks(ticks),
    .rx(rx),
    .rx_ack(rx_ack),
    .tx_en(tx_en),
    .tx_i(tx_i),
    .tx(uartif_tx),
    .rx_av(uartif_rx_av),
    .rx_o(uartif_rx_o),
    .tx_fin(uartif_tx_fin),
    .tx_rdy(uartif_tx_rdy));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5740:9  */
  uartifmuxif i_uartmuxif (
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
    .rx_ack(i_uartmuxif_rx_ack),
    .tx_en(i_uartmuxif_tx_en),
    .tx_i(i_uartmuxif_tx_i),
    .rx_0_av(i_uartmuxif_rx_0_av),
    .rx_0_o(i_uartmuxif_rx_0_o),
    .tx_0_fin(),
    .tx_0_rdy(i_uartmuxif_tx_0_rdy),
    .rx_1_av(i_uartmuxif_rx_1_av),
    .rx_1_o(i_uartmuxif_rx_1_o),
    .tx_1_fin(i_uartmuxif_tx_1_fin),
    .tx_1_rdy(i_uartmuxif_tx_1_rdy));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5767:9  */
  toplevel i_toplevel (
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
    .o(i_toplevel_o),
    .doe(i_toplevel_doe),
    .dmo(i_toplevel_dmo),
    .exo(i_toplevel_exo),
    .mmoo(i_toplevel_mmoo),
    .muoo(i_toplevel_muoo),
    .ms0w0(i_toplevel_ms0w0),
    .ms0a0(i_toplevel_ms0a0),
    .ms0i0(i_toplevel_ms0i0),
    .ms0w1(i_toplevel_ms0w1),
    .ms0a1(i_toplevel_ms0a1),
    .ms0i1(i_toplevel_ms0i1),
    .ms1w0(i_toplevel_ms1w0),
    .ms1a0(i_toplevel_ms1a0),
    .ms1i0(i_toplevel_ms1i0),
    .ms1w1(i_toplevel_ms1w1),
    .ms1a1(i_toplevel_ms1a1),
    .ms1i1(i_toplevel_ms1i1),
    .ss0w0(i_toplevel_ss0w0),
    .ss0a0(i_toplevel_ss0a0),
    .ss0i0(i_toplevel_ss0i0),
    .ss0w1(i_toplevel_ss0w1),
    .ss0a1(i_toplevel_ss0a1),
    .ss0i1(i_toplevel_ss0i1),
    .ss1w0(i_toplevel_ss1w0),
    .ss1a0(i_toplevel_ss1a0),
    .ss1i0(i_toplevel_ss1i0),
    .ss1w1(i_toplevel_ss1w1),
    .ss1a1(i_toplevel_ss1a1),
    .ss1i1(i_toplevel_ss1i1));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5820:13  */
  mmuartif mm_uart (
    .clk(clk),
    .rst(rst),
    .rx_av(rx_1_av),
    .rx_o(rx_1_o),
    .tx_rdy(tx_1_rdy),
    .tx_fin(tx_1_fin),
    .mmmu(uart_mmmu),
    .mmmo(uart_mmmo),
    .msui(n177_o),
    .mmmc(uart_mmmc),
    .mmuc(uart_mmuc),
    .rx_ack(mm_uart_rx_ack),
    .ux_ticks(mm_uart_ux_ticks),
    .tx_en(mm_uart_tx_en),
    .tx_i(mm_uart_tx_i),
    .mmstp(mm_uart_mmstp),
    .mustp(mm_uart_mustp),
    .mmsu(mm_uart_mmsu),
    .mmmi(mm_uart_mmmi));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5840:37  */
  assign n177_o = muoo[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5843:42  */
  assign n179_o = {uart_mmstp, 2'b00};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5843:49  */
  assign n181_o = {n179_o, 4'b0000};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5849:30  */
  assign n182_o = mmoo[207:200];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5850:30  */
  assign n183_o = muoo[6];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5853:37  */
  assign n184_o = mmoo[143:136];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5853:37  */
  assign n185_o = mmoo[135:128];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5853:37  */
  assign n186_o = mmoo[71:64];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5856:33  */
  assign n187_o = muoo[23:14];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5856:26  */
  assign n188_o = |(n187_o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5859:26  */
  assign n189_o = mmoo[127:120];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5860:26  */
  assign n190_o = mmoo[119:112];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5861:26  */
  assign n191_o = muoo[16];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5868:13  */
  gpsmiif gpsmiif (
    .clk(clk),
    .rst(rst),
    .gpsmi_mm_i(n192_o),
    .gpsmi_mm_u(n193_o),
    .gpsmi_i(gpsmi_i),
    .gpsmi_mm_o(gpsmiif_gpsmi_mm_o),
    .gpsmi_mm_n(gpsmiif_gpsmi_mm_n),
    .gpsmi_o(gpsmiif_gpsmi_o));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5872:39  */
  assign n192_o = mmoo[191:144];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5873:39  */
  assign n193_o = muoo[13:8];
  assign n197_o = {n184_o, n185_o, n186_o};
  assign n202_o = {gpsmiif_gpsmi_mm_o, 8'bZ, uart_mmmi, 80'bZ, t3_mq, 88'bZ, n181_o, 8'bZ};
  assign n207_o = {1'bZ, uart_mustp, 11'bZ, t3_mu, 10'bZ, uart_mmsu, 1'bZ, gpsmiif_gpsmi_mm_n};
endmodule

module srambank
  (input  clk,
   input  saw0,
   input  [6:0] saa0,
   input  [7:0] sai0,
   input  saw1,
   input  [6:0] saa1,
   input  [7:0] sai1,
   input  sbw0,
   input  [6:0] sba0,
   input  [7:0] sbi0,
   input  sbw1,
   input  [6:0] sba1,
   input  [7:0] sbi1,
   input  scw0,
   input  [6:0] sca0,
   input  [7:0] sci0,
   input  scw1,
   input  [6:0] sca1,
   input  [7:0] sci1,
   input  sdw0,
   input  [6:0] sda0,
   input  [7:0] sdi0,
   input  sdw1,
   input  [6:0] sda1,
   input  [7:0] sdi1,
   output [7:0] sao0,
   output [7:0] sao1,
   output [7:0] sbo0,
   output [7:0] sbo1,
   output [7:0] sco0,
   output [7:0] sco1,
   output [7:0] sdo0,
   output [7:0] sdo1);
  wire [7:0] esram_a_do0;
  wire [7:0] esram_a_do1;
  wire [7:0] esram_b_do0;
  wire [7:0] esram_b_do1;
  wire [7:0] esram_c_do0;
  wire [7:0] esram_c_do1;
  wire [7:0] esram_d_do0;
  wire [7:0] esram_d_do1;
  assign sao0 = esram_a_do0;
  assign sao1 = esram_a_do1;
  assign sbo0 = esram_b_do0;
  assign sbo1 = esram_b_do1;
  assign sco0 = esram_c_do0;
  assign sco1 = esram_c_do1;
  assign sdo0 = esram_d_do0;
  assign sdo1 = esram_d_do1;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4885:5  */
  esram_bf8b4530d8d246dd74ac53a13471bba17941dff7 esram_a (
    .clk(clk),
    .wren0(saw0),
    .addr0(saa0),
    .di0(sai0),
    .wren1(saw1),
    .addr1(saa1),
    .di1(sai1),
    .do0(esram_a_do0),
    .do1(esram_a_do1));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4901:5  */
  esram_bf8b4530d8d246dd74ac53a13471bba17941dff7 esram_b (
    .clk(clk),
    .wren0(sbw0),
    .addr0(sba0),
    .di0(sbi0),
    .wren1(sbw1),
    .addr1(sba1),
    .di1(sbi1),
    .do0(esram_b_do0),
    .do1(esram_b_do1));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4917:5  */
  esram_bf8b4530d8d246dd74ac53a13471bba17941dff7 esram_c (
    .clk(clk),
    .wren0(scw0),
    .addr0(sca0),
    .di0(sci0),
    .wren1(scw1),
    .addr1(sca1),
    .di1(sci1),
    .do0(esram_c_do0),
    .do1(esram_c_do1));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:4933:5  */
  esram_bf8b4530d8d246dd74ac53a13471bba17941dff7 esram_d (
    .clk(clk),
    .wren0(sdw0),
    .addr0(sda0),
    .di0(sdi0),
    .wren1(sdw1),
    .addr1(sda1),
    .di1(sdi1),
    .do0(esram_d_do0),
    .do1(esram_d_do1));
endmodule

module rst_sync_fd0aa93434507bb33ff096a66a4891c2bc4fa12d
  (input  clk,
   input  ri,
   output ro);
  reg synch;
  reg metah;
  reg n66_q;
  reg n67_q;
  assign ro = synch;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:724:12  */
  always @*
    synch = n66_q; // (isignal)
  initial
    synch = 1'b1;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:724:19  */
  always @*
    metah = n67_q; // (isignal)
  initial
    metah = 1'b1;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:734:13  */
  always @(posedge clk or posedge ri)
    if (ri)
      n66_q <= 1'b1;
    else
      n66_q <= metah;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:734:13  */
  always @(posedge clk or posedge ri)
    if (ri)
      n67_q <= 1'b1;
    else
      n67_q <= 1'b0;
endmodule

module tt_um_opi_siliconpudx
  (input  clk,
   input  rst_n,
   input  ena,
   input  [7:0] ui_in,
   input  [7:0] uio_in,
   output [7:0] uo_out,
   output [7:0] uio_out,
   output [7:0] uio_oe);
  wire rst;
  wire rst_s;
  wire [1:0] o;
  wire en;
  wire tx;
  wire rx;
  wire [5:0] pin_o;
  wire [5:0] pin_i;
  wire [7:0] doe;
  wire [7:0] dmo;
  wire [7:0] dmi;
  wire ms0w0;
  wire [6:0] ms0a0;
  wire [7:0] ms0i0;
  wire [7:0] ms0o0;
  wire ms0w1;
  wire [6:0] ms0a1;
  wire [7:0] ms0i1;
  wire [7:0] ms0o1;
  wire ms1w0;
  wire [6:0] ms1a0;
  wire [7:0] ms1i0;
  wire [7:0] ms1o0;
  wire ms1w1;
  wire [6:0] ms1a1;
  wire [7:0] ms1i1;
  wire [7:0] ms1o1;
  wire ss0w0;
  wire [6:0] ss0a0;
  wire [7:0] ss0i0;
  wire [7:0] ss0o0;
  wire ss0w1;
  wire [6:0] ss0a1;
  wire [7:0] ss0i1;
  wire [7:0] ss0o1;
  wire ss1w0;
  wire [6:0] ss1a0;
  wire [7:0] ss1i0;
  wire [7:0] ss1o0;
  wire ss1w1;
  wire [6:0] ss1a1;
  wire [7:0] ss1i1;
  wire [7:0] ss1o1;
  wire rst_sync_ro;
  wire [7:0] sram_sao0;
  wire [7:0] sram_sao1;
  wire [7:0] sram_sbo0;
  wire [7:0] sram_sbo1;
  wire [7:0] sram_sco0;
  wire [7:0] sram_sco1;
  wire [7:0] sram_sdo0;
  wire [7:0] sram_sdo1;
  wire [1:0] asic_o;
  wire [7:0] asic_doe;
  wire [7:0] asic_dmo;
  wire [5:0] asic_gpsmi_o;
  wire asic_tx;
  wire [7:0] asic_t3_ma;
  wire [7:0] asic_t3_mb;
  wire asic_t3_mp;
  wire asic_ms0w0;
  wire [6:0] asic_ms0a0;
  wire [7:0] asic_ms0i0;
  wire asic_ms0w1;
  wire [6:0] asic_ms0a1;
  wire [7:0] asic_ms0i1;
  wire asic_ms1w0;
  wire [6:0] asic_ms1a0;
  wire [7:0] asic_ms1i0;
  wire asic_ms1w1;
  wire [6:0] asic_ms1a1;
  wire [7:0] asic_ms1i1;
  wire asic_ss0w0;
  wire [6:0] asic_ss0a0;
  wire [7:0] asic_ss0i0;
  wire asic_ss0w1;
  wire [6:0] asic_ss0a1;
  wire [7:0] asic_ss0i1;
  wire asic_ss1w0;
  wire [6:0] asic_ss1a0;
  wire [7:0] asic_ss1i0;
  wire asic_ss1w1;
  wire [6:0] asic_ss1a1;
  wire [7:0] asic_ss1i1;
  localparam [7:0] n17_o = 8'b00000000;
  localparam n18_o = 1'b0;
  wire n43_o;
  wire [6:0] n44_o;
  wire n45_o;
  wire [7:0] n46_o;
  wire n47_o;
  wire n48_o;
  wire [5:0] n49_o;
  assign uo_out = n46_o;
  assign uio_out = dmo;
  assign uio_oe = doe;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5911:12  */
  assign rst = n43_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5911:17  */
  assign rst_s = rst_sync_ro; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5912:12  */
  assign o = asic_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5913:12  */
  assign en = n48_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5915:12  */
  assign tx = asic_tx; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5916:12  */
  assign rx = n47_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5918:12  */
  assign pin_o = asic_gpsmi_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5919:12  */
  assign pin_i = n49_o; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5922:12  */
  assign doe = asic_doe; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5923:12  */
  assign dmo = asic_dmo; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5924:12  */
  assign dmi = uio_in; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5926:12  */
  assign ms0w0 = asic_ms0w0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5927:12  */
  assign ms0a0 = asic_ms0a0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5928:12  */
  assign ms0i0 = asic_ms0i0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5929:12  */
  assign ms0o0 = sram_sao0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5930:12  */
  assign ms0w1 = asic_ms0w1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5931:12  */
  assign ms0a1 = asic_ms0a1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5932:12  */
  assign ms0i1 = asic_ms0i1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5933:12  */
  assign ms0o1 = sram_sao1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5934:12  */
  assign ms1w0 = asic_ms1w0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5935:12  */
  assign ms1a0 = asic_ms1a0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5936:12  */
  assign ms1i0 = asic_ms1i0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5937:12  */
  assign ms1o0 = sram_sbo0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5938:12  */
  assign ms1w1 = asic_ms1w1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5939:12  */
  assign ms1a1 = asic_ms1a1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5940:12  */
  assign ms1i1 = asic_ms1i1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5941:12  */
  assign ms1o1 = sram_sbo1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5942:12  */
  assign ss0w0 = asic_ss0w0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5943:12  */
  assign ss0a0 = asic_ss0a0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5944:12  */
  assign ss0i0 = asic_ss0i0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5945:12  */
  assign ss0o0 = sram_sco0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5946:12  */
  assign ss0w1 = asic_ss0w1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5947:12  */
  assign ss0a1 = asic_ss0a1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5948:12  */
  assign ss0i1 = asic_ss0i1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5949:12  */
  assign ss0o1 = sram_sco1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5950:12  */
  assign ss1w0 = asic_ss1w0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5951:12  */
  assign ss1a0 = asic_ss1a0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5952:12  */
  assign ss1i0 = asic_ss1i0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5953:12  */
  assign ss1o0 = sram_sdo0; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5954:12  */
  assign ss1w1 = asic_ss1w1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5955:12  */
  assign ss1a1 = asic_ss1a1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5956:12  */
  assign ss1i1 = asic_ss1i1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5957:12  */
  assign ss1o1 = sram_sdo1; // (signal)
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5961:5  */
  rst_sync_fd0aa93434507bb33ff096a66a4891c2bc4fa12d rst_sync (
    .clk(clk),
    .ri(rst),
    .ro(rst_sync_ro));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:5972:5  */
  srambank sram (
    .clk(clk),
    .saw0(ms0w0),
    .saa0(ms0a0),
    .sai0(ms0i0),
    .saw1(ms0w1),
    .saa1(ms0a1),
    .sai1(ms0i1),
    .sbw0(ms1w0),
    .sba0(ms1a0),
    .sbi0(ms1i0),
    .sbw1(ms1w1),
    .sba1(ms1a1),
    .sbi1(ms1i1),
    .scw0(ss0w0),
    .sca0(ss0a0),
    .sci0(ss0i0),
    .scw1(ss0w1),
    .sca1(ss0a1),
    .sci1(ss0i1),
    .sdw0(ss1w0),
    .sda0(ss1a0),
    .sdi0(ss1i0),
    .sdw1(ss1w1),
    .sda1(ss1a1),
    .sdi1(ss1i1),
    .sao0(sram_sao0),
    .sao1(sram_sao1),
    .sbo0(sram_sbo0),
    .sbo1(sram_sbo1),
    .sco0(sram_sco0),
    .sco1(sram_sco1),
    .sdo0(sram_sdo0),
    .sdo1(sram_sdo1));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:6010:5  */
  asic_harness asic (
    .clk(clk),
    .rst(rst_s),
    .en(en),
    .dmi(dmi),
    .gpsmi_i(pin_i),
    .rx(rx),
    .t3_mq(n17_o),
    .t3_mu(n18_o),
    .ms0o0(ms0o0),
    .ms0o1(ms0o1),
    .ms1o0(ms1o0),
    .ms1o1(ms1o1),
    .ss0o0(ss0o0),
    .ss0o1(ss0o1),
    .ss1o0(ss1o0),
    .ss1o1(ss1o1),
    .o(asic_o),
    .doe(asic_doe),
    .dmo(asic_dmo),
    .gpsmi_o(asic_gpsmi_o),
    .tx(asic_tx),
    .t3_ma(),
    .t3_mb(),
    .t3_mp(),
    .ms0w0(asic_ms0w0),
    .ms0a0(asic_ms0a0),
    .ms0i0(asic_ms0i0),
    .ms0w1(asic_ms0w1),
    .ms0a1(asic_ms0a1),
    .ms0i1(asic_ms0i1),
    .ms1w0(asic_ms1w0),
    .ms1a0(asic_ms1a0),
    .ms1i0(asic_ms1i0),
    .ms1w1(asic_ms1w1),
    .ms1a1(asic_ms1a1),
    .ms1i1(asic_ms1i1),
    .ss0w0(asic_ss0w0),
    .ss0a0(asic_ss0a0),
    .ss0i0(asic_ss0i0),
    .ss0w1(asic_ss0w1),
    .ss0a1(asic_ss0a1),
    .ss0i1(asic_ss0i1),
    .ss1w0(asic_ss1w0),
    .ss1a0(asic_ss1a0),
    .ss1i0(asic_ss1i0),
    .ss1w1(asic_ss1w1),
    .ss1a1(asic_ss1a1),
    .ss1i1(asic_ss1i1));
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:6062:12  */
  assign n43_o = ~rst_n;
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:6064:18  */
  assign n44_o = {tx, pin_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:6064:41  */
  assign n45_o = |(o);
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:6064:38  */
  assign n46_o = {n44_o, n45_o};
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:6065:16  */
  assign n47_o = ui_in[7];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:6066:16  */
  assign n48_o = ui_in[0];
  /* /home/runner/work/opi-siliconpudx/opi-siliconpudx/src/generated.vhdl:6068:19  */
  assign n49_o = ui_in[6:1];
endmodule

