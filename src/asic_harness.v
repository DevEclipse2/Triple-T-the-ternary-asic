module n_shift1b_1
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg shift;
  reg n4720_q;
  assign o = shift; //(module output)
  /* generated.vhdl:513:16  */
  always @*
    shift = n4720_q; // (isignal)
  initial
    shift = 1'b0;
  /* generated.vhdl:519:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4720_q <= 1'b0;
    else
      n4720_q <= i;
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
  wire n4599_o;
  wire n4601_o;
  wire [3:0] n4602_o;
  wire n4605_o;
  wire n4607_o;
  wire n4609_o;
  wire n4611_o;
  wire n4613_o;
  wire n4615_o;
  wire n4617_o;
  wire n4619_o;
  wire [3:0] n4620_o;
  wire n4623_o;
  wire [8:0] n4624_o;
  reg [3:0] n4632_o;
  wire n4637_o;
  wire n4638_o;
  wire n4639_o;
  wire n4640_o;
  wire n4641_o;
  wire n4642_o;
  wire n4643_o;
  wire n4644_o;
  wire n4645_o;
  wire [3:0] n4646_o;
  wire [3:0] n4647_o;
  wire [7:0] n4648_o;
  wire n4649_o;
  wire n4650_o;
  wire n4651_o;
  wire n4652_o;
  wire n4653_o;
  wire n4654_o;
  wire n4655_o;
  wire n4656_o;
  wire [3:0] n4657_o;
  wire [3:0] n4658_o;
  wire [7:0] n4659_o;
  wire n4661_o;
  wire [7:0] n4662_o;
  wire n4664_o;
  wire [7:0] n4665_o;
  wire n4667_o;
  wire n4669_o;
  wire n4671_o;
  wire n4673_o;
  wire [15:0] n4674_o;
  wire [23:0] n4675_o;
  wire n4677_o;
  wire n4679_o;
  wire [8:0] n4680_o;
  reg [7:0] n4684_o;
  reg [7:0] n4687_o;
  reg [23:0] n4690_o;
  reg [15:0] n4692_o;
  wire [7:0] n4694_o;
  reg [7:0] n4695_o;
  wire [7:0] n4697_o;
  reg [7:0] n4698_o;
  wire [7:0] n4700_o;
  reg [7:0] n4701_o;
  reg [3:0] n4708_q;
  reg [15:0] n4709_q;
  wire [23:0] n4710_o;
  reg [23:0] n4711_q;
  assign doe = n4684_o; //(module output)
  assign dmo = n4687_o; //(module output)
  assign dso = n4690_o; //(module output)
  /* generated.vhdl:2841:16  */
  assign s = n4708_q; // (signal)
  /* generated.vhdl:2841:19  */
  assign sn = n4632_o; // (signal)
  /* generated.vhdl:2847:16  */
  assign a = n4692_o; // (signal)
  /* generated.vhdl:2847:19  */
  assign aff = n4709_q; // (signal)
  /* generated.vhdl:2848:16  */
  assign so = n4710_o; // (signal)
  /* generated.vhdl:2848:20  */
  assign soff = n4711_q; // (signal)
  /* generated.vhdl:2869:17  */
  assign n4599_o = s == 4'b0000;
  /* generated.vhdl:2870:46  */
  assign n4601_o = cmd[1]; // extract
  /* generated.vhdl:2870:38  */
  assign n4602_o = n4601_o ? 4'b0010 : 4'b0001;
  /* generated.vhdl:2870:17  */
  assign n4605_o = s == 4'b0001;
  /* generated.vhdl:2871:17  */
  assign n4607_o = s == 4'b0010;
  /* generated.vhdl:2872:17  */
  assign n4609_o = s == 4'b0011;
  /* generated.vhdl:2873:17  */
  assign n4611_o = s == 4'b0100;
  /* generated.vhdl:2874:17  */
  assign n4613_o = s == 4'b0101;
  /* generated.vhdl:2875:17  */
  assign n4615_o = s == 4'b0110;
  /* generated.vhdl:2876:17  */
  assign n4617_o = s == 4'b0111;
  /* generated.vhdl:2877:47  */
  assign n4619_o = cmd[0]; // extract
  /* generated.vhdl:2877:39  */
  assign n4620_o = n4619_o ? 4'b0000 : 4'b1000;
  /* generated.vhdl:2877:17  */
  assign n4623_o = s == 4'b1000;
  assign n4624_o = {n4623_o, n4617_o, n4615_o, n4613_o, n4611_o, n4609_o, n4607_o, n4605_o, n4599_o};
  /* generated.vhdl:2868:13  */
  always @*
    case (n4624_o)
      9'b100000000: n4632_o = n4620_o;
      9'b010000000: n4632_o = 4'b1000;
      9'b001000000: n4632_o = 4'b0111;
      9'b000100000: n4632_o = 4'b0110;
      9'b000010000: n4632_o = 4'b0101;
      9'b000001000: n4632_o = 4'b0100;
      9'b000000100: n4632_o = 4'b0011;
      9'b000000010: n4632_o = n4602_o;
      9'b000000001: n4632_o = 4'b0001;
      default: n4632_o = s;
    endcase
  /* generated.vhdl:2895:17  */
  assign n4637_o = s == 4'b0000;
  /* generated.vhdl:2898:42  */
  assign n4638_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4639_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4640_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4641_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4642_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4643_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4644_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4645_o = cmd[1]; // extract
  assign n4646_o = {n4638_o, n4639_o, n4640_o, n4641_o};
  assign n4647_o = {n4642_o, n4643_o, n4644_o, n4645_o};
  assign n4648_o = {n4646_o, n4647_o};
  /* generated.vhdl:2899:42  */
  assign n4649_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4650_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4651_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4652_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4653_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4654_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4655_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4656_o = cmd[1]; // extract
  assign n4657_o = {n4649_o, n4650_o, n4651_o, n4652_o};
  assign n4658_o = {n4653_o, n4654_o, n4655_o, n4656_o};
  assign n4659_o = {n4657_o, n4658_o};
  /* generated.vhdl:2897:17  */
  assign n4661_o = s == 4'b0001;
  /* generated.vhdl:2906:37  */
  assign n4662_o = aff[7:0]; // extract
  /* generated.vhdl:2902:17  */
  assign n4664_o = s == 4'b0010;
  /* generated.vhdl:2911:37  */
  assign n4665_o = aff[15:8]; // extract
  /* generated.vhdl:2907:17  */
  assign n4667_o = s == 4'b0011;
  /* generated.vhdl:2912:17  */
  assign n4669_o = s == 4'b0100;
  /* generated.vhdl:2913:17  */
  assign n4671_o = s == 4'b0101;
  /* generated.vhdl:2915:17  */
  assign n4673_o = s == 4'b0110;
  /* generated.vhdl:2919:38  */
  assign n4674_o = soff[15:0]; // extract
  /* generated.vhdl:2919:32  */
  assign n4675_o = {dmi, n4674_o};
  /* generated.vhdl:2917:17  */
  assign n4677_o = s == 4'b0111;
  /* generated.vhdl:2920:17  */
  assign n4679_o = s == 4'b1000;
  assign n4680_o = {n4679_o, n4677_o, n4673_o, n4671_o, n4669_o, n4667_o, n4664_o, n4661_o, n4637_o};
  /* generated.vhdl:2894:13  */
  always @*
    case (n4680_o)
      9'b100000000: n4684_o = 8'b00000000;
      9'b010000000: n4684_o = 8'b00000000;
      9'b001000000: n4684_o = 8'b00000000;
      9'b000100000: n4684_o = 8'b00000000;
      9'b000010000: n4684_o = 8'b00000000;
      9'b000001000: n4684_o = 8'b11111111;
      9'b000000100: n4684_o = 8'b11111111;
      9'b000000010: n4684_o = n4648_o;
      9'b000000001: n4684_o = 8'b00000000;
      default: n4684_o = 8'b00000000;
    endcase
  /* generated.vhdl:2894:13  */
  always @*
    case (n4680_o)
      9'b100000000: n4687_o = 8'b00000000;
      9'b010000000: n4687_o = 8'b00000000;
      9'b001000000: n4687_o = 8'b00000000;
      9'b000100000: n4687_o = 8'b00000000;
      9'b000010000: n4687_o = 8'b00000000;
      9'b000001000: n4687_o = n4665_o;
      9'b000000100: n4687_o = n4662_o;
      9'b000000010: n4687_o = n4659_o;
      9'b000000001: n4687_o = 8'b00000000;
      default: n4687_o = 8'b00000000;
    endcase
  /* generated.vhdl:2894:13  */
  always @*
    case (n4680_o)
      9'b100000000: n4690_o = soff;
      9'b010000000: n4690_o = n4675_o;
      9'b001000000: n4690_o = 24'b000000000000000000000000;
      9'b000100000: n4690_o = 24'b000000000000000000000000;
      9'b000010000: n4690_o = 24'b000000000000000000000000;
      9'b000001000: n4690_o = 24'b000000000000000000000000;
      9'b000000100: n4690_o = 24'b000000000000000000000000;
      9'b000000010: n4690_o = 24'b000000000000000000000000;
      9'b000000001: n4690_o = 24'b000000000000000000000000;
      default: n4690_o = 24'b000000000000000000000000;
    endcase
  /* generated.vhdl:2894:13  */
  always @*
    case (n4680_o)
      9'b100000000: n4692_o = aff;
      9'b010000000: n4692_o = aff;
      9'b001000000: n4692_o = aff;
      9'b000100000: n4692_o = aff;
      9'b000010000: n4692_o = aff;
      9'b000001000: n4692_o = aff;
      9'b000000100: n4692_o = aff;
      9'b000000010: n4692_o = addr;
      9'b000000001: n4692_o = aff;
      default: n4692_o = aff;
    endcase
  assign n4694_o = soff[7:0]; // extract
  /* generated.vhdl:2894:13  */
  always @*
    case (n4680_o)
      9'b100000000: n4695_o = n4694_o;
      9'b010000000: n4695_o = n4694_o;
      9'b001000000: n4695_o = n4694_o;
      9'b000100000: n4695_o = dmi;
      9'b000010000: n4695_o = n4694_o;
      9'b000001000: n4695_o = n4694_o;
      9'b000000100: n4695_o = n4694_o;
      9'b000000010: n4695_o = n4694_o;
      9'b000000001: n4695_o = 8'b00000000;
      default: n4695_o = n4694_o;
    endcase
  assign n4697_o = soff[15:8]; // extract
  /* generated.vhdl:2894:13  */
  always @*
    case (n4680_o)
      9'b100000000: n4698_o = n4697_o;
      9'b010000000: n4698_o = n4697_o;
      9'b001000000: n4698_o = dmi;
      9'b000100000: n4698_o = n4697_o;
      9'b000010000: n4698_o = n4697_o;
      9'b000001000: n4698_o = n4697_o;
      9'b000000100: n4698_o = n4697_o;
      9'b000000010: n4698_o = n4697_o;
      9'b000000001: n4698_o = 8'b00000000;
      default: n4698_o = n4697_o;
    endcase
  assign n4700_o = soff[23:16]; // extract
  /* generated.vhdl:2894:13  */
  always @*
    case (n4680_o)
      9'b100000000: n4701_o = n4700_o;
      9'b010000000: n4701_o = dmi;
      9'b001000000: n4701_o = n4700_o;
      9'b000100000: n4701_o = n4700_o;
      9'b000010000: n4701_o = n4700_o;
      9'b000001000: n4701_o = n4700_o;
      9'b000000100: n4701_o = n4700_o;
      9'b000000010: n4701_o = n4700_o;
      9'b000000001: n4701_o = 8'b00000000;
      default: n4701_o = n4700_o;
    endcase
  /* generated.vhdl:2858:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4708_q <= 4'b0000;
    else
      n4708_q <= sn;
  /* generated.vhdl:2858:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4709_q <= 16'b0000000000000000;
    else
      n4709_q <= a;
  /* generated.vhdl:2853:13  */
  assign n4710_o = {n4701_o, n4698_o, n4695_o};
  /* generated.vhdl:2858:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4711_q <= 24'b000000000000000000000000;
    else
      n4711_q <= so;
endmodule

module edge_444d4678962b430a220e65fc651441febdde9a5b
  (input  clk,
   input  i,
   output o);
  reg prev;
  wire n4575_o;
  wire n4576_o;
  reg n4580_q;
  reg n4581_q;
  assign o = n4581_q; //(module output)
  /* generated.vhdl:215:16  */
  always @*
    prev = n4580_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:242:27  */
  assign n4575_o = ~i;
  /* generated.vhdl:242:34  */
  assign n4576_o = n4575_o & prev;
  /* generated.vhdl:240:17  */
  always @(posedge clk)
    n4580_q <= i;
  initial
    n4580_q = 1'b0;
  /* generated.vhdl:240:17  */
  always @(posedge clk)
    n4581_q <= n4576_o;
  initial
    n4581_q = 1'b0;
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
  wire [2:0] n4510_o;
  wire n4513_o;
  wire n4516_o;
  wire [2:0] n4517_o;
  wire n4520_o;
  wire [2:0] n4522_o;
  wire n4523_o;
  wire [2:0] n4524_o;
  wire n4527_o;
  wire n4529_o;
  wire n4531_o;
  wire [2:0] n4532_o;
  wire n4535_o;
  wire [4:0] n4536_o;
  reg [2:0] n4539_o;
  wire n4543_o;
  wire [2:0] n4545_o;
  wire n4547_o;
  wire [2:0] n4549_o;
  wire n4551_o;
  wire n4553_o;
  wire n4555_o;
  wire [4:0] n4556_o;
  reg [7:0] n4559_o;
  reg [2:0] n4562_o;
  reg [7:0] n4564_o;
  reg [2:0] n4566_q;
  reg [2:0] n4567_q;
  reg [7:0] n4568_q;
  assign addr = n4559_o; //(module output)
  assign o_p = op; //(module output)
  /* generated.vhdl:2289:12  */
  assign s = n4566_q; // (signal)
  /* generated.vhdl:2289:15  */
  assign sn = n4539_o; // (signal)
  /* generated.vhdl:2291:12  */
  assign cd = n4567_q; // (signal)
  /* generated.vhdl:2291:16  */
  assign cdn = n4562_o; // (signal)
  /* generated.vhdl:2292:12  */
  assign op = n4568_q; // (signal)
  /* generated.vhdl:2292:16  */
  assign opn = n4564_o; // (signal)
  /* generated.vhdl:2312:35  */
  assign n4510_o = en ? 3'b001 : 3'b000;
  /* generated.vhdl:2312:13  */
  assign n4513_o = s == 3'b000;
  /* generated.vhdl:2313:43  */
  assign n4516_o = $unsigned(cd) > $unsigned(3'b001);
  /* generated.vhdl:2313:35  */
  assign n4517_o = n4516_o ? 3'b010 : 3'b011;
  /* generated.vhdl:2313:13  */
  assign n4520_o = s == 3'b001;
  /* generated.vhdl:2314:44  */
  assign n4522_o = {1'b0, i_d};  //  uext
  /* generated.vhdl:2314:44  */
  assign n4523_o = cd == n4522_o;
  /* generated.vhdl:2314:36  */
  assign n4524_o = n4523_o ? 3'b011 : 3'b010;
  /* generated.vhdl:2314:13  */
  assign n4527_o = s == 3'b010;
  /* generated.vhdl:2315:13  */
  assign n4529_o = s == 3'b011;
  /* generated.vhdl:2316:43  */
  assign n4531_o = ~en;
  /* generated.vhdl:2316:35  */
  assign n4532_o = n4531_o ? 3'b000 : 3'b100;
  /* generated.vhdl:2316:13  */
  assign n4535_o = s == 3'b100;
  assign n4536_o = {n4535_o, n4529_o, n4527_o, n4520_o, n4513_o};
  /* generated.vhdl:2311:9  */
  always @*
    case (n4536_o)
      5'b10000: n4539_o = n4532_o;
      5'b01000: n4539_o = 3'b100;
      5'b00100: n4539_o = n4524_o;
      5'b00010: n4539_o = n4517_o;
      5'b00001: n4539_o = n4510_o;
      default: n4539_o = 3'bX;
    endcase
  /* generated.vhdl:2327:13  */
  assign n4543_o = s == 3'b000;
  /* generated.vhdl:2331:27  */
  assign n4545_o = cd + 3'b001;
  /* generated.vhdl:2328:13  */
  assign n4547_o = s == 3'b001;
  /* generated.vhdl:2335:27  */
  assign n4549_o = cd + 3'b001;
  /* generated.vhdl:2332:13  */
  assign n4551_o = s == 3'b010;
  /* generated.vhdl:2336:13  */
  assign n4553_o = s == 3'b011;
  /* generated.vhdl:2342:13  */
  assign n4555_o = s == 3'b100;
  assign n4556_o = {n4555_o, n4553_o, n4551_o, n4547_o, n4543_o};
  /* generated.vhdl:2326:9  */
  always @*
    case (n4556_o)
      5'b10000: n4559_o = 8'b00000000;
      5'b01000: n4559_o = din;
      5'b00100: n4559_o = din;
      5'b00010: n4559_o = i_p;
      5'b00001: n4559_o = 8'b00000000;
      default: n4559_o = 8'bX;
    endcase
  /* generated.vhdl:2326:9  */
  always @*
    case (n4556_o)
      5'b10000: n4562_o = cd;
      5'b01000: n4562_o = cd;
      5'b00100: n4562_o = n4549_o;
      5'b00010: n4562_o = n4545_o;
      5'b00001: n4562_o = cd;
      default: n4562_o = 3'bX;
    endcase
  /* generated.vhdl:2326:9  */
  always @*
    case (n4556_o)
      5'b10000: n4564_o = op;
      5'b01000: n4564_o = din;
      5'b00100: n4564_o = op;
      5'b00010: n4564_o = op;
      5'b00001: n4564_o = op;
      default: n4564_o = 8'bX;
    endcase
  /* generated.vhdl:2301:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4566_q <= 3'b000;
    else
      n4566_q <= sn;
  /* generated.vhdl:2301:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4567_q <= 3'b000;
    else
      n4567_q <= cdn;
  /* generated.vhdl:2301:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4568_q <= 8'b00000000;
    else
      n4568_q <= opn;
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
  wire n4460_o;
  wire [1:0] n4462_o;
  wire n4465_o;
  wire [1:0] n4467_o;
  wire n4470_o;
  wire n4472_o;
  wire [3:0] n4473_o;
  reg [1:0] n4476_o;
  wire n4480_o;
  wire n4482_o;
  wire n4484_o;
  wire n4485_o;
  wire n4487_o;
  wire [3:0] n4488_o;
  reg n4490_o;
  reg [1:0] n4492_q;
  reg n4493_q;
  assign o = reqff; //(module output)
  /* generated.vhdl:1945:16  */
  assign s = n4492_q; // (signal)
  /* generated.vhdl:1945:19  */
  assign sn = n4476_o; // (signal)
  /* generated.vhdl:1948:16  */
  assign req = n4490_o; // (signal)
  /* generated.vhdl:1948:21  */
  assign reqff = n4493_q; // (signal)
  /* generated.vhdl:1967:17  */
  assign n4460_o = s == 2'b00;
  /* generated.vhdl:1968:39  */
  assign n4462_o = trq ? 2'b10 : 2'b01;
  /* generated.vhdl:1968:17  */
  assign n4465_o = s == 2'b01;
  /* generated.vhdl:1969:39  */
  assign n4467_o = phase_allow ? 2'b11 : 2'b10;
  /* generated.vhdl:1969:17  */
  assign n4470_o = s == 2'b10;
  /* generated.vhdl:1970:17  */
  assign n4472_o = s == 2'b11;
  assign n4473_o = {n4472_o, n4470_o, n4465_o, n4460_o};
  /* generated.vhdl:1966:13  */
  always @*
    case (n4473_o)
      4'b1000: n4476_o = 2'b00;
      4'b0100: n4476_o = n4467_o;
      4'b0010: n4476_o = n4462_o;
      4'b0001: n4476_o = 2'b01;
      default: n4476_o = s;
    endcase
  /* generated.vhdl:1980:17  */
  assign n4480_o = s == 2'b00;
  /* generated.vhdl:1982:17  */
  assign n4482_o = s == 2'b01;
  /* generated.vhdl:1983:17  */
  assign n4484_o = s == 2'b10;
  /* generated.vhdl:1985:28  */
  assign n4485_o = ~reqff;
  /* generated.vhdl:1984:17  */
  assign n4487_o = s == 2'b11;
  assign n4488_o = {n4487_o, n4484_o, n4482_o, n4480_o};
  /* generated.vhdl:1979:13  */
  always @*
    case (n4488_o)
      4'b1000: n4490_o = n4485_o;
      4'b0100: n4490_o = reqff;
      4'b0010: n4490_o = reqff;
      4'b0001: n4490_o = 1'b0;
      default: n4490_o = reqff;
    endcase
  /* generated.vhdl:1957:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4492_q <= 2'b00;
    else
      n4492_q <= sn;
  /* generated.vhdl:1957:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4493_q <= 1'b0;
    else
      n4493_q <= req;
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
  wire [7:0] n4439_o;
  wire [7:0] n4440_o;
  wire n4441_o;
  wire [7:0] n4442_o;
  wire [7:0] n4443_o;
  wire n4444_o;
  wire [7:0] n4445_o;
  wire [7:0] n4446_o;
  assign tao = n4439_o; //(module output)
  assign tbo = n4440_o; //(module output)
  assign saw = n4441_o; //(module output)
  assign saa = n4442_o; //(module output)
  assign sai = n4443_o; //(module output)
  assign sbw = n4444_o; //(module output)
  assign sba = n4445_o; //(module output)
  assign sbi = n4446_o; //(module output)
  /* generated.vhdl:2722:9  */
  assign n4439_o = sel ? sbo : sao;
  /* generated.vhdl:2722:9  */
  assign n4440_o = sel ? sao : sbo;
  /* generated.vhdl:2722:9  */
  assign n4441_o = sel ? tbw : taw;
  /* generated.vhdl:2722:9  */
  assign n4442_o = sel ? tba : taa;
  /* generated.vhdl:2722:9  */
  assign n4443_o = sel ? tbi : tai;
  /* generated.vhdl:2722:9  */
  assign n4444_o = sel ? taw : tbw;
  /* generated.vhdl:2722:9  */
  assign n4445_o = sel ? taa : tba;
  /* generated.vhdl:2722:9  */
  assign n4446_o = sel ? tai : tbi;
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
  wire n4413_o;
  wire [6:0] n4414_o;
  wire [6:0] n4415_o;
  wire n4417_o;
  wire [6:0] n4419_o;
  wire [7:0] n4421_o;
  wire n4423_o;
  wire [6:0] n4425_o;
  wire [7:0] n4427_o;
  wire [7:0] n4428_o;
  assign t_o = n4428_o; //(module output)
  assign s0w = n4417_o; //(module output)
  assign s0a = n4419_o; //(module output)
  assign s0i = n4421_o; //(module output)
  assign s1w = n4423_o; //(module output)
  assign s1a = n4425_o; //(module output)
  assign s1i = n4427_o; //(module output)
  /* generated.vhdl:2567:12  */
  assign sel = n4413_o; // (signal)
  /* generated.vhdl:2567:17  */
  assign seld = sel_shift_o; // (signal)
  /* generated.vhdl:2569:5  */
  n_shift1b_1 sel_shift (
    .clk(clk),
    .rst(rst),
    .i(sel),
    .o(sel_shift_o));
  /* generated.vhdl:2581:20  */
  assign n4413_o = t_a[7]; // extract
  /* generated.vhdl:2586:23  */
  assign n4414_o = t_a[6:0]; // extract
  /* generated.vhdl:2593:23  */
  assign n4415_o = t_a[6:0]; // extract
  /* generated.vhdl:2584:9  */
  assign n4417_o = n4413_o ? 1'b0 : t_w;
  /* generated.vhdl:2584:9  */
  assign n4419_o = n4413_o ? 7'b0000000 : n4415_o;
  /* generated.vhdl:2584:9  */
  assign n4421_o = n4413_o ? 8'b00000000 : t_i;
  /* generated.vhdl:2584:9  */
  assign n4423_o = n4413_o ? t_w : 1'b0;
  /* generated.vhdl:2584:9  */
  assign n4425_o = n4413_o ? n4414_o : 7'b0000000;
  /* generated.vhdl:2584:9  */
  assign n4427_o = n4413_o ? t_i : 8'b00000000;
  /* generated.vhdl:2600:20  */
  assign n4428_o = seld ? s1o : s0o;
endmodule

module n_delay_3
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg [2:0] shift;
  wire [1:0] n4394_o;
  wire [2:0] n4395_o;
  wire n4400_o;
  wire n4401_o;
  reg [2:0] n4402_q;
  assign o = n4401_o; //(module output)
  /* generated.vhdl:548:16  */
  always @*
    shift = n4402_q; // (isignal)
  initial
    shift = 3'b000;
  /* generated.vhdl:557:49  */
  assign n4394_o = shift[2:1]; // extract
  assign n4395_o = {i, n4394_o};
  /* generated.vhdl:565:15  */
  assign n4400_o = |(shift);
  /* generated.vhdl:565:25  */
  assign n4401_o = n4400_o | i;
  /* generated.vhdl:554:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4402_q <= 3'b000;
    else
      n4402_q <= n4395_o;
endmodule

module edger_444d4678962b430a220e65fc651441febdde9a5b
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4379_o;
  wire n4380_o;
  reg n4388_q;
  reg n4389_q;
  assign o = n4389_q; //(module output)
  /* generated.vhdl:267:16  */
  always @*
    prev = n4388_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:303:27  */
  assign n4379_o = ~i;
  /* generated.vhdl:303:34  */
  assign n4380_o = n4379_o & prev;
  /* generated.vhdl:301:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4388_q <= 1'b0;
    else
      n4388_q <= i;
  /* generated.vhdl:301:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4389_q <= 1'b0;
    else
      n4389_q <= n4380_o;
endmodule

module uartclkif
  (input  clk,
   input  rst,
   input  en,
   input  [23:0] ticks,
   output cx,
   output cy);
  wire [15:0] cdc;
  wire [23:0] n4329_o;
  wire [23:0] n4330_o;
  wire n4331_o;
  wire [30:0] n4332_o;
  wire [30:0] n4334_o;
  wire [23:0] n4335_o;
  wire [23:0] n4337_o;
  wire [23:0] n4338_o;
  wire n4339_o;
  wire n4342_o;
  wire [15:0] n4344_o;
  wire n4347_o;
  wire n4349_o;
  wire [15:0] n4351_o;
  wire n4353_o;
  wire n4356_o;
  wire [15:0] n4359_o;
  reg [15:0] n4370_q;
  reg n4371_q;
  reg n4372_q;
  assign cx = n4371_q; //(module output)
  assign cy = n4372_q; //(module output)
  /* generated.vhdl:1387:12  */
  assign cdc = n4370_q; // (signal)
  /* generated.vhdl:1400:45  */
  assign n4329_o = ticks - 24'b000000000000000000000001;
  /* generated.vhdl:1400:28  */
  assign n4330_o = {8'b0, cdc};  //  uext
  /* generated.vhdl:1400:28  */
  assign n4331_o = n4330_o == n4329_o;
  /* generated.vhdl:1404:50  */
  assign n4332_o = {7'b0, ticks};  //  uext
  /* generated.vhdl:1404:50  */
  assign n4334_o = n4332_o / 31'b0000000000000000000000000000010; // udiv
  /* generated.vhdl:1404:50  */
  assign n4335_o = n4334_o[23:0];  // trunc
  /* generated.vhdl:1404:53  */
  assign n4337_o = n4335_o - 24'b000000000000000000000001;
  /* generated.vhdl:1404:32  */
  assign n4338_o = {8'b0, cdc};  //  uext
  /* generated.vhdl:1404:32  */
  assign n4339_o = n4338_o == n4337_o;
  /* generated.vhdl:1404:25  */
  assign n4342_o = n4339_o ? 1'b1 : 1'b0;
  /* generated.vhdl:1408:36  */
  assign n4344_o = cdc + 16'b0000000000000001;
  /* generated.vhdl:1400:21  */
  assign n4347_o = n4331_o ? 1'b1 : 1'b0;
  /* generated.vhdl:1400:21  */
  assign n4349_o = n4331_o ? 1'b0 : n4342_o;
  /* generated.vhdl:1400:21  */
  assign n4351_o = n4331_o ? 16'b0000000000000000 : n4344_o;
  /* generated.vhdl:1399:17  */
  assign n4353_o = en ? n4347_o : 1'b0;
  /* generated.vhdl:1399:17  */
  assign n4356_o = en ? n4349_o : 1'b0;
  /* generated.vhdl:1399:17  */
  assign n4359_o = en ? n4351_o : 16'b0000000000000000;
  /* generated.vhdl:1395:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4370_q <= 16'b0000000000000000;
    else
      n4370_q <= n4359_o;
  /* generated.vhdl:1395:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4371_q <= 1'b0;
    else
      n4371_q <= n4353_o;
  /* generated.vhdl:1395:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4372_q <= 1'b0;
    else
      n4372_q <= n4356_o;
endmodule

module n_shift_1_8
  (input  clk,
   input  rst,
   input  [7:0] i,
   output [7:0] o);
  reg [7:0] shift;
  reg [7:0] n4323_q;
  assign o = shift; //(module output)
  /* generated.vhdl:468:16  */
  always @*
    shift = n4323_q; // (isignal)
  initial
    shift = 8'b00000000;
  /* generated.vhdl:475:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4323_q <= 8'b00000000;
    else
      n4323_q <= i;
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
  wire n4260_o;
  wire [3:0] n4262_o;
  wire n4264_o;
  wire [6:0] n4265_o;
  wire [7:0] n4267_o;
  wire [3:0] n4269_o;
  wire n4270_o;
  wire n4273_o;
  wire n4274_o;
  wire n4277_o;
  wire [7:0] n4278_o;
  wire [3:0] n4279_o;
  wire n4280_o;
  wire n4282_o;
  wire [7:0] n4283_o;
  wire [3:0] n4284_o;
  wire n4285_o;
  wire n4287_o;
  wire [7:0] n4289_o;
  wire [3:0] n4291_o;
  wire n4293_o;
  reg [7:0] n4307_q;
  reg [3:0] n4308_q;
  reg n4309_q;
  reg n4311_q;
  localparam [7:0] n4312_o = 8'bZ;
  localparam n4313_o = 1'bZ;
  assign gpsmi_o = n4311_q; //(module output)
  assign gpsmi_mm_o = n4312_o; //(module output)
  assign gpsmi_u = n4313_o; //(module output)
  /* generated.vhdl:3762:12  */
  assign gpsmiio = proc_out_dshift_o; // (signal)
  /* generated.vhdl:3763:12  */
  assign shift = n4307_q; // (signal)
  /* generated.vhdl:3764:12  */
  assign cnt = n4308_q; // (signal)
  /* generated.vhdl:3766:12  */
  assign tb = proc_out_enff_o; // (signal)
  /* generated.vhdl:3766:16  */
  assign fn = n4309_q; // (signal)
  /* generated.vhdl:3769:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e proc_out_enff (
    .clk(clk),
    .s(gpsmi_o_en),
    .r(fn),
    .o(proc_out_enff_o));
  /* generated.vhdl:3777:5  */
  n_shift_1_8 proc_out_dshift (
    .clk(clk),
    .rst(rst),
    .i(gpsmi_mm_i),
    .o(proc_out_dshift_o));
  /* generated.vhdl:3799:28  */
  assign n4260_o = cnt == 4'b0000;
  /* generated.vhdl:3801:36  */
  assign n4262_o = cnt + 4'b0001;
  /* generated.vhdl:3803:31  */
  assign n4264_o = $unsigned(cnt) < $unsigned(4'b1000);
  /* generated.vhdl:3804:45  */
  assign n4265_o = shift[7:1]; // extract
  /* generated.vhdl:3804:38  */
  assign n4267_o = {1'b0, n4265_o};
  /* generated.vhdl:3805:36  */
  assign n4269_o = cnt + 4'b0001;
  /* generated.vhdl:3806:41  */
  assign n4270_o = shift[0]; // extract
  /* generated.vhdl:3808:44  */
  assign n4273_o = cnt == 4'b0111;
  /* generated.vhdl:3808:35  */
  assign n4274_o = n4273_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3803:21  */
  assign n4277_o = n4264_o ? n4270_o : 1'b0;
  /* generated.vhdl:3803:21  */
  assign n4278_o = n4264_o ? n4267_o : shift;
  /* generated.vhdl:3803:21  */
  assign n4279_o = n4264_o ? n4269_o : cnt;
  /* generated.vhdl:3803:21  */
  assign n4280_o = n4264_o ? n4274_o : fn;
  /* generated.vhdl:3799:21  */
  assign n4282_o = n4260_o ? 1'b1 : n4277_o;
  /* generated.vhdl:3799:21  */
  assign n4283_o = n4260_o ? gpsmiio : n4278_o;
  /* generated.vhdl:3799:21  */
  assign n4284_o = n4260_o ? n4262_o : n4279_o;
  /* generated.vhdl:3799:21  */
  assign n4285_o = n4260_o ? fn : n4280_o;
  /* generated.vhdl:3798:17  */
  assign n4287_o = tb ? n4282_o : 1'b0;
  /* generated.vhdl:3798:17  */
  assign n4289_o = tb ? n4283_o : 8'b00000000;
  /* generated.vhdl:3798:17  */
  assign n4291_o = tb ? n4284_o : 4'b0000;
  /* generated.vhdl:3798:17  */
  assign n4293_o = tb ? n4285_o : 1'b0;
  /* generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4307_q <= 8'b00000000;
    else
      n4307_q <= n4289_o;
  /* generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4308_q <= 4'b0000;
    else
      n4308_q <= n4291_o;
  /* generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4309_q <= 1'b0;
    else
      n4309_q <= n4293_o;
  /* generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4311_q <= 1'b0;
    else
      n4311_q <= n4287_o;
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
  wire [3:0] n4206_o;
  wire [6:0] n4207_o;
  wire [7:0] n4208_o;
  wire n4211_o;
  wire n4212_o;
  wire n4215_o;
  wire [7:0] n4216_o;
  wire n4218_o;
  wire [7:0] n4220_o;
  wire n4222_o;
  wire [7:0] n4224_o;
  wire [3:0] n4226_o;
  wire n4228_o;
  reg [7:0] n4246_q;
  reg [3:0] n4247_q;
  reg n4248_q;
  localparam n4249_o = 1'bZ;
  reg [7:0] n4250_q;
  reg n4251_q;
  assign gpsmi_o = n4249_o; //(module output)
  assign gpsmi_mm_o = n4250_q; //(module output)
  assign gpsmi_u = n4251_q; //(module output)
  /* generated.vhdl:3763:12  */
  assign shift = n4246_q; // (signal)
  /* generated.vhdl:3764:12  */
  assign cnt = n4247_q; // (signal)
  /* generated.vhdl:3766:12  */
  assign tb = proc_in_enff_o; // (signal)
  /* generated.vhdl:3766:16  */
  assign fn = n4248_q; // (signal)
  /* generated.vhdl:3766:20  */
  assign gpsmiii = proc_in_inshift_o; // (signal)
  /* generated.vhdl:3823:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e proc_in_enff (
    .clk(clk),
    .s(gpsmi_i),
    .r(fn),
    .o(proc_in_enff_o));
  /* generated.vhdl:3831:9  */
  n_shift1b_1 proc_in_inshift (
    .clk(clk),
    .rst(rst),
    .i(gpsmi_i),
    .o(proc_in_inshift_o));
  /* generated.vhdl:3853:32  */
  assign n4206_o = cnt + 4'b0001;
  /* generated.vhdl:3854:45  */
  assign n4207_o = shift[7:1]; // extract
  /* generated.vhdl:3854:38  */
  assign n4208_o = {gpsmiii, n4207_o};
  /* generated.vhdl:3856:40  */
  assign n4211_o = cnt == 4'b1000;
  /* generated.vhdl:3856:31  */
  assign n4212_o = n4211_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3857:28  */
  assign n4215_o = cnt == 4'b1001;
  /* generated.vhdl:3857:21  */
  assign n4216_o = n4215_o ? shift : n4250_q;
  /* generated.vhdl:3857:21  */
  assign n4218_o = n4215_o ? 1'b1 : n4251_q;
  /* generated.vhdl:3852:17  */
  assign n4220_o = tb ? n4216_o : 8'b00000000;
  /* generated.vhdl:3852:17  */
  assign n4222_o = tb ? n4218_o : 1'b0;
  /* generated.vhdl:3852:17  */
  assign n4224_o = tb ? n4208_o : 8'b00000000;
  /* generated.vhdl:3852:17  */
  assign n4226_o = tb ? n4206_o : 4'b0000;
  /* generated.vhdl:3852:17  */
  assign n4228_o = tb ? n4212_o : 1'b0;
  /* generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4246_q <= 8'b00000000;
    else
      n4246_q <= n4224_o;
  /* generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4247_q <= 4'b0000;
    else
      n4247_q <= n4226_o;
  /* generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4248_q <= 1'b0;
    else
      n4248_q <= n4228_o;
  /* generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4250_q <= 8'b00000000;
    else
      n4250_q <= n4220_o;
  /* generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4251_q <= 1'b0;
    else
      n4251_q <= n4222_o;
endmodule

module edger_5040372d2656ec5c7d07bb1171905cc70d066a1a
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4187_o;
  wire n4188_o;
  reg n4196_q;
  reg n4197_q;
  assign o = n4197_q; //(module output)
  /* generated.vhdl:267:16  */
  always @*
    prev = n4196_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:290:33  */
  assign n4187_o = ~prev;
  /* generated.vhdl:290:28  */
  assign n4188_o = i & n4187_o;
  /* generated.vhdl:288:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4196_q <= 1'b0;
    else
      n4196_q <= i;
  /* generated.vhdl:288:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4197_q <= 1'b0;
    else
      n4197_q <= n4188_o;
endmodule

module edger_618693d4c2afb4e3ef2e619ba31282512d1bc813
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4171_o;
  reg n4179_q;
  reg n4180_q;
  assign o = n4180_q; //(module output)
  /* generated.vhdl:267:16  */
  always @*
    prev = n4179_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:277:28  */
  assign n4171_o = i ^ prev;
  /* generated.vhdl:275:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4179_q <= 1'b0;
    else
      n4179_q <= i;
  /* generated.vhdl:275:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4180_q <= 1'b0;
    else
      n4180_q <= n4171_o;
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
  wire [23:0] n3491_o;
  wire [3:0] phase;
  wire [7:0] temp;
  wire [7:0] tempff;
  wire [3:0] n3495_o;
  wire [3:0] n3497_o;
  wire [7:0] n3499_o;
  wire [7:0] n3512_o;
  wire [7:0] n3513_o;
  wire [15:0] n3514_o;
  wire [3:0] n3515_o;
  wire n3517_o;
  wire n3519_o;
  wire n3521_o;
  reg [1:0] n3524_o;
  reg [15:0] n3526_o;
  wire n3528_o;
  wire [7:0] n3529_o;
  wire n3531_o;
  wire [7:0] n3533_o;
  wire n3534_o;
  wire [1:0] n3535_o;
  wire n3538_o;
  wire [1:0] n3539_o;
  reg [1:0] n3541_o;
  reg [1:0] n3544_o;
  reg [7:0] n3546_o;
  wire n3548_o;
  wire [7:0] n3549_o;
  wire n3551_o;
  wire [7:0] n3552_o;
  wire [7:0] n3553_o;
  wire [7:0] n3554_o;
  wire n3556_o;
  wire [1:0] n3557_o;
  reg [1:0] n3560_o;
  reg [1:0] n3564_o;
  reg [7:0] n3566_o;
  reg [7:0] n3568_o;
  wire n3570_o;
  wire [7:0] n3571_o;
  wire n3573_o;
  wire [7:0] n3574_o;
  wire [7:0] n3575_o;
  wire [7:0] n3576_o;
  wire n3578_o;
  wire [1:0] n3579_o;
  reg [1:0] n3582_o;
  reg [1:0] n3586_o;
  reg [7:0] n3588_o;
  reg [7:0] n3590_o;
  wire n3592_o;
  wire [7:0] n3593_o;
  wire n3595_o;
  wire [7:0] n3596_o;
  wire [7:0] n3597_o;
  wire n3599_o;
  wire [1:0] n3600_o;
  reg [1:0] n3603_o;
  reg [1:0] n3606_o;
  reg [7:0] n3608_o;
  reg [7:0] n3610_o;
  wire n3612_o;
  wire [7:0] n3613_o;
  wire n3615_o;
  wire [7:0] n3616_o;
  wire [2:0] n3617_o;
  wire [30:0] n3618_o;
  wire [2:0] n3620_o;
  wire [2:0] n3621_o;
  wire n3626_o;
  wire [2:0] n3627_o;
  wire n3632_o;
  wire [2:0] n3633_o;
  wire n3638_o;
  wire [2:0] n3639_o;
  wire n3644_o;
  wire [2:0] n3645_o;
  wire [2:0] n3647_o;
  wire n3650_o;
  wire n3653_o;
  wire [2:0] n3654_o;
  wire [2:0] n3656_o;
  wire n3659_o;
  wire n3662_o;
  wire [5:0] n3663_o;
  reg [7:0] n3664_o;
  wire n3666_o;
  wire [7:0] n3667_o;
  wire [2:0] n3668_o;
  wire [30:0] n3669_o;
  wire [2:0] n3671_o;
  wire [2:0] n3672_o;
  wire n3677_o;
  wire [2:0] n3678_o;
  wire n3683_o;
  wire [2:0] n3684_o;
  wire [2:0] n3686_o;
  wire n3691_o;
  wire [2:0] n3692_o;
  reg [7:0] n3693_o;
  wire n3695_o;
  wire [2:0] n3696_o;
  reg [1:0] n3699_o;
  reg [1:0] n3704_o;
  reg [7:0] n3706_o;
  reg [7:0] n3708_o;
  reg [7:0] n3710_o;
  wire n3714_o;
  wire [7:0] n3715_o;
  wire n3717_o;
  wire [2:0] n3718_o;
  wire n3723_o;
  wire [1:0] n3724_o;
  wire n3727_o;
  wire [1:0] n3728_o;
  reg [1:0] n3730_o;
  reg [1:0] n3733_o;
  reg [7:0] n3735_o;
  wire n3739_o;
  wire n3741_o;
  wire n3743_o;
  wire n3745_o;
  wire [1:0] n3746_o;
  reg [1:0] n3749_o;
  reg [7:0] n3751_o;
  wire [9:0] n3752_o;
  reg [1:0] n3754_o;
  reg [15:0] n3756_o;
  reg [1:0] n3758_o;
  reg [7:0] n3760_o;
  reg [7:0] n3762_o;
  reg [7:0] n3763_o;
  wire [1:0] n3769_o;
  wire [15:0] n3772_o;
  wire [1:0] n3775_o;
  wire [7:0] n3778_o;
  wire [7:0] n3781_o;
  wire [7:0] n3783_o;
  reg [3:0] n3792_q;
  reg [7:0] n3793_q;
  wire n3794_o;
  wire n3795_o;
  wire n3796_o;
  wire n3797_o;
  wire n3798_o;
  wire n3799_o;
  wire n3800_o;
  wire n3801_o;
  wire n3802_o;
  wire n3803_o;
  wire n3804_o;
  wire n3805_o;
  wire n3806_o;
  wire n3807_o;
  wire n3808_o;
  wire n3809_o;
  wire n3810_o;
  wire n3811_o;
  wire n3812_o;
  wire n3813_o;
  wire n3814_o;
  wire n3815_o;
  wire n3816_o;
  wire n3817_o;
  wire n3818_o;
  wire n3819_o;
  wire n3820_o;
  wire n3821_o;
  wire n3822_o;
  wire n3823_o;
  wire n3824_o;
  wire n3825_o;
  wire n3826_o;
  wire n3827_o;
  wire [7:0] n3828_o;
  wire n3829_o;
  wire n3830_o;
  wire n3831_o;
  wire n3832_o;
  wire n3833_o;
  wire n3834_o;
  wire n3835_o;
  wire n3836_o;
  wire n3837_o;
  wire n3838_o;
  wire n3839_o;
  wire n3840_o;
  wire n3841_o;
  wire n3842_o;
  wire n3843_o;
  wire n3844_o;
  wire n3845_o;
  wire n3846_o;
  wire n3847_o;
  wire n3848_o;
  wire n3849_o;
  wire n3850_o;
  wire n3851_o;
  wire n3852_o;
  wire n3853_o;
  wire n3854_o;
  wire n3855_o;
  wire n3856_o;
  wire n3857_o;
  wire n3858_o;
  wire n3859_o;
  wire n3860_o;
  wire n3861_o;
  wire n3862_o;
  wire [7:0] n3863_o;
  wire n3864_o;
  wire n3865_o;
  wire n3866_o;
  wire n3867_o;
  wire n3868_o;
  wire n3869_o;
  wire n3870_o;
  wire n3871_o;
  wire n3872_o;
  wire n3873_o;
  wire n3874_o;
  wire n3875_o;
  wire n3876_o;
  wire n3877_o;
  wire n3878_o;
  wire n3879_o;
  wire n3880_o;
  wire n3881_o;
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
  wire [7:0] n3898_o;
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
  wire n3916_o;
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
  wire [7:0] n3933_o;
  wire n3934_o;
  wire n3935_o;
  wire n3936_o;
  wire n3937_o;
  wire n3938_o;
  wire n3939_o;
  wire n3940_o;
  wire n3941_o;
  wire [1:0] n3942_o;
  reg n3943_o;
  wire [1:0] n3944_o;
  reg n3945_o;
  wire n3946_o;
  wire n3947_o;
  wire n3948_o;
  wire n3949_o;
  wire n3950_o;
  wire n3951_o;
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
  wire [7:0] n3982_o;
  wire n3983_o;
  wire n3984_o;
  wire n3985_o;
  wire n3986_o;
  wire n3987_o;
  wire n3988_o;
  wire n3989_o;
  wire n3990_o;
  wire [1:0] n3991_o;
  reg n3992_o;
  wire [1:0] n3993_o;
  reg n3994_o;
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
  wire n4021_o;
  wire n4022_o;
  wire n4023_o;
  wire n4024_o;
  wire n4025_o;
  wire n4026_o;
  wire n4027_o;
  wire n4028_o;
  wire n4029_o;
  wire n4030_o;
  wire [7:0] n4031_o;
  wire n4032_o;
  wire n4033_o;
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
  wire [7:0] n4066_o;
  wire n4067_o;
  wire n4068_o;
  wire n4069_o;
  wire n4070_o;
  wire n4071_o;
  wire n4072_o;
  wire n4073_o;
  wire n4074_o;
  wire n4075_o;
  wire n4076_o;
  wire n4077_o;
  wire n4078_o;
  wire n4079_o;
  wire n4080_o;
  wire n4081_o;
  wire n4082_o;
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
  wire [7:0] n4101_o;
  wire n4102_o;
  wire n4103_o;
  wire n4104_o;
  wire n4105_o;
  wire n4106_o;
  wire n4107_o;
  wire n4108_o;
  wire n4109_o;
  wire [1:0] n4110_o;
  reg n4111_o;
  wire [1:0] n4112_o;
  reg n4113_o;
  wire n4114_o;
  wire n4115_o;
  wire n4116_o;
  wire n4117_o;
  wire n4118_o;
  wire n4119_o;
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
  wire [7:0] n4150_o;
  wire n4151_o;
  wire n4152_o;
  wire n4153_o;
  wire n4154_o;
  wire n4155_o;
  wire n4156_o;
  wire n4157_o;
  wire n4158_o;
  wire [1:0] n4159_o;
  reg n4160_o;
  wire [1:0] n4161_o;
  reg n4162_o;
  wire n4163_o;
  wire n4164_o;
  assign pc_cmd = n3769_o; //(module output)
  assign pc_ovr = n3772_o; //(module output)
  assign reg_cmd = n3775_o; //(module output)
  assign reg_addr = n3778_o; //(module output)
  assign reg_din = n3781_o; //(module output)
  assign n3491_o = {ins_i_param1, ins_i_param0, ins_i_cmd, ins_i_depth1, ins_i_depth0};
  /* generated.vhdl:2032:12  */
  assign phase = n3792_q; // (signal)
  /* generated.vhdl:2033:12  */
  assign temp = n3783_o; // (signal)
  /* generated.vhdl:2033:18  */
  assign tempff = n3793_q; // (signal)
  /* generated.vhdl:2042:32  */
  assign n3495_o = phase + 4'b0001;
  /* generated.vhdl:2041:13  */
  assign n3497_o = en ? n3495_o : 4'b1111;
  /* generated.vhdl:2041:13  */
  assign n3499_o = en ? temp : 8'b00000000;
  /* generated.vhdl:2057:25  */
  assign n3512_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2057:40  */
  assign n3513_o = n3491_o[23:16]; // extract
  /* generated.vhdl:2057:32  */
  assign n3514_o = {n3512_o, n3513_o};
  /* generated.vhdl:2072:24  */
  assign n3515_o = n3491_o[7:4]; // extract
  /* generated.vhdl:2073:17  */
  assign n3517_o = n3515_o == 4'b0000;
  /* generated.vhdl:2074:17  */
  assign n3519_o = n3515_o == 4'b0110;
  /* generated.vhdl:2077:25  */
  assign n3521_o = phase == 4'b0000;
  /* generated.vhdl:2076:21  */
  always @*
    case (n3521_o)
      1'b1: n3524_o = 2'b11;
      default: n3524_o = 2'b00;
    endcase
  /* generated.vhdl:2076:21  */
  always @*
    case (n3521_o)
      1'b1: n3526_o = n3514_o;
      default: n3526_o = 16'b0000000000000000;
    endcase
  /* generated.vhdl:2075:17  */
  assign n3528_o = n3515_o == 4'b0101;
  /* generated.vhdl:2086:62  */
  assign n3529_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2084:25  */
  assign n3531_o = phase == 4'b0000;
  /* generated.vhdl:2088:66  */
  assign n3533_o = n3491_o[23:16]; // extract
  /* generated.vhdl:2088:58  */
  assign n3534_o = reg_dout == n3533_o;
  /* generated.vhdl:2088:44  */
  assign n3535_o = n3534_o ? 2'b01 : 2'b10;
  /* generated.vhdl:2087:25  */
  assign n3538_o = phase == 4'b0001;
  assign n3539_o = {n3538_o, n3531_o};
  /* generated.vhdl:2083:21  */
  always @*
    case (n3539_o)
      2'b10: n3541_o = n3535_o;
      2'b01: n3541_o = 2'b00;
      default: n3541_o = 2'b00;
    endcase
  /* generated.vhdl:2083:21  */
  always @*
    case (n3539_o)
      2'b10: n3544_o = 2'b00;
      2'b01: n3544_o = 2'b10;
      default: n3544_o = 2'b00;
    endcase
  /* generated.vhdl:2083:21  */
  always @*
    case (n3539_o)
      2'b10: n3546_o = 8'b00000000;
      2'b01: n3546_o = n3529_o;
      default: n3546_o = 8'b00000000;
    endcase
  /* generated.vhdl:2082:17  */
  assign n3548_o = n3515_o == 4'b0100;
  /* generated.vhdl:2097:62  */
  assign n3549_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2093:25  */
  assign n3551_o = phase == 4'b0000;
  /* generated.vhdl:2100:62  */
  assign n3552_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2101:94  */
  assign n3553_o = n3491_o[23:16]; // extract
  /* generated.vhdl:2101:77  */
  assign n3554_o = reg_dout - n3553_o;
  /* generated.vhdl:2098:25  */
  assign n3556_o = phase == 4'b0001;
  assign n3557_o = {n3556_o, n3551_o};
  /* generated.vhdl:2092:21  */
  always @*
    case (n3557_o)
      2'b10: n3560_o = 2'b00;
      2'b01: n3560_o = 2'b10;
      default: n3560_o = 2'b00;
    endcase
  /* generated.vhdl:2092:21  */
  always @*
    case (n3557_o)
      2'b10: n3564_o = 2'b01;
      2'b01: n3564_o = 2'b10;
      default: n3564_o = 2'b00;
    endcase
  /* generated.vhdl:2092:21  */
  always @*
    case (n3557_o)
      2'b10: n3566_o = n3552_o;
      2'b01: n3566_o = n3549_o;
      default: n3566_o = 8'b00000000;
    endcase
  /* generated.vhdl:2092:21  */
  always @*
    case (n3557_o)
      2'b10: n3568_o = n3554_o;
      2'b01: n3568_o = 8'b00000000;
      default: n3568_o = 8'b00000000;
    endcase
  /* generated.vhdl:2091:17  */
  assign n3570_o = n3515_o == 4'b0011;
  /* generated.vhdl:2110:62  */
  assign n3571_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2106:25  */
  assign n3573_o = phase == 4'b0000;
  /* generated.vhdl:2113:62  */
  assign n3574_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2114:95  */
  assign n3575_o = n3491_o[23:16]; // extract
  /* generated.vhdl:2114:78  */
  assign n3576_o = reg_dout + n3575_o;
  /* generated.vhdl:2111:25  */
  assign n3578_o = phase == 4'b0001;
  assign n3579_o = {n3578_o, n3573_o};
  /* generated.vhdl:2105:21  */
  always @*
    case (n3579_o)
      2'b10: n3582_o = 2'b00;
      2'b01: n3582_o = 2'b10;
      default: n3582_o = 2'b00;
    endcase
  /* generated.vhdl:2105:21  */
  always @*
    case (n3579_o)
      2'b10: n3586_o = 2'b01;
      2'b01: n3586_o = 2'b10;
      default: n3586_o = 2'b00;
    endcase
  /* generated.vhdl:2105:21  */
  always @*
    case (n3579_o)
      2'b10: n3588_o = n3574_o;
      2'b01: n3588_o = n3571_o;
      default: n3588_o = 8'b00000000;
    endcase
  /* generated.vhdl:2105:21  */
  always @*
    case (n3579_o)
      2'b10: n3590_o = n3576_o;
      2'b01: n3590_o = 8'b00000000;
      default: n3590_o = 8'b00000000;
    endcase
  /* generated.vhdl:2104:17  */
  assign n3592_o = n3515_o == 4'b0010;
  /* generated.vhdl:2120:56  */
  assign n3593_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2119:25  */
  assign n3595_o = phase == 4'b0000;
  /* generated.vhdl:2123:56  */
  assign n3596_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2124:47  */
  assign n3597_o = n3491_o[23:16]; // extract
  /* generated.vhdl:2121:25  */
  assign n3599_o = phase == 4'b0001;
  assign n3600_o = {n3599_o, n3595_o};
  /* generated.vhdl:2118:21  */
  always @*
    case (n3600_o)
      2'b10: n3603_o = 2'b00;
      2'b01: n3603_o = 2'b10;
      default: n3603_o = 2'b00;
    endcase
  /* generated.vhdl:2118:21  */
  always @*
    case (n3600_o)
      2'b10: n3606_o = 2'b01;
      2'b01: n3606_o = 2'b00;
      default: n3606_o = 2'b00;
    endcase
  /* generated.vhdl:2118:21  */
  always @*
    case (n3600_o)
      2'b10: n3608_o = n3596_o;
      2'b01: n3608_o = n3593_o;
      default: n3608_o = 8'b00000000;
    endcase
  /* generated.vhdl:2118:21  */
  always @*
    case (n3600_o)
      2'b10: n3610_o = n3597_o;
      2'b01: n3610_o = 8'b00000000;
      default: n3610_o = 8'b00000000;
    endcase
  /* generated.vhdl:2117:17  */
  assign n3612_o = n3515_o == 4'b0111;
  /* generated.vhdl:2131:56  */
  assign n3613_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2129:25  */
  assign n3615_o = phase == 4'b0000;
  /* generated.vhdl:2134:56  */
  assign n3616_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2139:70  */
  assign n3617_o = n3491_o[18:16]; // extract
  /* generated.vhdl:2139:38  */
  assign n3618_o = {28'b0, n3617_o};  //  uext
  /* generated.vhdl:2141:46  */
  assign n3620_o = n3491_o[23:21]; // extract
  /* generated.vhdl:2143:45  */
  assign n3621_o = n3618_o[2:0];  // trunc
  /* generated.vhdl:2142:33  */
  assign n3626_o = n3620_o == 3'b000;
  /* generated.vhdl:2145:45  */
  assign n3627_o = n3618_o[2:0];  // trunc
  /* generated.vhdl:2144:33  */
  assign n3632_o = n3620_o == 3'b010;
  /* generated.vhdl:2148:45  */
  assign n3633_o = n3618_o[2:0];  // trunc
  /* generated.vhdl:2147:33  */
  assign n3638_o = n3620_o == 3'b001;
  /* generated.vhdl:2150:45  */
  assign n3639_o = n3618_o[2:0];  // trunc
  /* generated.vhdl:2149:33  */
  assign n3644_o = n3620_o == 3'b011;
  /* generated.vhdl:2153:45  */
  assign n3645_o = n3618_o[2:0];  // trunc
  /* generated.vhdl:2153:68  */
  assign n3647_o = n3618_o[2:0];  // trunc
  /* generated.vhdl:2153:55  */
  assign n3650_o = ~n3947_o;
  /* generated.vhdl:2152:33  */
  assign n3653_o = n3620_o == 3'b100;
  /* generated.vhdl:2155:45  */
  assign n3654_o = n3618_o[2:0];  // trunc
  /* generated.vhdl:2155:68  */
  assign n3656_o = n3618_o[2:0];  // trunc
  /* generated.vhdl:2155:55  */
  assign n3659_o = ~n3996_o;
  /* generated.vhdl:2154:33  */
  assign n3662_o = n3620_o == 3'b110;
  assign n3663_o = {n3662_o, n3653_o, n3644_o, n3638_o, n3632_o, n3626_o};
  /* generated.vhdl:2141:29  */
  always @*
    case (n3663_o)
      6'b100000: n3664_o = n4031_o;
      6'b010000: n3664_o = n3982_o;
      6'b001000: n3664_o = n3933_o;
      6'b000100: n3664_o = n3898_o;
      6'b000010: n3664_o = n3863_o;
      6'b000001: n3664_o = n3828_o;
      default: n3664_o = reg_dout;
    endcase
  /* generated.vhdl:2132:25  */
  assign n3666_o = phase == 4'b0001;
  /* generated.vhdl:2160:56  */
  assign n3667_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2164:70  */
  assign n3668_o = n3491_o[18:16]; // extract
  /* generated.vhdl:2164:38  */
  assign n3669_o = {28'b0, n3668_o};  //  uext
  /* generated.vhdl:2166:46  */
  assign n3671_o = n3491_o[23:21]; // extract
  /* generated.vhdl:2168:45  */
  assign n3672_o = n3669_o[2:0];  // trunc
  /* generated.vhdl:2167:33  */
  assign n3677_o = n3671_o == 3'b010;
  /* generated.vhdl:2171:45  */
  assign n3678_o = n3669_o[2:0];  // trunc
  /* generated.vhdl:2170:33  */
  assign n3683_o = n3671_o == 3'b011;
  /* generated.vhdl:2174:45  */
  assign n3684_o = n3669_o[2:0];  // trunc
  /* generated.vhdl:2174:62  */
  assign n3686_o = n3669_o[2:0];  // trunc
  /* generated.vhdl:2173:33  */
  assign n3691_o = n3671_o == 3'b110;
  assign n3692_o = {n3691_o, n3683_o, n3677_o};
  /* generated.vhdl:2166:29  */
  always @*
    case (n3692_o)
      3'b100: n3693_o = n4150_o;
      3'b010: n3693_o = n4101_o;
      3'b001: n3693_o = n4066_o;
      default: n3693_o = tempff;
    endcase
  /* generated.vhdl:2158:25  */
  assign n3695_o = phase == 4'b0010;
  assign n3696_o = {n3695_o, n3666_o, n3615_o};
  /* generated.vhdl:2128:21  */
  always @*
    case (n3696_o)
      3'b100: n3699_o = 2'b00;
      3'b010: n3699_o = 2'b00;
      3'b001: n3699_o = 2'b10;
      default: n3699_o = 2'b00;
    endcase
  /* generated.vhdl:2128:21  */
  always @*
    case (n3696_o)
      3'b100: n3704_o = 2'b01;
      3'b010: n3704_o = 2'b01;
      3'b001: n3704_o = 2'b10;
      default: n3704_o = 2'b00;
    endcase
  /* generated.vhdl:2128:21  */
  always @*
    case (n3696_o)
      3'b100: n3706_o = n3667_o;
      3'b010: n3706_o = n3616_o;
      3'b001: n3706_o = n3613_o;
      default: n3706_o = 8'b00000000;
    endcase
  /* generated.vhdl:2128:21  */
  always @*
    case (n3696_o)
      3'b100: n3708_o = n3693_o;
      3'b010: n3708_o = n3664_o;
      3'b001: n3708_o = 8'b00000000;
      default: n3708_o = 8'b00000000;
    endcase
  /* generated.vhdl:2128:21  */
  always @*
    case (n3696_o)
      3'b100: n3710_o = 8'b00000000;
      3'b010: n3710_o = reg_dout;
      3'b001: n3710_o = tempff;
      default: n3710_o = tempff;
    endcase
  /* generated.vhdl:2127:17  */
  assign n3714_o = n3515_o == 4'b1000;
  /* generated.vhdl:2183:62  */
  assign n3715_o = n3491_o[15:8]; // extract
  /* generated.vhdl:2181:25  */
  assign n3717_o = phase == 4'b0000;
  /* generated.vhdl:2185:82  */
  assign n3718_o = n3491_o[18:16]; // extract
  /* generated.vhdl:2186:58  */
  assign n3723_o = ~n4164_o;
  /* generated.vhdl:2186:44  */
  assign n3724_o = n3723_o ? 2'b01 : 2'b10;
  /* generated.vhdl:2184:25  */
  assign n3727_o = phase == 4'b0001;
  assign n3728_o = {n3727_o, n3717_o};
  /* generated.vhdl:2180:21  */
  always @*
    case (n3728_o)
      2'b10: n3730_o = n3724_o;
      2'b01: n3730_o = 2'b00;
      default: n3730_o = 2'b00;
    endcase
  /* generated.vhdl:2180:21  */
  always @*
    case (n3728_o)
      2'b10: n3733_o = 2'b00;
      2'b01: n3733_o = 2'b10;
      default: n3733_o = 2'b00;
    endcase
  /* generated.vhdl:2180:21  */
  always @*
    case (n3728_o)
      2'b10: n3735_o = 8'b00000000;
      2'b01: n3735_o = n3715_o;
      default: n3735_o = 8'b00000000;
    endcase
  /* generated.vhdl:2179:17  */
  assign n3739_o = n3515_o == 4'b1001;
  /* generated.vhdl:2189:17  */
  assign n3741_o = n3515_o == 4'b1010;
  /* generated.vhdl:2192:25  */
  assign n3743_o = phase == 4'b0000;
  /* generated.vhdl:2193:25  */
  assign n3745_o = phase == 4'b0011;
  assign n3746_o = {n3745_o, n3743_o};
  /* generated.vhdl:2191:21  */
  always @*
    case (n3746_o)
      2'b10: n3749_o = 2'b00;
      2'b01: n3749_o = 2'b10;
      default: n3749_o = 2'b00;
    endcase
  /* generated.vhdl:2191:21  */
  always @*
    case (n3746_o)
      2'b10: n3751_o = 8'b00000000;
      2'b01: n3751_o = tempff;
      default: n3751_o = tempff;
    endcase
  assign n3752_o = {n3741_o, n3739_o, n3714_o, n3612_o, n3592_o, n3570_o, n3548_o, n3528_o, n3519_o, n3517_o};
  /* generated.vhdl:2072:13  */
  always @*
    case (n3752_o)
      10'b1000000000: n3754_o = 2'b00;
      10'b0100000000: n3754_o = n3730_o;
      10'b0010000000: n3754_o = n3699_o;
      10'b0001000000: n3754_o = n3603_o;
      10'b0000100000: n3754_o = n3582_o;
      10'b0000010000: n3754_o = n3560_o;
      10'b0000001000: n3754_o = n3541_o;
      10'b0000000100: n3754_o = n3524_o;
      10'b0000000010: n3754_o = 2'b00;
      10'b0000000001: n3754_o = 2'b00;
      default: n3754_o = n3749_o;
    endcase
  /* generated.vhdl:2072:13  */
  always @*
    case (n3752_o)
      10'b1000000000: n3756_o = 16'b0000000000000000;
      10'b0100000000: n3756_o = 16'b0000000000000000;
      10'b0010000000: n3756_o = 16'b0000000000000000;
      10'b0001000000: n3756_o = 16'b0000000000000000;
      10'b0000100000: n3756_o = 16'b0000000000000000;
      10'b0000010000: n3756_o = 16'b0000000000000000;
      10'b0000001000: n3756_o = 16'b0000000000000000;
      10'b0000000100: n3756_o = n3526_o;
      10'b0000000010: n3756_o = 16'b0000000000000000;
      10'b0000000001: n3756_o = 16'b0000000000000000;
      default: n3756_o = 16'b0000000000000000;
    endcase
  /* generated.vhdl:2072:13  */
  always @*
    case (n3752_o)
      10'b1000000000: n3758_o = 2'b00;
      10'b0100000000: n3758_o = n3733_o;
      10'b0010000000: n3758_o = n3704_o;
      10'b0001000000: n3758_o = n3606_o;
      10'b0000100000: n3758_o = n3586_o;
      10'b0000010000: n3758_o = n3564_o;
      10'b0000001000: n3758_o = n3544_o;
      10'b0000000100: n3758_o = 2'b00;
      10'b0000000010: n3758_o = 2'b00;
      10'b0000000001: n3758_o = 2'b00;
      default: n3758_o = 2'b00;
    endcase
  /* generated.vhdl:2072:13  */
  always @*
    case (n3752_o)
      10'b1000000000: n3760_o = 8'b00000000;
      10'b0100000000: n3760_o = n3735_o;
      10'b0010000000: n3760_o = n3706_o;
      10'b0001000000: n3760_o = n3608_o;
      10'b0000100000: n3760_o = n3588_o;
      10'b0000010000: n3760_o = n3566_o;
      10'b0000001000: n3760_o = n3546_o;
      10'b0000000100: n3760_o = 8'b00000000;
      10'b0000000010: n3760_o = 8'b00000000;
      10'b0000000001: n3760_o = 8'b00000000;
      default: n3760_o = 8'b00000000;
    endcase
  /* generated.vhdl:2072:13  */
  always @*
    case (n3752_o)
      10'b1000000000: n3762_o = 8'b00000000;
      10'b0100000000: n3762_o = 8'b00000000;
      10'b0010000000: n3762_o = n3708_o;
      10'b0001000000: n3762_o = n3610_o;
      10'b0000100000: n3762_o = n3590_o;
      10'b0000010000: n3762_o = n3568_o;
      10'b0000001000: n3762_o = 8'b00000000;
      10'b0000000100: n3762_o = 8'b00000000;
      10'b0000000010: n3762_o = 8'b00000000;
      10'b0000000001: n3762_o = 8'b00000000;
      default: n3762_o = 8'b00000000;
    endcase
  /* generated.vhdl:2072:13  */
  always @*
    case (n3752_o)
      10'b1000000000: n3763_o = tempff;
      10'b0100000000: n3763_o = tempff;
      10'b0010000000: n3763_o = n3710_o;
      10'b0001000000: n3763_o = tempff;
      10'b0000100000: n3763_o = tempff;
      10'b0000010000: n3763_o = tempff;
      10'b0000001000: n3763_o = tempff;
      10'b0000000100: n3763_o = tempff;
      10'b0000000010: n3763_o = tempff;
      10'b0000000001: n3763_o = tempff;
      default: n3763_o = n3751_o;
    endcase
  /* generated.vhdl:2071:9  */
  assign n3769_o = en ? n3754_o : 2'b00;
  /* generated.vhdl:2071:9  */
  assign n3772_o = en ? n3756_o : 16'b0000000000000000;
  /* generated.vhdl:2071:9  */
  assign n3775_o = en ? n3758_o : 2'b00;
  /* generated.vhdl:2071:9  */
  assign n3778_o = en ? n3760_o : 8'b00000000;
  /* generated.vhdl:2071:9  */
  assign n3781_o = en ? n3762_o : 8'b00000000;
  /* generated.vhdl:2071:9  */
  assign n3783_o = en ? n3763_o : tempff;
  /* generated.vhdl:2040:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3792_q <= 4'b0000;
    else
      n3792_q <= n3497_o;
  /* generated.vhdl:2040:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3793_q <= 8'b00000000;
    else
      n3793_q <= n3499_o;
  /* generated.vhdl:2143:37  */
  assign n3794_o = n3621_o[2]; // extract
  /* generated.vhdl:2143:37  */
  assign n3795_o = ~n3794_o;
  /* generated.vhdl:2143:37  */
  assign n3796_o = n3621_o[1]; // extract
  /* generated.vhdl:2143:37  */
  assign n3797_o = ~n3796_o;
  /* generated.vhdl:2143:37  */
  assign n3798_o = n3795_o & n3797_o;
  /* generated.vhdl:2143:37  */
  assign n3799_o = n3795_o & n3796_o;
  /* generated.vhdl:2143:37  */
  assign n3800_o = n3794_o & n3797_o;
  /* generated.vhdl:2143:37  */
  assign n3801_o = n3794_o & n3796_o;
  /* generated.vhdl:2143:37  */
  assign n3802_o = n3621_o[0]; // extract
  /* generated.vhdl:2143:37  */
  assign n3803_o = ~n3802_o;
  /* generated.vhdl:2143:37  */
  assign n3804_o = n3798_o & n3803_o;
  /* generated.vhdl:2143:37  */
  assign n3805_o = n3798_o & n3802_o;
  /* generated.vhdl:2143:37  */
  assign n3806_o = n3799_o & n3803_o;
  /* generated.vhdl:2143:37  */
  assign n3807_o = n3799_o & n3802_o;
  /* generated.vhdl:2143:37  */
  assign n3808_o = n3800_o & n3803_o;
  /* generated.vhdl:2143:37  */
  assign n3809_o = n3800_o & n3802_o;
  /* generated.vhdl:2143:37  */
  assign n3810_o = n3801_o & n3803_o;
  /* generated.vhdl:2143:37  */
  assign n3811_o = n3801_o & n3802_o;
  /* generated.vhdl:2072:13  */
  assign n3812_o = reg_dout[0]; // extract
  /* generated.vhdl:2143:37  */
  assign n3813_o = n3804_o ? 1'b0 : n3812_o;
  /* generated.vhdl:2072:13  */
  assign n3814_o = reg_dout[1]; // extract
  /* generated.vhdl:2143:37  */
  assign n3815_o = n3805_o ? 1'b0 : n3814_o;
  /* generated.vhdl:2180:21  */
  assign n3816_o = reg_dout[2]; // extract
  /* generated.vhdl:2143:37  */
  assign n3817_o = n3806_o ? 1'b0 : n3816_o;
  /* generated.vhdl:2185:50  */
  assign n3818_o = reg_dout[3]; // extract
  /* generated.vhdl:2143:37  */
  assign n3819_o = n3807_o ? 1'b0 : n3818_o;
  assign n3820_o = reg_dout[4]; // extract
  /* generated.vhdl:2143:37  */
  assign n3821_o = n3808_o ? 1'b0 : n3820_o;
  /* generated.vhdl:2139:29  */
  assign n3822_o = reg_dout[5]; // extract
  /* generated.vhdl:2143:37  */
  assign n3823_o = n3809_o ? 1'b0 : n3822_o;
  /* generated.vhdl:2055:18  */
  assign n3824_o = reg_dout[6]; // extract
  /* generated.vhdl:2143:37  */
  assign n3825_o = n3810_o ? 1'b0 : n3824_o;
  /* generated.vhdl:2054:18  */
  assign n3826_o = reg_dout[7]; // extract
  /* generated.vhdl:2143:37  */
  assign n3827_o = n3811_o ? 1'b0 : n3826_o;
  /* generated.vhdl:2053:18  */
  assign n3828_o = {n3827_o, n3825_o, n3823_o, n3821_o, n3819_o, n3817_o, n3815_o, n3813_o};
  /* generated.vhdl:2145:37  */
  assign n3829_o = n3627_o[2]; // extract
  /* generated.vhdl:2145:37  */
  assign n3830_o = ~n3829_o;
  /* generated.vhdl:2145:37  */
  assign n3831_o = n3627_o[1]; // extract
  /* generated.vhdl:2145:37  */
  assign n3832_o = ~n3831_o;
  /* generated.vhdl:2145:37  */
  assign n3833_o = n3830_o & n3832_o;
  /* generated.vhdl:2145:37  */
  assign n3834_o = n3830_o & n3831_o;
  /* generated.vhdl:2145:37  */
  assign n3835_o = n3829_o & n3832_o;
  /* generated.vhdl:2145:37  */
  assign n3836_o = n3829_o & n3831_o;
  /* generated.vhdl:2145:37  */
  assign n3837_o = n3627_o[0]; // extract
  /* generated.vhdl:2145:37  */
  assign n3838_o = ~n3837_o;
  /* generated.vhdl:2145:37  */
  assign n3839_o = n3833_o & n3838_o;
  /* generated.vhdl:2145:37  */
  assign n3840_o = n3833_o & n3837_o;
  /* generated.vhdl:2145:37  */
  assign n3841_o = n3834_o & n3838_o;
  /* generated.vhdl:2145:37  */
  assign n3842_o = n3834_o & n3837_o;
  /* generated.vhdl:2145:37  */
  assign n3843_o = n3835_o & n3838_o;
  /* generated.vhdl:2145:37  */
  assign n3844_o = n3835_o & n3837_o;
  /* generated.vhdl:2145:37  */
  assign n3845_o = n3836_o & n3838_o;
  /* generated.vhdl:2145:37  */
  assign n3846_o = n3836_o & n3837_o;
  assign n3847_o = reg_dout[0]; // extract
  /* generated.vhdl:2145:37  */
  assign n3848_o = n3839_o ? 1'b0 : n3847_o;
  assign n3849_o = reg_dout[1]; // extract
  /* generated.vhdl:2145:37  */
  assign n3850_o = n3840_o ? 1'b0 : n3849_o;
  assign n3851_o = reg_dout[2]; // extract
  /* generated.vhdl:2145:37  */
  assign n3852_o = n3841_o ? 1'b0 : n3851_o;
  assign n3853_o = reg_dout[3]; // extract
  /* generated.vhdl:2145:37  */
  assign n3854_o = n3842_o ? 1'b0 : n3853_o;
  assign n3855_o = reg_dout[4]; // extract
  /* generated.vhdl:2145:37  */
  assign n3856_o = n3843_o ? 1'b0 : n3855_o;
  assign n3857_o = reg_dout[5]; // extract
  /* generated.vhdl:2145:37  */
  assign n3858_o = n3844_o ? 1'b0 : n3857_o;
  assign n3859_o = reg_dout[6]; // extract
  /* generated.vhdl:2145:37  */
  assign n3860_o = n3845_o ? 1'b0 : n3859_o;
  assign n3861_o = reg_dout[7]; // extract
  /* generated.vhdl:2145:37  */
  assign n3862_o = n3846_o ? 1'b0 : n3861_o;
  assign n3863_o = {n3862_o, n3860_o, n3858_o, n3856_o, n3854_o, n3852_o, n3850_o, n3848_o};
  /* generated.vhdl:2148:37  */
  assign n3864_o = n3633_o[2]; // extract
  /* generated.vhdl:2148:37  */
  assign n3865_o = ~n3864_o;
  /* generated.vhdl:2148:37  */
  assign n3866_o = n3633_o[1]; // extract
  /* generated.vhdl:2148:37  */
  assign n3867_o = ~n3866_o;
  /* generated.vhdl:2148:37  */
  assign n3868_o = n3865_o & n3867_o;
  /* generated.vhdl:2148:37  */
  assign n3869_o = n3865_o & n3866_o;
  /* generated.vhdl:2148:37  */
  assign n3870_o = n3864_o & n3867_o;
  /* generated.vhdl:2148:37  */
  assign n3871_o = n3864_o & n3866_o;
  /* generated.vhdl:2148:37  */
  assign n3872_o = n3633_o[0]; // extract
  /* generated.vhdl:2148:37  */
  assign n3873_o = ~n3872_o;
  /* generated.vhdl:2148:37  */
  assign n3874_o = n3868_o & n3873_o;
  /* generated.vhdl:2148:37  */
  assign n3875_o = n3868_o & n3872_o;
  /* generated.vhdl:2148:37  */
  assign n3876_o = n3869_o & n3873_o;
  /* generated.vhdl:2148:37  */
  assign n3877_o = n3869_o & n3872_o;
  /* generated.vhdl:2148:37  */
  assign n3878_o = n3870_o & n3873_o;
  /* generated.vhdl:2148:37  */
  assign n3879_o = n3870_o & n3872_o;
  /* generated.vhdl:2148:37  */
  assign n3880_o = n3871_o & n3873_o;
  /* generated.vhdl:2148:37  */
  assign n3881_o = n3871_o & n3872_o;
  assign n3882_o = reg_dout[0]; // extract
  /* generated.vhdl:2148:37  */
  assign n3883_o = n3874_o ? 1'b1 : n3882_o;
  assign n3884_o = reg_dout[1]; // extract
  /* generated.vhdl:2148:37  */
  assign n3885_o = n3875_o ? 1'b1 : n3884_o;
  assign n3886_o = reg_dout[2]; // extract
  /* generated.vhdl:2148:37  */
  assign n3887_o = n3876_o ? 1'b1 : n3886_o;
  assign n3888_o = reg_dout[3]; // extract
  /* generated.vhdl:2148:37  */
  assign n3889_o = n3877_o ? 1'b1 : n3888_o;
  assign n3890_o = reg_dout[4]; // extract
  /* generated.vhdl:2148:37  */
  assign n3891_o = n3878_o ? 1'b1 : n3890_o;
  assign n3892_o = reg_dout[5]; // extract
  /* generated.vhdl:2148:37  */
  assign n3893_o = n3879_o ? 1'b1 : n3892_o;
  assign n3894_o = reg_dout[6]; // extract
  /* generated.vhdl:2148:37  */
  assign n3895_o = n3880_o ? 1'b1 : n3894_o;
  assign n3896_o = reg_dout[7]; // extract
  /* generated.vhdl:2148:37  */
  assign n3897_o = n3881_o ? 1'b1 : n3896_o;
  assign n3898_o = {n3897_o, n3895_o, n3893_o, n3891_o, n3889_o, n3887_o, n3885_o, n3883_o};
  /* generated.vhdl:2150:37  */
  assign n3899_o = n3639_o[2]; // extract
  /* generated.vhdl:2150:37  */
  assign n3900_o = ~n3899_o;
  /* generated.vhdl:2150:37  */
  assign n3901_o = n3639_o[1]; // extract
  /* generated.vhdl:2150:37  */
  assign n3902_o = ~n3901_o;
  /* generated.vhdl:2150:37  */
  assign n3903_o = n3900_o & n3902_o;
  /* generated.vhdl:2150:37  */
  assign n3904_o = n3900_o & n3901_o;
  /* generated.vhdl:2150:37  */
  assign n3905_o = n3899_o & n3902_o;
  /* generated.vhdl:2150:37  */
  assign n3906_o = n3899_o & n3901_o;
  /* generated.vhdl:2150:37  */
  assign n3907_o = n3639_o[0]; // extract
  /* generated.vhdl:2150:37  */
  assign n3908_o = ~n3907_o;
  /* generated.vhdl:2150:37  */
  assign n3909_o = n3903_o & n3908_o;
  /* generated.vhdl:2150:37  */
  assign n3910_o = n3903_o & n3907_o;
  /* generated.vhdl:2150:37  */
  assign n3911_o = n3904_o & n3908_o;
  /* generated.vhdl:2150:37  */
  assign n3912_o = n3904_o & n3907_o;
  /* generated.vhdl:2150:37  */
  assign n3913_o = n3905_o & n3908_o;
  /* generated.vhdl:2150:37  */
  assign n3914_o = n3905_o & n3907_o;
  /* generated.vhdl:2150:37  */
  assign n3915_o = n3906_o & n3908_o;
  /* generated.vhdl:2150:37  */
  assign n3916_o = n3906_o & n3907_o;
  assign n3917_o = reg_dout[0]; // extract
  /* generated.vhdl:2150:37  */
  assign n3918_o = n3909_o ? 1'b1 : n3917_o;
  assign n3919_o = reg_dout[1]; // extract
  /* generated.vhdl:2150:37  */
  assign n3920_o = n3910_o ? 1'b1 : n3919_o;
  assign n3921_o = reg_dout[2]; // extract
  /* generated.vhdl:2150:37  */
  assign n3922_o = n3911_o ? 1'b1 : n3921_o;
  assign n3923_o = reg_dout[3]; // extract
  /* generated.vhdl:2150:37  */
  assign n3924_o = n3912_o ? 1'b1 : n3923_o;
  assign n3925_o = reg_dout[4]; // extract
  /* generated.vhdl:2150:37  */
  assign n3926_o = n3913_o ? 1'b1 : n3925_o;
  assign n3927_o = reg_dout[5]; // extract
  /* generated.vhdl:2150:37  */
  assign n3928_o = n3914_o ? 1'b1 : n3927_o;
  assign n3929_o = reg_dout[6]; // extract
  /* generated.vhdl:2150:37  */
  assign n3930_o = n3915_o ? 1'b1 : n3929_o;
  assign n3931_o = reg_dout[7]; // extract
  /* generated.vhdl:2150:37  */
  assign n3932_o = n3916_o ? 1'b1 : n3931_o;
  assign n3933_o = {n3932_o, n3930_o, n3928_o, n3926_o, n3924_o, n3922_o, n3920_o, n3918_o};
  /* generated.vhdl:2150:45  */
  assign n3934_o = reg_dout[0]; // extract
  /* generated.vhdl:2150:37  */
  assign n3935_o = reg_dout[1]; // extract
  assign n3936_o = reg_dout[2]; // extract
  assign n3937_o = reg_dout[3]; // extract
  assign n3938_o = reg_dout[4]; // extract
  assign n3939_o = reg_dout[5]; // extract
  assign n3940_o = reg_dout[6]; // extract
  assign n3941_o = reg_dout[7]; // extract
  /* generated.vhdl:2153:67  */
  assign n3942_o = n3647_o[1:0]; // extract
  /* generated.vhdl:2153:67  */
  always @*
    case (n3942_o)
      2'b00: n3943_o = n3934_o;
      2'b01: n3943_o = n3935_o;
      2'b10: n3943_o = n3936_o;
      2'b11: n3943_o = n3937_o;
    endcase
  /* generated.vhdl:2153:67  */
  assign n3944_o = n3647_o[1:0]; // extract
  /* generated.vhdl:2153:67  */
  always @*
    case (n3944_o)
      2'b00: n3945_o = n3938_o;
      2'b01: n3945_o = n3939_o;
      2'b10: n3945_o = n3940_o;
      2'b11: n3945_o = n3941_o;
    endcase
  /* generated.vhdl:2153:67  */
  assign n3946_o = n3647_o[2]; // extract
  /* generated.vhdl:2153:67  */
  assign n3947_o = n3946_o ? n3945_o : n3943_o;
  /* generated.vhdl:2153:37  */
  assign n3948_o = n3645_o[2]; // extract
  /* generated.vhdl:2153:37  */
  assign n3949_o = ~n3948_o;
  /* generated.vhdl:2153:37  */
  assign n3950_o = n3645_o[1]; // extract
  /* generated.vhdl:2153:37  */
  assign n3951_o = ~n3950_o;
  /* generated.vhdl:2153:37  */
  assign n3952_o = n3949_o & n3951_o;
  /* generated.vhdl:2153:37  */
  assign n3953_o = n3949_o & n3950_o;
  /* generated.vhdl:2153:37  */
  assign n3954_o = n3948_o & n3951_o;
  /* generated.vhdl:2153:37  */
  assign n3955_o = n3948_o & n3950_o;
  /* generated.vhdl:2153:37  */
  assign n3956_o = n3645_o[0]; // extract
  /* generated.vhdl:2153:37  */
  assign n3957_o = ~n3956_o;
  /* generated.vhdl:2153:37  */
  assign n3958_o = n3952_o & n3957_o;
  /* generated.vhdl:2153:37  */
  assign n3959_o = n3952_o & n3956_o;
  /* generated.vhdl:2153:37  */
  assign n3960_o = n3953_o & n3957_o;
  /* generated.vhdl:2153:37  */
  assign n3961_o = n3953_o & n3956_o;
  /* generated.vhdl:2153:37  */
  assign n3962_o = n3954_o & n3957_o;
  /* generated.vhdl:2153:37  */
  assign n3963_o = n3954_o & n3956_o;
  /* generated.vhdl:2153:37  */
  assign n3964_o = n3955_o & n3957_o;
  /* generated.vhdl:2153:37  */
  assign n3965_o = n3955_o & n3956_o;
  assign n3966_o = reg_dout[0]; // extract
  /* generated.vhdl:2153:37  */
  assign n3967_o = n3958_o ? n3650_o : n3966_o;
  assign n3968_o = reg_dout[1]; // extract
  /* generated.vhdl:2153:37  */
  assign n3969_o = n3959_o ? n3650_o : n3968_o;
  assign n3970_o = reg_dout[2]; // extract
  /* generated.vhdl:2153:37  */
  assign n3971_o = n3960_o ? n3650_o : n3970_o;
  assign n3972_o = reg_dout[3]; // extract
  /* generated.vhdl:2153:37  */
  assign n3973_o = n3961_o ? n3650_o : n3972_o;
  assign n3974_o = reg_dout[4]; // extract
  /* generated.vhdl:2153:37  */
  assign n3975_o = n3962_o ? n3650_o : n3974_o;
  assign n3976_o = reg_dout[5]; // extract
  /* generated.vhdl:2153:37  */
  assign n3977_o = n3963_o ? n3650_o : n3976_o;
  assign n3978_o = reg_dout[6]; // extract
  /* generated.vhdl:2153:37  */
  assign n3979_o = n3964_o ? n3650_o : n3978_o;
  assign n3980_o = reg_dout[7]; // extract
  /* generated.vhdl:2153:37  */
  assign n3981_o = n3965_o ? n3650_o : n3980_o;
  assign n3982_o = {n3981_o, n3979_o, n3977_o, n3975_o, n3973_o, n3971_o, n3969_o, n3967_o};
  /* generated.vhdl:2153:45  */
  assign n3983_o = reg_dout[0]; // extract
  /* generated.vhdl:2153:37  */
  assign n3984_o = reg_dout[1]; // extract
  assign n3985_o = reg_dout[2]; // extract
  assign n3986_o = reg_dout[3]; // extract
  assign n3987_o = reg_dout[4]; // extract
  assign n3988_o = reg_dout[5]; // extract
  assign n3989_o = reg_dout[6]; // extract
  assign n3990_o = reg_dout[7]; // extract
  /* generated.vhdl:2155:67  */
  assign n3991_o = n3656_o[1:0]; // extract
  /* generated.vhdl:2155:67  */
  always @*
    case (n3991_o)
      2'b00: n3992_o = n3983_o;
      2'b01: n3992_o = n3984_o;
      2'b10: n3992_o = n3985_o;
      2'b11: n3992_o = n3986_o;
    endcase
  /* generated.vhdl:2155:67  */
  assign n3993_o = n3656_o[1:0]; // extract
  /* generated.vhdl:2155:67  */
  always @*
    case (n3993_o)
      2'b00: n3994_o = n3987_o;
      2'b01: n3994_o = n3988_o;
      2'b10: n3994_o = n3989_o;
      2'b11: n3994_o = n3990_o;
    endcase
  /* generated.vhdl:2155:67  */
  assign n3995_o = n3656_o[2]; // extract
  /* generated.vhdl:2155:67  */
  assign n3996_o = n3995_o ? n3994_o : n3992_o;
  /* generated.vhdl:2155:37  */
  assign n3997_o = n3654_o[2]; // extract
  /* generated.vhdl:2155:37  */
  assign n3998_o = ~n3997_o;
  /* generated.vhdl:2155:37  */
  assign n3999_o = n3654_o[1]; // extract
  /* generated.vhdl:2155:37  */
  assign n4000_o = ~n3999_o;
  /* generated.vhdl:2155:37  */
  assign n4001_o = n3998_o & n4000_o;
  /* generated.vhdl:2155:37  */
  assign n4002_o = n3998_o & n3999_o;
  /* generated.vhdl:2155:37  */
  assign n4003_o = n3997_o & n4000_o;
  /* generated.vhdl:2155:37  */
  assign n4004_o = n3997_o & n3999_o;
  /* generated.vhdl:2155:37  */
  assign n4005_o = n3654_o[0]; // extract
  /* generated.vhdl:2155:37  */
  assign n4006_o = ~n4005_o;
  /* generated.vhdl:2155:37  */
  assign n4007_o = n4001_o & n4006_o;
  /* generated.vhdl:2155:37  */
  assign n4008_o = n4001_o & n4005_o;
  /* generated.vhdl:2155:37  */
  assign n4009_o = n4002_o & n4006_o;
  /* generated.vhdl:2155:37  */
  assign n4010_o = n4002_o & n4005_o;
  /* generated.vhdl:2155:37  */
  assign n4011_o = n4003_o & n4006_o;
  /* generated.vhdl:2155:37  */
  assign n4012_o = n4003_o & n4005_o;
  /* generated.vhdl:2155:37  */
  assign n4013_o = n4004_o & n4006_o;
  /* generated.vhdl:2155:37  */
  assign n4014_o = n4004_o & n4005_o;
  assign n4015_o = reg_dout[0]; // extract
  /* generated.vhdl:2155:37  */
  assign n4016_o = n4007_o ? n3659_o : n4015_o;
  assign n4017_o = reg_dout[1]; // extract
  /* generated.vhdl:2155:37  */
  assign n4018_o = n4008_o ? n3659_o : n4017_o;
  assign n4019_o = reg_dout[2]; // extract
  /* generated.vhdl:2155:37  */
  assign n4020_o = n4009_o ? n3659_o : n4019_o;
  assign n4021_o = reg_dout[3]; // extract
  /* generated.vhdl:2155:37  */
  assign n4022_o = n4010_o ? n3659_o : n4021_o;
  assign n4023_o = reg_dout[4]; // extract
  /* generated.vhdl:2155:37  */
  assign n4024_o = n4011_o ? n3659_o : n4023_o;
  assign n4025_o = reg_dout[5]; // extract
  /* generated.vhdl:2155:37  */
  assign n4026_o = n4012_o ? n3659_o : n4025_o;
  assign n4027_o = reg_dout[6]; // extract
  /* generated.vhdl:2155:37  */
  assign n4028_o = n4013_o ? n3659_o : n4027_o;
  assign n4029_o = reg_dout[7]; // extract
  /* generated.vhdl:2155:37  */
  assign n4030_o = n4014_o ? n3659_o : n4029_o;
  assign n4031_o = {n4030_o, n4028_o, n4026_o, n4024_o, n4022_o, n4020_o, n4018_o, n4016_o};
  /* generated.vhdl:2168:37  */
  assign n4032_o = n3672_o[2]; // extract
  /* generated.vhdl:2168:37  */
  assign n4033_o = ~n4032_o;
  /* generated.vhdl:2168:37  */
  assign n4034_o = n3672_o[1]; // extract
  /* generated.vhdl:2168:37  */
  assign n4035_o = ~n4034_o;
  /* generated.vhdl:2168:37  */
  assign n4036_o = n4033_o & n4035_o;
  /* generated.vhdl:2168:37  */
  assign n4037_o = n4033_o & n4034_o;
  /* generated.vhdl:2168:37  */
  assign n4038_o = n4032_o & n4035_o;
  /* generated.vhdl:2168:37  */
  assign n4039_o = n4032_o & n4034_o;
  /* generated.vhdl:2168:37  */
  assign n4040_o = n3672_o[0]; // extract
  /* generated.vhdl:2168:37  */
  assign n4041_o = ~n4040_o;
  /* generated.vhdl:2168:37  */
  assign n4042_o = n4036_o & n4041_o;
  /* generated.vhdl:2168:37  */
  assign n4043_o = n4036_o & n4040_o;
  /* generated.vhdl:2168:37  */
  assign n4044_o = n4037_o & n4041_o;
  /* generated.vhdl:2168:37  */
  assign n4045_o = n4037_o & n4040_o;
  /* generated.vhdl:2168:37  */
  assign n4046_o = n4038_o & n4041_o;
  /* generated.vhdl:2168:37  */
  assign n4047_o = n4038_o & n4040_o;
  /* generated.vhdl:2168:37  */
  assign n4048_o = n4039_o & n4041_o;
  /* generated.vhdl:2168:37  */
  assign n4049_o = n4039_o & n4040_o;
  assign n4050_o = tempff[0]; // extract
  /* generated.vhdl:2168:37  */
  assign n4051_o = n4042_o ? 1'b1 : n4050_o;
  assign n4052_o = tempff[1]; // extract
  /* generated.vhdl:2168:37  */
  assign n4053_o = n4043_o ? 1'b1 : n4052_o;
  assign n4054_o = tempff[2]; // extract
  /* generated.vhdl:2168:37  */
  assign n4055_o = n4044_o ? 1'b1 : n4054_o;
  assign n4056_o = tempff[3]; // extract
  /* generated.vhdl:2168:37  */
  assign n4057_o = n4045_o ? 1'b1 : n4056_o;
  assign n4058_o = tempff[4]; // extract
  /* generated.vhdl:2168:37  */
  assign n4059_o = n4046_o ? 1'b1 : n4058_o;
  assign n4060_o = tempff[5]; // extract
  /* generated.vhdl:2168:37  */
  assign n4061_o = n4047_o ? 1'b1 : n4060_o;
  assign n4062_o = tempff[6]; // extract
  /* generated.vhdl:2168:37  */
  assign n4063_o = n4048_o ? 1'b1 : n4062_o;
  assign n4064_o = tempff[7]; // extract
  /* generated.vhdl:2168:37  */
  assign n4065_o = n4049_o ? 1'b1 : n4064_o;
  assign n4066_o = {n4065_o, n4063_o, n4061_o, n4059_o, n4057_o, n4055_o, n4053_o, n4051_o};
  /* generated.vhdl:2171:37  */
  assign n4067_o = n3678_o[2]; // extract
  /* generated.vhdl:2171:37  */
  assign n4068_o = ~n4067_o;
  /* generated.vhdl:2171:37  */
  assign n4069_o = n3678_o[1]; // extract
  /* generated.vhdl:2171:37  */
  assign n4070_o = ~n4069_o;
  /* generated.vhdl:2171:37  */
  assign n4071_o = n4068_o & n4070_o;
  /* generated.vhdl:2171:37  */
  assign n4072_o = n4068_o & n4069_o;
  /* generated.vhdl:2171:37  */
  assign n4073_o = n4067_o & n4070_o;
  /* generated.vhdl:2171:37  */
  assign n4074_o = n4067_o & n4069_o;
  /* generated.vhdl:2171:37  */
  assign n4075_o = n3678_o[0]; // extract
  /* generated.vhdl:2171:37  */
  assign n4076_o = ~n4075_o;
  /* generated.vhdl:2171:37  */
  assign n4077_o = n4071_o & n4076_o;
  /* generated.vhdl:2171:37  */
  assign n4078_o = n4071_o & n4075_o;
  /* generated.vhdl:2171:37  */
  assign n4079_o = n4072_o & n4076_o;
  /* generated.vhdl:2171:37  */
  assign n4080_o = n4072_o & n4075_o;
  /* generated.vhdl:2171:37  */
  assign n4081_o = n4073_o & n4076_o;
  /* generated.vhdl:2171:37  */
  assign n4082_o = n4073_o & n4075_o;
  /* generated.vhdl:2171:37  */
  assign n4083_o = n4074_o & n4076_o;
  /* generated.vhdl:2171:37  */
  assign n4084_o = n4074_o & n4075_o;
  assign n4085_o = tempff[0]; // extract
  /* generated.vhdl:2171:37  */
  assign n4086_o = n4077_o ? 1'b0 : n4085_o;
  assign n4087_o = tempff[1]; // extract
  /* generated.vhdl:2171:37  */
  assign n4088_o = n4078_o ? 1'b0 : n4087_o;
  assign n4089_o = tempff[2]; // extract
  /* generated.vhdl:2171:37  */
  assign n4090_o = n4079_o ? 1'b0 : n4089_o;
  assign n4091_o = tempff[3]; // extract
  /* generated.vhdl:2171:37  */
  assign n4092_o = n4080_o ? 1'b0 : n4091_o;
  assign n4093_o = tempff[4]; // extract
  /* generated.vhdl:2171:37  */
  assign n4094_o = n4081_o ? 1'b0 : n4093_o;
  assign n4095_o = tempff[5]; // extract
  /* generated.vhdl:2171:37  */
  assign n4096_o = n4082_o ? 1'b0 : n4095_o;
  assign n4097_o = tempff[6]; // extract
  /* generated.vhdl:2171:37  */
  assign n4098_o = n4083_o ? 1'b0 : n4097_o;
  assign n4099_o = tempff[7]; // extract
  /* generated.vhdl:2171:37  */
  assign n4100_o = n4084_o ? 1'b0 : n4099_o;
  assign n4101_o = {n4100_o, n4098_o, n4096_o, n4094_o, n4092_o, n4090_o, n4088_o, n4086_o};
  /* generated.vhdl:2171:45  */
  assign n4102_o = tempff[0]; // extract
  /* generated.vhdl:2171:37  */
  assign n4103_o = tempff[1]; // extract
  assign n4104_o = tempff[2]; // extract
  assign n4105_o = tempff[3]; // extract
  assign n4106_o = tempff[4]; // extract
  assign n4107_o = tempff[5]; // extract
  assign n4108_o = tempff[6]; // extract
  assign n4109_o = tempff[7]; // extract
  /* generated.vhdl:2174:61  */
  assign n4110_o = n3686_o[1:0]; // extract
  /* generated.vhdl:2174:61  */
  always @*
    case (n4110_o)
      2'b00: n4111_o = n4102_o;
      2'b01: n4111_o = n4103_o;
      2'b10: n4111_o = n4104_o;
      2'b11: n4111_o = n4105_o;
    endcase
  /* generated.vhdl:2174:61  */
  assign n4112_o = n3686_o[1:0]; // extract
  /* generated.vhdl:2174:61  */
  always @*
    case (n4112_o)
      2'b00: n4113_o = n4106_o;
      2'b01: n4113_o = n4107_o;
      2'b10: n4113_o = n4108_o;
      2'b11: n4113_o = n4109_o;
    endcase
  /* generated.vhdl:2174:61  */
  assign n4114_o = n3686_o[2]; // extract
  /* generated.vhdl:2174:61  */
  assign n4115_o = n4114_o ? n4113_o : n4111_o;
  /* generated.vhdl:2174:37  */
  assign n4116_o = n3684_o[2]; // extract
  /* generated.vhdl:2174:37  */
  assign n4117_o = ~n4116_o;
  /* generated.vhdl:2174:37  */
  assign n4118_o = n3684_o[1]; // extract
  /* generated.vhdl:2174:37  */
  assign n4119_o = ~n4118_o;
  /* generated.vhdl:2174:37  */
  assign n4120_o = n4117_o & n4119_o;
  /* generated.vhdl:2174:37  */
  assign n4121_o = n4117_o & n4118_o;
  /* generated.vhdl:2174:37  */
  assign n4122_o = n4116_o & n4119_o;
  /* generated.vhdl:2174:37  */
  assign n4123_o = n4116_o & n4118_o;
  /* generated.vhdl:2174:37  */
  assign n4124_o = n3684_o[0]; // extract
  /* generated.vhdl:2174:37  */
  assign n4125_o = ~n4124_o;
  /* generated.vhdl:2174:37  */
  assign n4126_o = n4120_o & n4125_o;
  /* generated.vhdl:2174:37  */
  assign n4127_o = n4120_o & n4124_o;
  /* generated.vhdl:2174:37  */
  assign n4128_o = n4121_o & n4125_o;
  /* generated.vhdl:2174:37  */
  assign n4129_o = n4121_o & n4124_o;
  /* generated.vhdl:2174:37  */
  assign n4130_o = n4122_o & n4125_o;
  /* generated.vhdl:2174:37  */
  assign n4131_o = n4122_o & n4124_o;
  /* generated.vhdl:2174:37  */
  assign n4132_o = n4123_o & n4125_o;
  /* generated.vhdl:2174:37  */
  assign n4133_o = n4123_o & n4124_o;
  assign n4134_o = tempff[0]; // extract
  /* generated.vhdl:2174:37  */
  assign n4135_o = n4126_o ? n4115_o : n4134_o;
  assign n4136_o = tempff[1]; // extract
  /* generated.vhdl:2174:37  */
  assign n4137_o = n4127_o ? n4115_o : n4136_o;
  assign n4138_o = tempff[2]; // extract
  /* generated.vhdl:2174:37  */
  assign n4139_o = n4128_o ? n4115_o : n4138_o;
  assign n4140_o = tempff[3]; // extract
  /* generated.vhdl:2174:37  */
  assign n4141_o = n4129_o ? n4115_o : n4140_o;
  assign n4142_o = tempff[4]; // extract
  /* generated.vhdl:2174:37  */
  assign n4143_o = n4130_o ? n4115_o : n4142_o;
  assign n4144_o = tempff[5]; // extract
  /* generated.vhdl:2174:37  */
  assign n4145_o = n4131_o ? n4115_o : n4144_o;
  assign n4146_o = tempff[6]; // extract
  /* generated.vhdl:2174:37  */
  assign n4147_o = n4132_o ? n4115_o : n4146_o;
  assign n4148_o = tempff[7]; // extract
  /* generated.vhdl:2174:37  */
  assign n4149_o = n4133_o ? n4115_o : n4148_o;
  assign n4150_o = {n4149_o, n4147_o, n4145_o, n4143_o, n4141_o, n4139_o, n4137_o, n4135_o};
  /* generated.vhdl:2174:45  */
  assign n4151_o = reg_dout[0]; // extract
  /* generated.vhdl:2174:37  */
  assign n4152_o = reg_dout[1]; // extract
  assign n4153_o = reg_dout[2]; // extract
  assign n4154_o = reg_dout[3]; // extract
  assign n4155_o = reg_dout[4]; // extract
  assign n4156_o = reg_dout[5]; // extract
  assign n4157_o = reg_dout[6]; // extract
  assign n4158_o = reg_dout[7]; // extract
  /* generated.vhdl:2185:49  */
  assign n4159_o = n3718_o[1:0]; // extract
  /* generated.vhdl:2185:49  */
  always @*
    case (n4159_o)
      2'b00: n4160_o = n4151_o;
      2'b01: n4160_o = n4152_o;
      2'b10: n4160_o = n4153_o;
      2'b11: n4160_o = n4154_o;
    endcase
  /* generated.vhdl:2185:49  */
  assign n4161_o = n3718_o[1:0]; // extract
  /* generated.vhdl:2185:49  */
  always @*
    case (n4161_o)
      2'b00: n4162_o = n4155_o;
      2'b01: n4162_o = n4156_o;
      2'b10: n4162_o = n4157_o;
      2'b11: n4162_o = n4158_o;
    endcase
  /* generated.vhdl:2185:49  */
  assign n4163_o = n3718_o[2]; // extract
  /* generated.vhdl:2185:49  */
  assign n4164_o = n4163_o ? n4162_o : n4160_o;
endmodule

module programcounterif
  (input  clk,
   input  rst,
   input  [1:0] cmd,
   input  [15:0] ovr,
   output [15:0] pc);
  wire [15:0] i1;
  wire n3466_o;
  wire [15:0] n3468_o;
  wire n3470_o;
  wire [15:0] n3472_o;
  wire n3474_o;
  wire n3476_o;
  wire [2:0] n3477_o;
  reg [15:0] n3478_o;
  wire [15:0] n3484_o;
  reg [15:0] n3485_q;
  assign pc = i1; //(module output)
  /* generated.vhdl:2230:12  */
  assign i1 = n3485_q; // (signal)
  /* generated.vhdl:2237:17  */
  assign n3466_o = |(cmd);
  /* generated.vhdl:2240:34  */
  assign n3468_o = i1 + 16'b0000000000000001;
  /* generated.vhdl:2239:21  */
  assign n3470_o = cmd == 2'b10;
  /* generated.vhdl:2242:34  */
  assign n3472_o = i1 + 16'b0000000000000010;
  /* generated.vhdl:2241:21  */
  assign n3474_o = cmd == 2'b01;
  /* generated.vhdl:2243:21  */
  assign n3476_o = cmd == 2'b11;
  /* generated.vhdl:977:22  */
  assign n3477_o = {n3476_o, n3474_o, n3470_o};
  /* generated.vhdl:2238:17  */
  always @*
    case (n3477_o)
      3'b100: n3478_o = ovr;
      3'b010: n3478_o = n3472_o;
      3'b001: n3478_o = n3468_o;
      default: n3478_o = i1;
    endcase
  /* generated.vhdl:2236:9  */
  assign n3484_o = n3466_o ? n3478_o : i1;
  /* generated.vhdl:2236:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3485_q <= 16'b0000000000000000;
    else
      n3485_q <= n3484_o;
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
  wire [1:0] n3419_o;
  wire [1:0] n3420_o;
  wire [3:0] n3421_o;
  wire [7:0] n3422_o;
  wire [7:0] n3423_o;
  wire [1:0] cmd;
  wire [15:0] addr;
  wire [23:0] dso;
  wire [1:0] n3424_o;
  wire [7:0] smif_doe;
  wire [7:0] smif_dmo;
  wire [23:0] smif_dso;
  wire [1:0] n3438_o;
  wire [1:0] n3440_o;
  wire [3:0] n3447_o;
  wire [3:0] n3450_o;
  wire [7:0] n3455_o;
  wire [7:0] n3457_o;
  wire [21:0] n3459_o;
  wire [23:0] n3460_o;
  wire [3:0] n3462_data; // mem_rd
  assign doe = smif_doe; //(module output)
  assign dmo = smif_dmo; //(module output)
  assign ins_depth0 = n3419_o; //(module output)
  assign ins_depth1 = n3420_o; //(module output)
  assign ins_cmd = n3421_o; //(module output)
  assign ins_param0 = n3422_o; //(module output)
  assign ins_param1 = n3423_o; //(module output)
  /* generated.vhdl:2408:21  */
  assign n3419_o = n3460_o[1:0]; // extract
  /* generated.vhdl:2383:9  */
  assign n3420_o = n3460_o[3:2]; // extract
  /* generated.vhdl:2377:9  */
  assign n3421_o = n3460_o[7:4]; // extract
  /* generated.vhdl:2376:9  */
  assign n3422_o = n3460_o[15:8]; // extract
  /* generated.vhdl:2373:9  */
  assign n3423_o = n3460_o[23:16]; // extract
  /* generated.vhdl:2783:12  */
  assign cmd = n3424_o; // (signal)
  /* generated.vhdl:2784:12  */
  assign addr = cpc; // (signal)
  /* generated.vhdl:2785:12  */
  assign dso = smif_dso; // (signal)
  /* generated.vhdl:2787:16  */
  assign n3424_o = {sta, pre};
  /* generated.vhdl:2790:5  */
  serialmemorymasterif smif (
    .clk(clk),
    .rst(rst),
    .dmi(dmi),
    .cmd(cmd),
    .addr(addr),
    .doe(smif_doe),
    .dmo(smif_dmo),
    .dso(smif_dso));
  /* generated.vhdl:979:32  */
  assign n3438_o = dso[23:22]; // extract
  /* generated.vhdl:980:32  */
  assign n3440_o = dso[21:20]; // extract
  /* generated.vhdl:951:50  */
  assign n3447_o = dso[19:16]; // extract
  /* generated.vhdl:951:29  */
  assign n3450_o = 4'b1111 - n3447_o;
  /* generated.vhdl:982:23  */
  assign n3455_o = dso[15:8]; // extract
  /* generated.vhdl:983:23  */
  assign n3457_o = dso[7:0]; // extract
  /* generated.vhdl:913:14  */
  assign n3459_o = {n3457_o, n3455_o, n3462_data, n3440_o};
  assign n3460_o = {n3459_o, n3438_o};
  /* generated.vhdl:2799:21  */
  reg [3:0] n3461[15:0] ; // memory
  initial begin
    n3461[15] = 4'b0000;
    n3461[14] = 4'b0001;
    n3461[13] = 4'b0010;
    n3461[12] = 4'b0011;
    n3461[11] = 4'b0100;
    n3461[10] = 4'b0101;
    n3461[9] = 4'b0110;
    n3461[8] = 4'b0111;
    n3461[7] = 4'b1000;
    n3461[6] = 4'b1001;
    n3461[5] = 4'b1010;
    n3461[4] = 4'b0000;
    n3461[3] = 4'b0000;
    n3461[2] = 4'b0000;
    n3461[1] = 4'b0000;
    n3461[0] = 4'b0000;
    end
  assign n3462_data = n3461[n3450_o];
  /* generated.vhdl:951:29  */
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
  wire [23:0] n3234_o;
  wire [1:0] n3236_o;
  wire [1:0] n3237_o;
  wire [3:0] n3238_o;
  wire [7:0] n3239_o;
  wire [7:0] n3240_o;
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
  wire n3246_o;
  wire [7:0] n3252_o;
  wire [7:0] n3253_o;
  wire [7:0] n3254_o;
  wire [7:0] n3255_o;
  wire [1:0] n3258_o;
  wire [1:0] n3260_o;
  wire [3:0] n3262_o;
  wire n3283_o;
  wire n3286_o;
  wire n3289_o;
  wire n3292_o;
  wire n3295_o;
  wire n3298_o;
  wire n3301_o;
  wire n3304_o;
  wire n3307_o;
  wire n3310_o;
  wire n3313_o;
  wire [10:0] n3314_o;
  reg [3:0] n3316_o;
  wire [3:0] n3320_o;
  wire [7:0] n3321_o;
  wire [15:0] n3322_o;
  wire [23:0] n3323_o;
  wire [1:0] n3333_o;
  wire [1:0] n3335_o;
  wire [3:0] n3342_o;
  wire [3:0] n3345_o;
  wire [7:0] n3350_o;
  wire [7:0] n3352_o;
  wire [21:0] n3354_o;
  wire [23:0] n3355_o;
  wire [3:0] n3379_o;
  wire n3381_o;
  wire n3382_o;
  wire n3383_o;
  wire [3:0] n3386_o;
  wire n3388_o;
  wire n3389_o;
  wire n3390_o;
  wire [1:0] n3393_o;
  wire n3395_o;
  wire n3396_o;
  wire n3397_o;
  wire n3398_o;
  wire [1:0] n3400_o;
  wire n3402_o;
  wire n3403_o;
  wire n3404_o;
  wire n3405_o;
  wire [1:0] n3406_o;
  wire [7:0] n3407_o;
  wire [1:0] n3408_o;
  wire [7:0] n3409_o;
  reg n3410_q;
  wire [1:0] n3411_o;
  wire [23:0] n3412_o;
  reg [23:0] n3413_q;
  wire [3:0] n3415_data; // mem_rd
  assign flag = n3411_o; //(module output)
  assign addr_a = are0_addr; //(module output)
  assign addr_b = are1_addr; //(module output)
  assign ins_o_depth0 = n3236_o; //(module output)
  assign ins_o_depth1 = n3237_o; //(module output)
  assign ins_o_cmd = n3238_o; //(module output)
  assign ins_o_param0 = n3239_o; //(module output)
  assign ins_o_param1 = n3240_o; //(module output)
  /* generated.vhdl:4077:13  */
  assign n3234_o = {ins_i_param1, ins_i_param0, ins_i_cmd, ins_i_depth1, ins_i_depth0};
  /* generated.vhdl:4077:13  */
  assign n3236_o = n3413_q[1:0]; // extract
  assign n3237_o = n3413_q[3:2]; // extract
  assign n3238_o = n3413_q[7:4]; // extract
  assign n3239_o = n3413_q[15:8]; // extract
  assign n3240_o = n3413_q[23:16]; // extract
  /* generated.vhdl:2388:12  */
  assign rerst = n3246_o; // (signal)
  /* generated.vhdl:2388:19  */
  assign recycle = endedge_o; // (signal)
  /* generated.vhdl:2390:12  */
  assign en_0 = n3398_o; // (signal)
  /* generated.vhdl:2391:12  */
  assign i_d_0 = n3406_o; // (signal)
  /* generated.vhdl:2392:12  */
  assign i_p_0 = n3407_o; // (signal)
  /* generated.vhdl:2393:12  */
  assign o_p_0 = are0_o_p; // (signal)
  /* generated.vhdl:2395:12  */
  assign en_1 = n3405_o; // (signal)
  /* generated.vhdl:2396:12  */
  assign i_d_1 = n3408_o; // (signal)
  /* generated.vhdl:2397:12  */
  assign i_p_1 = n3409_o; // (signal)
  /* generated.vhdl:2398:12  */
  assign o_p_1 = are1_o_p; // (signal)
  /* generated.vhdl:2400:12  */
  assign endl = n3410_q; // (signal)
  /* generated.vhdl:2403:5  */
  addressresolutionengine are0 (
    .clk(clk),
    .rst(rerst),
    .en(en_0),
    .din(din_a),
    .i_d(i_d_0),
    .i_p(i_p_0),
    .addr(are0_addr),
    .o_p(are0_o_p));
  /* generated.vhdl:2414:5  */
  addressresolutionengine are1 (
    .clk(clk),
    .rst(rerst),
    .en(en_1),
    .din(din_b),
    .i_d(i_d_1),
    .i_p(i_p_1),
    .addr(are1_addr),
    .o_p(are1_o_p));
  /* generated.vhdl:2427:5  */
  edge_444d4678962b430a220e65fc651441febdde9a5b endedge (
    .clk(clk),
    .i(en),
    .o(endedge_o));
  /* generated.vhdl:2435:21  */
  assign n3246_o = rst | recycle;
  /* generated.vhdl:2449:30  */
  assign n3252_o = en_0 ? o_p_0 : n3253_o;
  /* generated.vhdl:2449:57  */
  assign n3253_o = n3234_o[15:8]; // extract
  /* generated.vhdl:2450:30  */
  assign n3254_o = en_1 ? o_p_1 : n3255_o;
  /* generated.vhdl:2450:57  */
  assign n3255_o = n3234_o[23:16]; // extract
  /* generated.vhdl:2453:42  */
  assign n3258_o = n3234_o[1:0]; // extract
  /* generated.vhdl:2454:42  */
  assign n3260_o = n3234_o[3:2]; // extract
  /* generated.vhdl:2455:31  */
  assign n3262_o = n3234_o[7:4]; // extract
  /* generated.vhdl:957:17  */
  assign n3283_o = n3262_o == 4'b0000;
  /* generated.vhdl:958:17  */
  assign n3286_o = n3262_o == 4'b0001;
  /* generated.vhdl:959:17  */
  assign n3289_o = n3262_o == 4'b0010;
  /* generated.vhdl:960:17  */
  assign n3292_o = n3262_o == 4'b0011;
  /* generated.vhdl:961:17  */
  assign n3295_o = n3262_o == 4'b0100;
  /* generated.vhdl:962:17  */
  assign n3298_o = n3262_o == 4'b0101;
  /* generated.vhdl:963:17  */
  assign n3301_o = n3262_o == 4'b0110;
  /* generated.vhdl:964:17  */
  assign n3304_o = n3262_o == 4'b0111;
  /* generated.vhdl:965:17  */
  assign n3307_o = n3262_o == 4'b1000;
  /* generated.vhdl:966:17  */
  assign n3310_o = n3262_o == 4'b1001;
  /* generated.vhdl:967:17  */
  assign n3313_o = n3262_o == 4'b1010;
  assign n3314_o = {n3313_o, n3310_o, n3307_o, n3304_o, n3301_o, n3298_o, n3295_o, n3292_o, n3289_o, n3286_o, n3283_o};
  /* generated.vhdl:956:13  */
  always @*
    case (n3314_o)
      11'b10000000000: n3316_o = 4'b1010;
      11'b01000000000: n3316_o = 4'b1001;
      11'b00100000000: n3316_o = 4'b1000;
      11'b00010000000: n3316_o = 4'b0111;
      11'b00001000000: n3316_o = 4'b0110;
      11'b00000100000: n3316_o = 4'b0101;
      11'b00000010000: n3316_o = 4'b0100;
      11'b00000001000: n3316_o = 4'b0011;
      11'b00000000100: n3316_o = 4'b0010;
      11'b00000000010: n3316_o = 4'b0001;
      11'b00000000001: n3316_o = 4'b0000;
      default: n3316_o = 4'bX;
    endcase
  /* generated.vhdl:1010:27  */
  assign n3320_o = {n3258_o, n3260_o};
  /* generated.vhdl:1010:35  */
  assign n3321_o = {n3320_o, n3316_o};
  /* generated.vhdl:1010:42  */
  assign n3322_o = {n3321_o, n3252_o};
  /* generated.vhdl:1010:50  */
  assign n3323_o = {n3322_o, n3254_o};
  /* generated.vhdl:979:32  */
  assign n3333_o = n3323_o[23:22]; // extract
  /* generated.vhdl:980:32  */
  assign n3335_o = n3323_o[21:20]; // extract
  /* generated.vhdl:951:50  */
  assign n3342_o = n3323_o[19:16]; // extract
  /* generated.vhdl:951:29  */
  assign n3345_o = 4'b1111 - n3342_o;
  /* generated.vhdl:982:23  */
  assign n3350_o = n3323_o[15:8]; // extract
  /* generated.vhdl:983:23  */
  assign n3352_o = n3323_o[7:0]; // extract
  assign n3354_o = {n3352_o, n3350_o, n3415_data, n3335_o};
  assign n3355_o = {n3354_o, n3333_o};
  /* generated.vhdl:2463:31  */
  assign n3379_o = n3413_q[7:4]; // extract
  /* generated.vhdl:2463:35  */
  assign n3381_o = n3379_o == 4'b0110;
  /* generated.vhdl:2463:41  */
  assign n3382_o = endl & n3381_o;
  /* generated.vhdl:2463:20  */
  assign n3383_o = n3382_o ? 1'b1 : 1'b0;
  /* generated.vhdl:2464:31  */
  assign n3386_o = n3413_q[7:4]; // extract
  /* generated.vhdl:2464:35  */
  assign n3388_o = n3386_o == 4'b0000;
  /* generated.vhdl:2464:41  */
  assign n3389_o = endl & n3388_o;
  /* generated.vhdl:2464:20  */
  assign n3390_o = n3389_o ? 1'b1 : 1'b0;
  /* generated.vhdl:2466:28  */
  assign n3393_o = n3234_o[1:0]; // extract
  /* generated.vhdl:2466:35  */
  assign n3395_o = n3393_o == 2'b00;
  /* generated.vhdl:2466:43  */
  assign n3396_o = |(n3411_o);
  /* generated.vhdl:2466:39  */
  assign n3397_o = n3395_o | n3396_o;
  /* generated.vhdl:2466:17  */
  assign n3398_o = n3397_o ? 1'b0 : en;
  /* generated.vhdl:2467:28  */
  assign n3400_o = n3234_o[3:2]; // extract
  /* generated.vhdl:2467:35  */
  assign n3402_o = n3400_o == 2'b00;
  /* generated.vhdl:2467:43  */
  assign n3403_o = |(n3411_o);
  /* generated.vhdl:2467:39  */
  assign n3404_o = n3402_o | n3403_o;
  /* generated.vhdl:2467:17  */
  assign n3405_o = n3404_o ? 1'b0 : en;
  /* generated.vhdl:2469:20  */
  assign n3406_o = n3234_o[1:0]; // extract
  /* generated.vhdl:2470:20  */
  assign n3407_o = n3234_o[15:8]; // extract
  /* generated.vhdl:2472:20  */
  assign n3408_o = n3234_o[3:2]; // extract
  /* generated.vhdl:2473:20  */
  assign n3409_o = n3234_o[23:16]; // extract
  /* generated.vhdl:2445:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3410_q <= 1'b0;
    else
      n3410_q <= en;
  /* generated.vhdl:2442:9  */
  assign n3411_o = {n3383_o, n3390_o};
  /* generated.vhdl:2445:9  */
  assign n3412_o = en ? n3355_o : n3413_q;
  /* generated.vhdl:2445:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3413_q <= 24'b000000000000000000000000;
    else
      n3413_q <= n3412_o;
  /* generated.vhdl:2434:20  */
  reg [3:0] n3414[15:0] ; // memory
  initial begin
    n3414[15] = 4'b0000;
    n3414[14] = 4'b0001;
    n3414[13] = 4'b0010;
    n3414[12] = 4'b0011;
    n3414[11] = 4'b0100;
    n3414[10] = 4'b0101;
    n3414[9] = 4'b0110;
    n3414[8] = 4'b0111;
    n3414[7] = 4'b1000;
    n3414[6] = 4'b1001;
    n3414[5] = 4'b1010;
    n3414[4] = 4'b0000;
    n3414[3] = 4'b0000;
    n3414[2] = 4'b0000;
    n3414[1] = 4'b0000;
    n3414[0] = 4'b0000;
    end
  assign n3415_data = n3414[n3345_o];
  /* generated.vhdl:951:29  */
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
  wire n2883_o;
  wire [1:0] n2885_o;
  wire n2888_o;
  wire n2890_o;
  wire n2892_o;
  wire [3:0] n2893_o;
  reg [1:0] n2897_o;
  wire n2901_o;
  wire n2903_o;
  wire [7:0] n2904_o;
  wire n2906_o;
  wire [7:0] n2907_o;
  wire n2909_o;
  wire [7:0] n2910_o;
  wire n2912_o;
  wire [7:0] n2913_o;
  wire n2915_o;
  wire [7:0] n2916_o;
  wire [7:0] n2917_o;
  wire n2919_o;
  wire [7:0] n2920_o;
  wire [7:0] n2921_o;
  wire n2923_o;
  wire [7:0] n2924_o;
  wire [7:0] n2925_o;
  wire n2927_o;
  wire [7:0] n2928_o;
  wire n2930_o;
  wire [7:0] n2931_o;
  wire [7:0] n2932_o;
  wire n2934_o;
  wire [2:0] n2935_o;
  wire [30:0] n2936_o;
  wire [7:0] n2937_o;
  wire n2939_o;
  wire [2:0] n2940_o;
  wire [30:0] n2941_o;
  wire [7:0] n2942_o;
  wire n2944_o;
  wire [2:0] n2945_o;
  wire [30:0] n2946_o;
  wire n2949_o;
  wire [2:0] n2950_o;
  wire [30:0] n2951_o;
  wire n2954_o;
  wire [2:0] n2955_o;
  wire [30:0] n2956_o;
  wire [7:0] n2957_o;
  wire n2959_o;
  wire n2960_o;
  wire [7:0] n2962_o;
  wire n2964_o;
  wire n2965_o;
  wire [7:0] n2967_o;
  wire n2969_o;
  wire n2970_o;
  wire [7:0] n2972_o;
  wire n2974_o;
  wire n2975_o;
  wire n2976_o;
  wire [7:0] n2978_o;
  wire n2980_o;
  wire n2981_o;
  wire n2982_o;
  wire [7:0] n2984_o;
  wire n2986_o;
  wire n2987_o;
  wire n2988_o;
  wire [7:0] n2990_o;
  wire n2992_o;
  wire n2993_o;
  wire n2994_o;
  wire n2995_o;
  wire n2996_o;
  wire n2997_o;
  wire n2998_o;
  wire n2999_o;
  wire n3000_o;
  wire [7:0] n3003_o;
  wire [7:0] n3005_o;
  wire [7:0] n3007_o;
  wire [7:0] n3009_o;
  wire [7:0] n3011_o;
  wire [7:0] n3013_o;
  wire [7:0] n3015_o;
  wire [7:0] n3017_o;
  wire n3019_o;
  wire n3020_o;
  wire n3021_o;
  wire n3022_o;
  wire n3023_o;
  wire n3024_o;
  wire n3025_o;
  wire n3026_o;
  wire n3027_o;
  wire [7:0] n3030_o;
  wire [7:0] n3032_o;
  wire [7:0] n3034_o;
  wire [7:0] n3036_o;
  wire [7:0] n3038_o;
  wire [7:0] n3040_o;
  wire [7:0] n3042_o;
  wire [7:0] n3044_o;
  wire n3046_o;
  wire n3047_o;
  wire [7:0] n3049_o;
  wire n3050_o;
  wire [7:0] n3052_o;
  wire [7:0] n3053_o;
  wire n3054_o;
  wire [7:0] n3056_o;
  wire [7:0] n3057_o;
  wire n3058_o;
  wire [7:0] n3060_o;
  wire [7:0] n3061_o;
  wire n3062_o;
  wire [7:0] n3064_o;
  wire [7:0] n3065_o;
  wire n3066_o;
  wire [7:0] n3068_o;
  wire [7:0] n3069_o;
  wire n3070_o;
  wire [7:0] n3072_o;
  wire [7:0] n3073_o;
  wire n3074_o;
  wire [7:0] n3076_o;
  wire [7:0] n3077_o;
  wire n3079_o;
  wire n3080_o;
  wire n3081_o;
  wire [1:0] n3082_o;
  wire n3083_o;
  wire [2:0] n3084_o;
  wire n3085_o;
  wire [3:0] n3086_o;
  wire n3087_o;
  wire [4:0] n3088_o;
  wire n3089_o;
  wire [5:0] n3090_o;
  wire n3091_o;
  wire [6:0] n3092_o;
  wire n3093_o;
  wire [7:0] n3094_o;
  wire n3096_o;
  wire [3:0] n3097_o;
  wire [3:0] n3098_o;
  wire [7:0] n3099_o;
  wire n3101_o;
  wire n3102_o;
  wire n3103_o;
  wire n3104_o;
  wire n3105_o;
  wire n3106_o;
  wire n3107_o;
  wire n3108_o;
  wire n3109_o;
  wire [3:0] n3110_o;
  wire [3:0] n3111_o;
  wire [7:0] n3112_o;
  wire n3114_o;
  wire n3115_o;
  wire n3116_o;
  wire n3117_o;
  wire n3118_o;
  wire n3119_o;
  wire n3120_o;
  wire n3121_o;
  wire n3122_o;
  wire n3123_o;
  wire n3124_o;
  wire n3125_o;
  wire n3126_o;
  wire n3127_o;
  wire n3128_o;
  wire n3129_o;
  wire n3130_o;
  wire n3131_o;
  wire n3132_o;
  wire n3133_o;
  wire n3134_o;
  wire n3135_o;
  wire [7:0] n3138_o;
  wire [7:0] n3140_o;
  wire [7:0] n3142_o;
  wire [7:0] n3144_o;
  wire [7:0] n3146_o;
  wire [7:0] n3148_o;
  wire [7:0] n3150_o;
  wire n3152_o;
  wire n3153_o;
  wire [7:0] n3155_o;
  wire n3157_o;
  wire n3158_o;
  wire [7:0] n3160_o;
  wire n3162_o;
  wire n3163_o;
  wire [7:0] n3165_o;
  wire n3167_o;
  wire n3168_o;
  wire [7:0] n3170_o;
  wire n3172_o;
  wire n3173_o;
  wire [7:0] n3175_o;
  wire n3177_o;
  wire n3178_o;
  wire [7:0] n3180_o;
  wire n3182_o;
  wire n3183_o;
  wire [7:0] n3185_o;
  wire n3187_o;
  wire n3188_o;
  wire [7:0] n3190_o;
  wire n3192_o;
  wire [34:0] n3193_o;
  reg [7:0] n3194_o;
  wire n3196_o;
  wire n3198_o;
  wire [3:0] n3199_o;
  reg n3202_o;
  reg [7:0] n3205_o;
  reg [7:0] n3208_o;
  reg [7:0] n3210_o;
  reg [7:0] n3212_o;
  reg [7:0] n3214_o;
  reg [1:0] n3216_q;
  reg [7:0] n3217_q;
  reg [7:0] n3218_q;
  reg [7:0] n3219_q;
  reg [7:0] n3220_q;
  wire [7:0] n3221_o;
  wire [2:0] n3223_o;
  wire [7:0] n3224_o;
  wire [7:0] n3225_o;
  wire [7:0] n3226_o;
  wire [2:0] n3228_o;
  wire [7:0] n3229_o;
  wire [7:0] n3230_o;
  assign mmsu = n3202_o; //(module output)
  assign mmmq = n3205_o; //(module output)
  /* generated.vhdl:4066:16  */
  assign s = n3216_q; // (signal)
  /* generated.vhdl:4066:19  */
  assign sn = n2897_o; // (signal)
  /* generated.vhdl:4069:16  */
  assign q = n3208_o; // (signal)
  /* generated.vhdl:4069:19  */
  assign qff = n3217_q; // (signal)
  /* generated.vhdl:4070:16  */
  assign x = n3210_o; // (signal)
  /* generated.vhdl:4070:19  */
  assign xff = n3218_q; // (signal)
  /* generated.vhdl:4071:16  */
  assign a = n3212_o; // (signal)
  /* generated.vhdl:4071:19  */
  assign aff = n3219_q; // (signal)
  /* generated.vhdl:4072:16  */
  assign b = n3214_o; // (signal)
  /* generated.vhdl:4072:19  */
  assign bff = n3220_q; // (signal)
  /* generated.vhdl:4097:17  */
  assign n2883_o = s == 2'b00;
  /* generated.vhdl:4098:38  */
  assign n2885_o = mmmu ? 2'b10 : 2'b01;
  /* generated.vhdl:4098:17  */
  assign n2888_o = s == 2'b01;
  /* generated.vhdl:4099:17  */
  assign n2890_o = s == 2'b10;
  /* generated.vhdl:4100:17  */
  assign n2892_o = s == 2'b11;
  /* generated.vhdl:3622:17  */
  assign n2893_o = {n2892_o, n2890_o, n2888_o, n2883_o};
  /* generated.vhdl:4096:13  */
  always @*
    case (n2893_o)
      4'b1000: n2897_o = 2'b00;
      4'b0100: n2897_o = 2'b11;
      4'b0010: n2897_o = n2885_o;
      4'b0001: n2897_o = 2'b01;
      default: n2897_o = s;
    endcase
  /* generated.vhdl:4117:17  */
  assign n2901_o = s == 2'b00;
  /* generated.vhdl:4122:17  */
  assign n2903_o = s == 2'b01;
  /* generated.vhdl:4130:48  */
  assign n2904_o = aff & bff;
  /* generated.vhdl:4130:25  */
  assign n2906_o = xff == 8'b00000000;
  /* generated.vhdl:4131:48  */
  assign n2907_o = aff | bff;
  /* generated.vhdl:4131:25  */
  assign n2909_o = xff == 8'b00000001;
  /* generated.vhdl:4132:48  */
  assign n2910_o = aff ^ bff;
  /* generated.vhdl:4132:25  */
  assign n2912_o = xff == 8'b00000010;
  /* generated.vhdl:4133:44  */
  assign n2913_o = ~aff;
  /* generated.vhdl:4133:25  */
  assign n2915_o = xff == 8'b00000011;
  /* generated.vhdl:4134:53  */
  assign n2916_o = aff & bff;
  /* generated.vhdl:4134:44  */
  assign n2917_o = ~n2916_o;
  /* generated.vhdl:4134:25  */
  assign n2919_o = xff == 8'b00000100;
  /* generated.vhdl:4135:53  */
  assign n2920_o = aff | bff;
  /* generated.vhdl:4135:44  */
  assign n2921_o = ~n2920_o;
  /* generated.vhdl:4135:25  */
  assign n2923_o = xff == 8'b00000101;
  /* generated.vhdl:4136:53  */
  assign n2924_o = aff ^ bff;
  /* generated.vhdl:4136:44  */
  assign n2925_o = ~n2924_o;
  /* generated.vhdl:4136:25  */
  assign n2927_o = xff == 8'b00000110;
  /* generated.vhdl:4137:44  */
  assign n2928_o = ~bff;
  /* generated.vhdl:4137:25  */
  assign n2930_o = xff == 8'b00000111;
  /* generated.vhdl:4138:52  */
  assign n2931_o = ~bff;
  /* generated.vhdl:4138:48  */
  assign n2932_o = aff & n2931_o;
  /* generated.vhdl:4138:25  */
  assign n2934_o = xff == 8'b00001000;
  /* generated.vhdl:4143:82  */
  assign n2935_o = bff[2:0]; // extract
  /* generated.vhdl:4143:59  */
  assign n2936_o = {28'b0, n2935_o};  //  uext
  /* generated.vhdl:4143:33  */
  assign n2937_o = aff << n2936_o;
  /* generated.vhdl:4141:25  */
  assign n2939_o = xff == 8'b00001001;
  /* generated.vhdl:4147:83  */
  assign n2940_o = bff[2:0]; // extract
  /* generated.vhdl:4147:60  */
  assign n2941_o = {28'b0, n2940_o};  //  uext
  /* generated.vhdl:4147:33  */
  assign n2942_o = aff >> n2941_o;
  /* generated.vhdl:4145:25  */
  assign n2944_o = xff == 8'b00001010;
  /* generated.vhdl:4151:83  */
  assign n2945_o = bff[2:0]; // extract
  /* generated.vhdl:4151:60  */
  assign n2946_o = {28'b0, n2945_o};  //  uext
  /* generated.vhdl:4149:25  */
  assign n2949_o = xff == 8'b00001011;
  /* generated.vhdl:4155:84  */
  assign n2950_o = bff[2:0]; // extract
  /* generated.vhdl:4155:61  */
  assign n2951_o = {28'b0, n2950_o};  //  uext
  /* generated.vhdl:4153:25  */
  assign n2954_o = xff == 8'b00001100;
  /* generated.vhdl:4159:81  */
  assign n2955_o = bff[2:0]; // extract
  /* generated.vhdl:4159:58  */
  assign n2956_o = {28'b0, n2955_o};  //  uext
  /* generated.vhdl:4159:33  */
  assign n2957_o = $signed(aff) >>> n2956_o;
  /* generated.vhdl:4157:25  */
  assign n2959_o = xff == 8'b00001101;
  /* generated.vhdl:4162:57  */
  assign n2960_o = |(aff);
  /* generated.vhdl:4162:54  */
  assign n2962_o = {7'b0000000, n2960_o};
  /* generated.vhdl:4162:25  */
  assign n2964_o = xff == 8'b00001110;
  /* generated.vhdl:4163:57  */
  assign n2965_o = &(aff);
  /* generated.vhdl:4163:54  */
  assign n2967_o = {7'b0000000, n2965_o};
  /* generated.vhdl:4163:25  */
  assign n2969_o = xff == 8'b00001111;
  /* generated.vhdl:4164:57  */
  assign n2970_o = ^(aff);
  /* generated.vhdl:4164:54  */
  assign n2972_o = {7'b0000000, n2970_o};
  /* generated.vhdl:4164:25  */
  assign n2974_o = xff == 8'b00010000;
  /* generated.vhdl:4165:62  */
  assign n2975_o = |(aff);
  /* generated.vhdl:4165:57  */
  assign n2976_o = ~n2975_o;
  /* generated.vhdl:4165:54  */
  assign n2978_o = {7'b0000000, n2976_o};
  /* generated.vhdl:4165:25  */
  assign n2980_o = xff == 8'b00010001;
  /* generated.vhdl:4166:62  */
  assign n2981_o = &(aff);
  /* generated.vhdl:4166:57  */
  assign n2982_o = ~n2981_o;
  /* generated.vhdl:4166:54  */
  assign n2984_o = {7'b0000000, n2982_o};
  /* generated.vhdl:4166:25  */
  assign n2986_o = xff == 8'b00010010;
  /* generated.vhdl:4167:62  */
  assign n2987_o = ^(aff);
  /* generated.vhdl:4167:57  */
  assign n2988_o = ~n2987_o;
  /* generated.vhdl:4167:54  */
  assign n2990_o = {7'b0000000, n2988_o};
  /* generated.vhdl:4167:25  */
  assign n2992_o = xff == 8'b00010011;
  /* generated.vhdl:4171:35  */
  assign n2993_o = aff[7]; // extract
  /* generated.vhdl:4172:38  */
  assign n2994_o = aff[6]; // extract
  /* generated.vhdl:4173:38  */
  assign n2995_o = aff[5]; // extract
  /* generated.vhdl:4174:38  */
  assign n2996_o = aff[4]; // extract
  /* generated.vhdl:4175:38  */
  assign n2997_o = aff[3]; // extract
  /* generated.vhdl:4176:38  */
  assign n2998_o = aff[2]; // extract
  /* generated.vhdl:4177:38  */
  assign n2999_o = aff[1]; // extract
  /* generated.vhdl:4178:38  */
  assign n3000_o = aff[0]; // extract
  /* generated.vhdl:4178:29  */
  assign n3003_o = n3000_o ? 8'b00000111 : 8'b00001000;
  /* generated.vhdl:4177:29  */
  assign n3005_o = n2999_o ? 8'b00000110 : n3003_o;
  /* generated.vhdl:4176:29  */
  assign n3007_o = n2998_o ? 8'b00000101 : n3005_o;
  /* generated.vhdl:4175:29  */
  assign n3009_o = n2997_o ? 8'b00000100 : n3007_o;
  /* generated.vhdl:4174:29  */
  assign n3011_o = n2996_o ? 8'b00000011 : n3009_o;
  /* generated.vhdl:4173:29  */
  assign n3013_o = n2995_o ? 8'b00000010 : n3011_o;
  /* generated.vhdl:4172:29  */
  assign n3015_o = n2994_o ? 8'b00000001 : n3013_o;
  /* generated.vhdl:4171:29  */
  assign n3017_o = n2993_o ? 8'b00000000 : n3015_o;
  /* generated.vhdl:4170:25  */
  assign n3019_o = xff == 8'b00010100;
  /* generated.vhdl:4184:35  */
  assign n3020_o = aff[0]; // extract
  /* generated.vhdl:4185:38  */
  assign n3021_o = aff[1]; // extract
  /* generated.vhdl:4186:38  */
  assign n3022_o = aff[2]; // extract
  /* generated.vhdl:4187:38  */
  assign n3023_o = aff[3]; // extract
  /* generated.vhdl:4188:38  */
  assign n3024_o = aff[4]; // extract
  /* generated.vhdl:4189:38  */
  assign n3025_o = aff[5]; // extract
  /* generated.vhdl:4190:38  */
  assign n3026_o = aff[6]; // extract
  /* generated.vhdl:4191:38  */
  assign n3027_o = aff[7]; // extract
  /* generated.vhdl:4191:29  */
  assign n3030_o = n3027_o ? 8'b00000111 : 8'b00001000;
  /* generated.vhdl:4190:29  */
  assign n3032_o = n3026_o ? 8'b00000110 : n3030_o;
  /* generated.vhdl:4189:29  */
  assign n3034_o = n3025_o ? 8'b00000101 : n3032_o;
  /* generated.vhdl:4188:29  */
  assign n3036_o = n3024_o ? 8'b00000100 : n3034_o;
  /* generated.vhdl:4187:29  */
  assign n3038_o = n3023_o ? 8'b00000011 : n3036_o;
  /* generated.vhdl:4186:29  */
  assign n3040_o = n3022_o ? 8'b00000010 : n3038_o;
  /* generated.vhdl:4185:29  */
  assign n3042_o = n3021_o ? 8'b00000001 : n3040_o;
  /* generated.vhdl:4184:29  */
  assign n3044_o = n3020_o ? 8'b00000000 : n3042_o;
  /* generated.vhdl:4183:25  */
  assign n3046_o = xff == 8'b00010101;
  /* generated.vhdl:4198:65  */
  assign n3047_o = aff[0]; // extract
  /* generated.vhdl:4198:60  */
  assign n3049_o = {7'b0000000, n3047_o};
  /* generated.vhdl:4199:65  */
  assign n3050_o = aff[1]; // extract
  /* generated.vhdl:4199:60  */
  assign n3052_o = {7'b0000000, n3050_o};
  /* generated.vhdl:4198:74  */
  assign n3053_o = n3049_o + n3052_o;
  /* generated.vhdl:4200:65  */
  assign n3054_o = aff[2]; // extract
  /* generated.vhdl:4200:60  */
  assign n3056_o = {7'b0000000, n3054_o};
  /* generated.vhdl:4199:74  */
  assign n3057_o = n3053_o + n3056_o;
  /* generated.vhdl:4201:65  */
  assign n3058_o = aff[3]; // extract
  /* generated.vhdl:4201:60  */
  assign n3060_o = {7'b0000000, n3058_o};
  /* generated.vhdl:4200:74  */
  assign n3061_o = n3057_o + n3060_o;
  /* generated.vhdl:4202:65  */
  assign n3062_o = aff[4]; // extract
  /* generated.vhdl:4202:60  */
  assign n3064_o = {7'b0000000, n3062_o};
  /* generated.vhdl:4201:74  */
  assign n3065_o = n3061_o + n3064_o;
  /* generated.vhdl:4203:65  */
  assign n3066_o = aff[5]; // extract
  /* generated.vhdl:4203:60  */
  assign n3068_o = {7'b0000000, n3066_o};
  /* generated.vhdl:4202:74  */
  assign n3069_o = n3065_o + n3068_o;
  /* generated.vhdl:4204:65  */
  assign n3070_o = aff[6]; // extract
  /* generated.vhdl:4204:60  */
  assign n3072_o = {7'b0000000, n3070_o};
  /* generated.vhdl:4203:74  */
  assign n3073_o = n3069_o + n3072_o;
  /* generated.vhdl:4205:65  */
  assign n3074_o = aff[7]; // extract
  /* generated.vhdl:4205:60  */
  assign n3076_o = {7'b0000000, n3074_o};
  /* generated.vhdl:4204:74  */
  assign n3077_o = n3073_o + n3076_o;
  /* generated.vhdl:4196:25  */
  assign n3079_o = xff == 8'b00010110;
  /* generated.vhdl:4209:37  */
  assign n3080_o = aff[0]; // extract
  /* generated.vhdl:4209:46  */
  assign n3081_o = aff[1]; // extract
  /* generated.vhdl:4209:41  */
  assign n3082_o = {n3080_o, n3081_o};
  /* generated.vhdl:4209:55  */
  assign n3083_o = aff[2]; // extract
  /* generated.vhdl:4209:50  */
  assign n3084_o = {n3082_o, n3083_o};
  /* generated.vhdl:4209:64  */
  assign n3085_o = aff[3]; // extract
  /* generated.vhdl:4209:59  */
  assign n3086_o = {n3084_o, n3085_o};
  /* generated.vhdl:4210:36  */
  assign n3087_o = aff[4]; // extract
  /* generated.vhdl:4209:68  */
  assign n3088_o = {n3086_o, n3087_o};
  /* generated.vhdl:4210:45  */
  assign n3089_o = aff[5]; // extract
  /* generated.vhdl:4210:40  */
  assign n3090_o = {n3088_o, n3089_o};
  /* generated.vhdl:4210:54  */
  assign n3091_o = aff[6]; // extract
  /* generated.vhdl:4210:49  */
  assign n3092_o = {n3090_o, n3091_o};
  /* generated.vhdl:4210:63  */
  assign n3093_o = aff[7]; // extract
  /* generated.vhdl:4210:58  */
  assign n3094_o = {n3092_o, n3093_o};
  /* generated.vhdl:4208:25  */
  assign n3096_o = xff == 8'b00010111;
  /* generated.vhdl:4214:37  */
  assign n3097_o = aff[3:0]; // extract
  /* generated.vhdl:4214:55  */
  assign n3098_o = aff[7:4]; // extract
  /* generated.vhdl:4214:50  */
  assign n3099_o = {n3097_o, n3098_o};
  /* generated.vhdl:4213:25  */
  assign n3101_o = xff == 8'b00011000;
  /* generated.vhdl:4218:48  */
  assign n3102_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3103_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3104_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3105_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3106_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3107_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3108_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3109_o = aff[7]; // extract
  assign n3110_o = {n3102_o, n3103_o, n3104_o, n3105_o};
  assign n3111_o = {n3106_o, n3107_o, n3108_o, n3109_o};
  assign n3112_o = {n3110_o, n3111_o};
  /* generated.vhdl:4217:25  */
  assign n3114_o = xff == 8'b00011001;
  /* generated.vhdl:4222:35  */
  assign n3115_o = aff[6]; // extract
  /* generated.vhdl:4222:45  */
  assign n3116_o = aff[7]; // extract
  /* generated.vhdl:4222:39  */
  assign n3117_o = n3115_o != n3116_o;
  /* generated.vhdl:4223:38  */
  assign n3118_o = aff[5]; // extract
  /* generated.vhdl:4223:48  */
  assign n3119_o = aff[7]; // extract
  /* generated.vhdl:4223:42  */
  assign n3120_o = n3118_o != n3119_o;
  /* generated.vhdl:4224:38  */
  assign n3121_o = aff[4]; // extract
  /* generated.vhdl:4224:48  */
  assign n3122_o = aff[7]; // extract
  /* generated.vhdl:4224:42  */
  assign n3123_o = n3121_o != n3122_o;
  /* generated.vhdl:4225:38  */
  assign n3124_o = aff[3]; // extract
  /* generated.vhdl:4225:48  */
  assign n3125_o = aff[7]; // extract
  /* generated.vhdl:4225:42  */
  assign n3126_o = n3124_o != n3125_o;
  /* generated.vhdl:4226:38  */
  assign n3127_o = aff[2]; // extract
  /* generated.vhdl:4226:48  */
  assign n3128_o = aff[7]; // extract
  /* generated.vhdl:4226:42  */
  assign n3129_o = n3127_o != n3128_o;
  /* generated.vhdl:4227:38  */
  assign n3130_o = aff[1]; // extract
  /* generated.vhdl:4227:48  */
  assign n3131_o = aff[7]; // extract
  /* generated.vhdl:4227:42  */
  assign n3132_o = n3130_o != n3131_o;
  /* generated.vhdl:4228:38  */
  assign n3133_o = aff[0]; // extract
  /* generated.vhdl:4228:48  */
  assign n3134_o = aff[7]; // extract
  /* generated.vhdl:4228:42  */
  assign n3135_o = n3133_o != n3134_o;
  /* generated.vhdl:4228:29  */
  assign n3138_o = n3135_o ? 8'b00000110 : 8'b00000111;
  /* generated.vhdl:4227:29  */
  assign n3140_o = n3132_o ? 8'b00000101 : n3138_o;
  /* generated.vhdl:4226:29  */
  assign n3142_o = n3129_o ? 8'b00000100 : n3140_o;
  /* generated.vhdl:4225:29  */
  assign n3144_o = n3126_o ? 8'b00000011 : n3142_o;
  /* generated.vhdl:4224:29  */
  assign n3146_o = n3123_o ? 8'b00000010 : n3144_o;
  /* generated.vhdl:4223:29  */
  assign n3148_o = n3120_o ? 8'b00000001 : n3146_o;
  /* generated.vhdl:4222:29  */
  assign n3150_o = n3117_o ? 8'b00000000 : n3148_o;
  /* generated.vhdl:4221:25  */
  assign n3152_o = xff == 8'b00011010;
  /* generated.vhdl:4234:46  */
  assign n3153_o = $unsigned(aff) < $unsigned(bff);
  /* generated.vhdl:4234:29  */
  assign n3155_o = n3153_o ? 8'b00000001 : qff;
  /* generated.vhdl:4233:25  */
  assign n3157_o = xff == 8'b00011011;
  /* generated.vhdl:4237:46  */
  assign n3158_o = $unsigned(aff) > $unsigned(bff);
  /* generated.vhdl:4237:29  */
  assign n3160_o = n3158_o ? 8'b00000001 : qff;
  /* generated.vhdl:4236:25  */
  assign n3162_o = xff == 8'b00011100;
  /* generated.vhdl:4240:46  */
  assign n3163_o = $unsigned(aff) <= $unsigned(bff);
  /* generated.vhdl:4240:29  */
  assign n3165_o = n3163_o ? 8'b00000001 : qff;
  /* generated.vhdl:4239:25  */
  assign n3167_o = xff == 8'b00011101;
  /* generated.vhdl:4243:46  */
  assign n3168_o = $unsigned(aff) >= $unsigned(bff);
  /* generated.vhdl:4243:29  */
  assign n3170_o = n3168_o ? 8'b00000001 : qff;
  /* generated.vhdl:4242:25  */
  assign n3172_o = xff == 8'b00011110;
  /* generated.vhdl:4247:44  */
  assign n3173_o = $signed(aff) < $signed(bff);
  /* generated.vhdl:4247:29  */
  assign n3175_o = n3173_o ? 8'b00000001 : qff;
  /* generated.vhdl:4246:25  */
  assign n3177_o = xff == 8'b00011111;
  /* generated.vhdl:4250:44  */
  assign n3178_o = $signed(aff) > $signed(bff);
  /* generated.vhdl:4250:29  */
  assign n3180_o = n3178_o ? 8'b00000001 : qff;
  /* generated.vhdl:4249:25  */
  assign n3182_o = xff == 8'b00100000;
  /* generated.vhdl:4253:44  */
  assign n3183_o = $signed(aff) <= $signed(bff);
  /* generated.vhdl:4253:29  */
  assign n3185_o = n3183_o ? 8'b00000001 : qff;
  /* generated.vhdl:4252:25  */
  assign n3187_o = xff == 8'b00100001;
  /* generated.vhdl:4256:44  */
  assign n3188_o = $signed(aff) >= $signed(bff);
  /* generated.vhdl:4256:29  */
  assign n3190_o = n3188_o ? 8'b00000001 : qff;
  /* generated.vhdl:4255:25  */
  assign n3192_o = xff == 8'b00100010;
  assign n3193_o = {n3192_o, n3187_o, n3182_o, n3177_o, n3172_o, n3167_o, n3162_o, n3157_o, n3152_o, n3114_o, n3101_o, n3096_o, n3079_o, n3046_o, n3019_o, n2992_o, n2986_o, n2980_o, n2974_o, n2969_o, n2964_o, n2959_o, n2954_o, n2949_o, n2944_o, n2939_o, n2934_o, n2930_o, n2927_o, n2923_o, n2919_o, n2915_o, n2912_o, n2909_o, n2906_o};
  /* generated.vhdl:4127:21  */
  always @*
    case (n3193_o)
      35'b10000000000000000000000000000000000: n3194_o = n3190_o;
      35'b01000000000000000000000000000000000: n3194_o = n3185_o;
      35'b00100000000000000000000000000000000: n3194_o = n3180_o;
      35'b00010000000000000000000000000000000: n3194_o = n3175_o;
      35'b00001000000000000000000000000000000: n3194_o = n3170_o;
      35'b00000100000000000000000000000000000: n3194_o = n3165_o;
      35'b00000010000000000000000000000000000: n3194_o = n3160_o;
      35'b00000001000000000000000000000000000: n3194_o = n3155_o;
      35'b00000000100000000000000000000000000: n3194_o = n3150_o;
      35'b00000000010000000000000000000000000: n3194_o = n3112_o;
      35'b00000000001000000000000000000000000: n3194_o = n3099_o;
      35'b00000000000100000000000000000000000: n3194_o = n3094_o;
      35'b00000000000010000000000000000000000: n3194_o = n3077_o;
      35'b00000000000001000000000000000000000: n3194_o = n3044_o;
      35'b00000000000000100000000000000000000: n3194_o = n3017_o;
      35'b00000000000000010000000000000000000: n3194_o = n2990_o;
      35'b00000000000000001000000000000000000: n3194_o = n2984_o;
      35'b00000000000000000100000000000000000: n3194_o = n2978_o;
      35'b00000000000000000010000000000000000: n3194_o = n2972_o;
      35'b00000000000000000001000000000000000: n3194_o = n2967_o;
      35'b00000000000000000000100000000000000: n3194_o = n2962_o;
      35'b00000000000000000000010000000000000: n3194_o = n2957_o;
      35'b00000000000000000000001000000000000: n3194_o = n3230_o;
      35'b00000000000000000000000100000000000: n3194_o = n3225_o;
      35'b00000000000000000000000010000000000: n3194_o = n2942_o;
      35'b00000000000000000000000001000000000: n3194_o = n2937_o;
      35'b00000000000000000000000000100000000: n3194_o = n2932_o;
      35'b00000000000000000000000000010000000: n3194_o = n2928_o;
      35'b00000000000000000000000000001000000: n3194_o = n2925_o;
      35'b00000000000000000000000000000100000: n3194_o = n2921_o;
      35'b00000000000000000000000000000010000: n3194_o = n2917_o;
      35'b00000000000000000000000000000001000: n3194_o = n2913_o;
      35'b00000000000000000000000000000000100: n3194_o = n2910_o;
      35'b00000000000000000000000000000000010: n3194_o = n2907_o;
      35'b00000000000000000000000000000000001: n3194_o = n2904_o;
      default: n3194_o = qff;
    endcase
  /* generated.vhdl:4126:17  */
  assign n3196_o = s == 2'b10;
  /* generated.vhdl:4260:17  */
  assign n3198_o = s == 2'b11;
  assign n3199_o = {n3198_o, n3196_o, n2903_o, n2901_o};
  /* generated.vhdl:4116:13  */
  always @*
    case (n3199_o)
      4'b1000: n3202_o = 1'b1;
      4'b0100: n3202_o = 1'b0;
      4'b0010: n3202_o = 1'b0;
      4'b0001: n3202_o = 1'b0;
      default: n3202_o = 1'b0;
    endcase
  /* generated.vhdl:4116:13  */
  always @*
    case (n3199_o)
      4'b1000: n3205_o = qff;
      4'b0100: n3205_o = 8'b00000000;
      4'b0010: n3205_o = 8'b00000000;
      4'b0001: n3205_o = 8'b00000000;
      default: n3205_o = 8'b00000000;
    endcase
  /* generated.vhdl:4116:13  */
  always @*
    case (n3199_o)
      4'b1000: n3208_o = qff;
      4'b0100: n3208_o = n3194_o;
      4'b0010: n3208_o = qff;
      4'b0001: n3208_o = 8'b00000000;
      default: n3208_o = qff;
    endcase
  /* generated.vhdl:4116:13  */
  always @*
    case (n3199_o)
      4'b1000: n3210_o = xff;
      4'b0100: n3210_o = xff;
      4'b0010: n3210_o = mmmx;
      4'b0001: n3210_o = 8'b00000000;
      default: n3210_o = xff;
    endcase
  /* generated.vhdl:4116:13  */
  always @*
    case (n3199_o)
      4'b1000: n3212_o = aff;
      4'b0100: n3212_o = aff;
      4'b0010: n3212_o = mmma;
      4'b0001: n3212_o = 8'b00000000;
      default: n3212_o = aff;
    endcase
  /* generated.vhdl:4116:13  */
  always @*
    case (n3199_o)
      4'b1000: n3214_o = bff;
      4'b0100: n3214_o = bff;
      4'b0010: n3214_o = mmmb;
      4'b0001: n3214_o = 8'b00000000;
      default: n3214_o = bff;
    endcase
  /* generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3216_q <= 2'b00;
    else
      n3216_q <= sn;
  /* generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3217_q <= 8'b00000000;
    else
      n3217_q <= q;
  /* generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3218_q <= 8'b00000000;
    else
      n3218_q <= x;
  /* generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3219_q <= 8'b00000000;
    else
      n3219_q <= a;
  /* generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3220_q <= 8'b00000000;
    else
      n3220_q <= b;
  /* generated.vhdl:4151:33  */
  assign n3221_o = aff << n2946_o;
  /* generated.vhdl:4151:33  */
  assign n3223_o = 3'b000 - n2945_o;
  /* generated.vhdl:4151:33  */
  assign n3224_o = aff >> n3223_o;
  /* generated.vhdl:4151:33  */
  assign n3225_o = n3221_o | n3224_o;
  /* generated.vhdl:4155:33  */
  assign n3226_o = aff >> n2951_o;
  /* generated.vhdl:4155:33  */
  assign n3228_o = 3'b000 - n2950_o;
  /* generated.vhdl:4155:33  */
  assign n3229_o = aff << n3228_o;
  /* generated.vhdl:4155:33  */
  assign n3230_o = n3226_o | n3229_o;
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
  wire n1521_o;
  wire [4:0] n1524_o;
  wire [7:0] n1528_o;
  wire [4:0] n1532_o;
  wire [4:0] n1537_o;
  wire n1554_o;
  wire [7:0] n1555_o;
  wire n1559_o;
  wire [30:0] n1560_o;
  wire [31:0] n1561_o;
  wire n1563_o;
  wire n1564_o;
  wire n1567_o;
  wire n1584_o;
  wire [7:0] n1585_o;
  wire n1589_o;
  wire [30:0] n1590_o;
  wire [31:0] n1591_o;
  wire n1593_o;
  wire n1594_o;
  wire n1597_o;
  wire n1614_o;
  wire [7:0] n1615_o;
  wire n1619_o;
  wire [30:0] n1620_o;
  wire [31:0] n1621_o;
  wire n1623_o;
  wire n1624_o;
  wire n1627_o;
  wire n1644_o;
  wire [7:0] n1645_o;
  wire n1649_o;
  wire [30:0] n1650_o;
  wire [31:0] n1651_o;
  wire n1653_o;
  wire n1654_o;
  wire n1657_o;
  wire n1674_o;
  wire [7:0] n1675_o;
  wire n1679_o;
  wire [30:0] n1680_o;
  wire [31:0] n1681_o;
  wire n1683_o;
  wire n1684_o;
  wire n1687_o;
  wire n1704_o;
  wire [7:0] n1705_o;
  wire n1709_o;
  wire [30:0] n1710_o;
  wire [31:0] n1711_o;
  wire n1713_o;
  wire n1714_o;
  wire n1717_o;
  wire n1734_o;
  wire [30:0] n1735_o;
  wire [31:0] n1736_o;
  wire n1738_o;
  wire n1739_o;
  wire n1744_o;
  wire n1763_o;
  wire [7:0] n1764_o;
  wire n1768_o;
  wire [30:0] n1769_o;
  wire [31:0] n1770_o;
  wire n1772_o;
  wire n1773_o;
  wire n1776_o;
  wire n1793_o;
  wire [30:0] n1794_o;
  wire [31:0] n1795_o;
  wire n1797_o;
  wire n1798_o;
  wire n1803_o;
  wire n1822_o;
  wire [30:0] n1823_o;
  wire [31:0] n1824_o;
  wire n1826_o;
  wire n1827_o;
  wire n1832_o;
  wire n1851_o;
  wire [30:0] n1852_o;
  wire [31:0] n1853_o;
  wire n1855_o;
  wire n1856_o;
  wire n1861_o;
  wire n1880_o;
  wire [30:0] n1881_o;
  wire [31:0] n1882_o;
  wire n1884_o;
  wire n1885_o;
  wire n1890_o;
  wire n1909_o;
  wire [30:0] n1910_o;
  wire [31:0] n1911_o;
  wire n1913_o;
  wire n1914_o;
  wire n1919_o;
  wire n1938_o;
  wire [30:0] n1939_o;
  wire [31:0] n1940_o;
  wire n1942_o;
  wire n1943_o;
  wire n1948_o;
  wire n1967_o;
  wire [30:0] n1968_o;
  wire [31:0] n1969_o;
  wire n1971_o;
  wire n1972_o;
  wire n1977_o;
  wire n1996_o;
  wire [30:0] n1997_o;
  wire [31:0] n1998_o;
  wire n2000_o;
  wire n2001_o;
  wire n2006_o;
  wire n2025_o;
  wire [30:0] n2026_o;
  wire [31:0] n2027_o;
  wire n2029_o;
  wire n2030_o;
  wire n2035_o;
  wire n2054_o;
  wire [30:0] n2055_o;
  wire [31:0] n2056_o;
  wire n2058_o;
  wire n2059_o;
  wire n2064_o;
  wire n2083_o;
  wire [7:0] n2084_o;
  wire n2088_o;
  wire [30:0] n2089_o;
  wire [31:0] n2090_o;
  wire n2092_o;
  wire n2093_o;
  wire n2096_o;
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
  wire [30:0] n2172_o;
  wire [31:0] n2173_o;
  wire n2175_o;
  wire n2176_o;
  wire n2181_o;
  wire n2200_o;
  wire [7:0] n2201_o;
  wire n2205_o;
  wire [30:0] n2206_o;
  wire [31:0] n2207_o;
  wire n2209_o;
  wire n2210_o;
  wire n2213_o;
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
  wire [30:0] n2289_o;
  wire [31:0] n2290_o;
  wire n2292_o;
  wire n2293_o;
  wire n2298_o;
  wire n2317_o;
  wire [30:0] n2318_o;
  wire [31:0] n2319_o;
  wire n2321_o;
  wire n2322_o;
  wire n2327_o;
  wire n2346_o;
  wire [7:0] n2347_o;
  wire n2351_o;
  wire [30:0] n2352_o;
  wire [31:0] n2353_o;
  wire n2355_o;
  wire n2356_o;
  wire n2359_o;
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
  wire [7:0] n2487_o;
  wire [7:0] n2488_o;
  reg [7:0] n2489_q;
  wire [7:0] n2490_o;
  wire [7:0] n2491_o;
  reg [7:0] n2492_q;
  wire [7:0] n2493_o;
  wire [7:0] n2494_o;
  reg [7:0] n2495_q;
  wire [7:0] n2496_o;
  wire [7:0] n2497_o;
  reg [7:0] n2498_q;
  wire [7:0] n2499_o;
  wire [7:0] n2500_o;
  reg [7:0] n2501_q;
  wire [7:0] n2502_o;
  wire [7:0] n2503_o;
  reg [7:0] n2504_q;
  wire [7:0] n2505_o;
  wire [7:0] n2506_o;
  reg [7:0] n2507_q;
  wire [7:0] n2508_o;
  wire [7:0] n2509_o;
  reg [7:0] n2510_q;
  wire [7:0] n2511_o;
  wire [7:0] n2512_o;
  reg [7:0] n2513_q;
  wire [7:0] n2514_o;
  wire [7:0] n2515_o;
  reg [7:0] n2516_q;
  wire [7:0] n2517_o;
  wire [7:0] n2518_o;
  reg [7:0] n2519_q;
  wire [7:0] n2520_o;
  wire [7:0] n2521_o;
  reg [7:0] n2522_q;
  wire [7:0] n2523_o;
  wire [7:0] n2524_o;
  reg [7:0] n2525_q;
  wire [7:0] n2526_o;
  wire [7:0] n2527_o;
  reg [7:0] n2528_q;
  wire [7:0] n2529_o;
  wire [7:0] n2530_o;
  reg [7:0] n2531_q;
  wire [7:0] n2532_o;
  wire [7:0] n2533_o;
  reg [7:0] n2534_q;
  wire [7:0] n2535_o;
  wire [7:0] n2536_o;
  reg [7:0] n2537_q;
  wire [7:0] n2538_o;
  wire [7:0] n2539_o;
  reg [7:0] n2540_q;
  wire [7:0] n2541_o;
  wire [7:0] n2542_o;
  reg [7:0] n2543_q;
  wire [7:0] n2544_o;
  wire [7:0] n2545_o;
  reg [7:0] n2546_q;
  wire [7:0] n2547_o;
  wire [7:0] n2548_o;
  reg [7:0] n2549_q;
  wire [7:0] n2550_o;
  wire [7:0] n2551_o;
  reg [7:0] n2552_q;
  wire [7:0] n2553_o;
  wire [7:0] n2554_o;
  reg [7:0] n2555_q;
  wire [7:0] n2556_o;
  wire [7:0] n2557_o;
  reg [7:0] n2558_q;
  wire [7:0] n2559_o;
  wire [7:0] n2560_o;
  reg [7:0] n2561_q;
  wire [7:0] n2562_o;
  wire [7:0] n2563_o;
  reg [7:0] n2564_q;
  wire [7:0] n2565_o;
  wire [7:0] n2566_o;
  reg [7:0] n2567_q;
  wire [7:0] n2568_o;
  wire [7:0] n2569_o;
  reg [7:0] n2570_q;
  wire [7:0] n2571_o;
  wire [7:0] n2572_o;
  reg [7:0] n2573_q;
  wire [7:0] n2574_o;
  wire [7:0] n2575_o;
  reg [7:0] n2576_q;
  wire [7:0] n2577_o;
  wire [7:0] n2578_o;
  reg [7:0] n2579_q;
  wire [7:0] n2580_o;
  wire [7:0] n2581_o;
  reg [7:0] n2582_q;
  wire [255:0] n2583_o;
  reg [7:0] n2584_q;
  wire [7:0] n2585_o;
  wire [7:0] n2586_o;
  reg [7:0] n2587_q;
  reg [7:0] n2588_q;
  wire [7:0] n2589_o;
  wire [7:0] n2590_o;
  reg [7:0] n2591_q;
  wire [7:0] n2592_o;
  wire [7:0] n2593_o;
  reg [7:0] n2594_q;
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
  reg [7:0] n2608_q;
  wire [7:0] n2609_o;
  wire [7:0] n2610_o;
  reg [7:0] n2611_q;
  wire [7:0] n2612_o;
  wire [7:0] n2613_o;
  reg [7:0] n2614_q;
  wire [7:0] n2615_o;
  wire [7:0] n2616_o;
  reg [7:0] n2617_q;
  reg [7:0] n2618_q;
  wire [7:0] n2619_o;
  wire [7:0] n2620_o;
  reg [7:0] n2621_q;
  wire [7:0] n2622_o;
  wire [7:0] n2623_o;
  reg [7:0] n2624_q;
  wire [7:0] n2625_o;
  wire [7:0] n2626_o;
  reg [7:0] n2627_q;
  wire [7:0] n2628_o;
  wire [7:0] n2629_o;
  reg [7:0] n2630_q;
  wire [7:0] n2631_o;
  wire [7:0] n2632_o;
  reg [7:0] n2633_q;
  wire [7:0] n2634_o;
  wire [7:0] n2635_o;
  reg [7:0] n2636_q;
  wire [7:0] n2637_o;
  wire [7:0] n2638_o;
  reg [7:0] n2639_q;
  wire [7:0] n2640_o;
  wire [7:0] n2641_o;
  reg [7:0] n2642_q;
  wire [7:0] n2643_o;
  wire [7:0] n2644_o;
  reg [7:0] n2645_q;
  wire [7:0] n2646_o;
  wire [7:0] n2647_o;
  reg [7:0] n2648_q;
  reg [7:0] n2649_q;
  wire [7:0] n2650_o;
  wire [7:0] n2651_o;
  reg [7:0] n2652_q;
  reg [7:0] n2653_q;
  reg [7:0] n2654_q;
  reg [7:0] n2655_q;
  reg [7:0] n2656_q;
  reg [7:0] n2657_q;
  reg [7:0] n2658_q;
  wire [255:0] n2659_o;
  reg n2660_q;
  reg n2661_q;
  reg n2662_q;
  reg n2663_q;
  reg n2664_q;
  reg n2665_q;
  reg n2666_q;
  reg n2667_q;
  reg n2668_q;
  reg n2669_q;
  reg n2670_q;
  reg n2671_q;
  reg n2672_q;
  reg n2673_q;
  reg n2674_q;
  reg n2675_q;
  reg n2676_q;
  reg n2677_q;
  reg n2678_q;
  reg n2679_q;
  reg n2680_q;
  reg n2681_q;
  reg n2682_q;
  reg n2683_q;
  reg n2684_q;
  reg n2685_q;
  reg n2686_q;
  reg n2687_q;
  reg n2688_q;
  reg n2689_q;
  reg n2690_q;
  reg n2691_q;
  wire [31:0] n2692_o;
  wire n2693_o;
  wire [7:0] n2694_o;
  reg [7:0] n2695_q;
  wire n2696_o;
  wire [7:0] n2697_o;
  reg [7:0] n2698_q;
  wire [7:0] n2699_o;
  wire [7:0] n2700_o;
  wire [7:0] n2701_o;
  wire [7:0] n2702_o;
  wire [7:0] n2703_o;
  wire [7:0] n2704_o;
  wire [7:0] n2705_o;
  wire [7:0] n2706_o;
  wire [7:0] n2707_o;
  wire [7:0] n2708_o;
  wire [7:0] n2709_o;
  wire [7:0] n2710_o;
  wire [7:0] n2711_o;
  wire [7:0] n2712_o;
  wire [7:0] n2713_o;
  wire [7:0] n2714_o;
  wire [7:0] n2715_o;
  wire [7:0] n2716_o;
  wire [7:0] n2717_o;
  wire [7:0] n2718_o;
  wire [7:0] n2719_o;
  wire [7:0] n2720_o;
  wire [7:0] n2721_o;
  wire [7:0] n2722_o;
  wire [7:0] n2723_o;
  wire [7:0] n2724_o;
  wire [7:0] n2725_o;
  wire [7:0] n2726_o;
  wire [7:0] n2727_o;
  wire [7:0] n2728_o;
  wire [7:0] n2729_o;
  wire [7:0] n2730_o;
  wire [1:0] n2731_o;
  reg [7:0] n2732_o;
  wire [1:0] n2733_o;
  reg [7:0] n2734_o;
  wire [1:0] n2735_o;
  reg [7:0] n2736_o;
  wire [1:0] n2737_o;
  reg [7:0] n2738_o;
  wire [1:0] n2739_o;
  reg [7:0] n2740_o;
  wire [1:0] n2741_o;
  reg [7:0] n2742_o;
  wire [1:0] n2743_o;
  reg [7:0] n2744_o;
  wire [1:0] n2745_o;
  reg [7:0] n2746_o;
  wire [1:0] n2747_o;
  reg [7:0] n2748_o;
  wire [1:0] n2749_o;
  reg [7:0] n2750_o;
  wire n2751_o;
  wire [7:0] n2752_o;
  wire [7:0] n2753_o;
  wire [7:0] n2754_o;
  wire [7:0] n2755_o;
  wire [7:0] n2756_o;
  wire [7:0] n2757_o;
  wire [7:0] n2758_o;
  wire [7:0] n2759_o;
  wire [7:0] n2760_o;
  wire [7:0] n2761_o;
  wire [7:0] n2762_o;
  wire [7:0] n2763_o;
  wire [7:0] n2764_o;
  wire [7:0] n2765_o;
  wire [7:0] n2766_o;
  wire [7:0] n2767_o;
  wire [7:0] n2768_o;
  wire [7:0] n2769_o;
  wire [7:0] n2770_o;
  wire [7:0] n2771_o;
  wire [7:0] n2772_o;
  wire [7:0] n2773_o;
  wire [7:0] n2774_o;
  wire [7:0] n2775_o;
  wire [7:0] n2776_o;
  wire [7:0] n2777_o;
  wire [7:0] n2778_o;
  wire [7:0] n2779_o;
  wire [7:0] n2780_o;
  wire [7:0] n2781_o;
  wire [7:0] n2782_o;
  wire [7:0] n2783_o;
  wire [7:0] n2784_o;
  wire [1:0] n2785_o;
  reg [7:0] n2786_o;
  wire [1:0] n2787_o;
  reg [7:0] n2788_o;
  wire [1:0] n2789_o;
  reg [7:0] n2790_o;
  wire [1:0] n2791_o;
  reg [7:0] n2792_o;
  wire [1:0] n2793_o;
  reg [7:0] n2794_o;
  wire [1:0] n2795_o;
  reg [7:0] n2796_o;
  wire [1:0] n2797_o;
  reg [7:0] n2798_o;
  wire [1:0] n2799_o;
  reg [7:0] n2800_o;
  wire [1:0] n2801_o;
  reg [7:0] n2802_o;
  wire [1:0] n2803_o;
  reg [7:0] n2804_o;
  wire n2805_o;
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
  wire [7:0] n2819_o;
  wire [7:0] n2820_o;
  wire [7:0] n2821_o;
  wire [7:0] n2822_o;
  wire [7:0] n2823_o;
  wire [7:0] n2824_o;
  wire [7:0] n2825_o;
  wire [7:0] n2826_o;
  wire [7:0] n2827_o;
  wire [7:0] n2828_o;
  wire [7:0] n2829_o;
  wire [7:0] n2830_o;
  wire [7:0] n2831_o;
  wire [7:0] n2832_o;
  wire [7:0] n2833_o;
  wire [7:0] n2834_o;
  wire [7:0] n2835_o;
  wire [7:0] n2836_o;
  wire [7:0] n2837_o;
  wire [7:0] n2838_o;
  wire [1:0] n2839_o;
  reg [7:0] n2840_o;
  wire [1:0] n2841_o;
  reg [7:0] n2842_o;
  wire [1:0] n2843_o;
  reg [7:0] n2844_o;
  wire [1:0] n2845_o;
  reg [7:0] n2846_o;
  wire [1:0] n2847_o;
  reg [7:0] n2848_o;
  wire [1:0] n2849_o;
  reg [7:0] n2850_o;
  wire [1:0] n2851_o;
  reg [7:0] n2852_o;
  wire [1:0] n2853_o;
  reg [7:0] n2854_o;
  wire [1:0] n2855_o;
  reg [7:0] n2856_o;
  wire [1:0] n2857_o;
  reg [7:0] n2858_o;
  wire n2859_o;
  wire [7:0] n2860_o;
  assign mmmo = n2584_q; //(module output)
  assign mm_o = n2659_o; //(module output)
  assign mmuo = n2692_o; //(module output)
  assign mmapo = n2695_q; //(module output)
  assign mmbpo = n2698_q; //(module output)
  /* generated.vhdl:3596:12  */
  assign mm = n2583_o; // (signal)
  /* generated.vhdl:3605:19  */
  assign n1521_o = rw == 2'b10;
  /* generated.vhdl:3606:28  */
  assign n1524_o = 5'b11111 - addr;
  /* generated.vhdl:3605:13  */
  assign n1528_o = n1521_o ? n2752_o : 8'b00000000;
  /* generated.vhdl:3609:25  */
  assign n1532_o = 5'b11111 - mmapa;
  /* generated.vhdl:3610:25  */
  assign n1537_o = 5'b11111 - mmbpa;
  /* generated.vhdl:3642:28  */
  assign n1554_o = mmui[0]; // extract
  /* generated.vhdl:3643:38  */
  assign n1555_o = mm_i[255:248]; // extract
  /* generated.vhdl:3646:27  */
  assign n1559_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1560_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1561_o = {1'b0, n1560_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1563_o = n1561_o == 32'b00000000000000000000000000000000;
  /* generated.vhdl:3646:34  */
  assign n1564_o = n1563_o & n1559_o;
  /* generated.vhdl:3646:21  */
  assign n1567_o = n1564_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1584_o = mmui[1]; // extract
  /* generated.vhdl:3643:38  */
  assign n1585_o = mm_i[247:240]; // extract
  /* generated.vhdl:3646:27  */
  assign n1589_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1590_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1591_o = {1'b0, n1590_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1593_o = n1591_o == 32'b00000000000000000000000000000001;
  /* generated.vhdl:3646:34  */
  assign n1594_o = n1593_o & n1589_o;
  /* generated.vhdl:3646:21  */
  assign n1597_o = n1594_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1614_o = mmui[2]; // extract
  /* generated.vhdl:3643:38  */
  assign n1615_o = mm_i[239:232]; // extract
  /* generated.vhdl:3646:27  */
  assign n1619_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1620_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1621_o = {1'b0, n1620_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1623_o = n1621_o == 32'b00000000000000000000000000000010;
  /* generated.vhdl:3646:34  */
  assign n1624_o = n1623_o & n1619_o;
  /* generated.vhdl:3646:21  */
  assign n1627_o = n1624_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1644_o = mmui[3]; // extract
  /* generated.vhdl:3643:38  */
  assign n1645_o = mm_i[231:224]; // extract
  /* generated.vhdl:3646:27  */
  assign n1649_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1650_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1651_o = {1'b0, n1650_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1653_o = n1651_o == 32'b00000000000000000000000000000011;
  /* generated.vhdl:3646:34  */
  assign n1654_o = n1653_o & n1649_o;
  /* generated.vhdl:3646:21  */
  assign n1657_o = n1654_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1674_o = mmui[4]; // extract
  /* generated.vhdl:3643:38  */
  assign n1675_o = mm_i[223:216]; // extract
  /* generated.vhdl:3646:27  */
  assign n1679_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1680_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1681_o = {1'b0, n1680_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1683_o = n1681_o == 32'b00000000000000000000000000000100;
  /* generated.vhdl:3646:34  */
  assign n1684_o = n1683_o & n1679_o;
  /* generated.vhdl:3646:21  */
  assign n1687_o = n1684_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1704_o = mmui[5]; // extract
  /* generated.vhdl:3643:38  */
  assign n1705_o = mm_i[215:208]; // extract
  /* generated.vhdl:3646:27  */
  assign n1709_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1710_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1711_o = {1'b0, n1710_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1713_o = n1711_o == 32'b00000000000000000000000000000101;
  /* generated.vhdl:3646:34  */
  assign n1714_o = n1713_o & n1709_o;
  /* generated.vhdl:3646:21  */
  assign n1717_o = n1714_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1734_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1735_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1736_o = {1'b0, n1735_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1738_o = n1736_o == 32'b00000000000000000000000000000110;
  /* generated.vhdl:3623:34  */
  assign n1739_o = n1738_o & n1734_o;
  /* generated.vhdl:3623:21  */
  assign n1744_o = n1739_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1763_o = mmui[7]; // extract
  /* generated.vhdl:3643:38  */
  assign n1764_o = mm_i[199:192]; // extract
  /* generated.vhdl:3646:27  */
  assign n1768_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1769_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1770_o = {1'b0, n1769_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1772_o = n1770_o == 32'b00000000000000000000000000000111;
  /* generated.vhdl:3646:34  */
  assign n1773_o = n1772_o & n1768_o;
  /* generated.vhdl:3646:21  */
  assign n1776_o = n1773_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1793_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1794_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1795_o = {1'b0, n1794_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1797_o = n1795_o == 32'b00000000000000000000000000001000;
  /* generated.vhdl:3623:34  */
  assign n1798_o = n1797_o & n1793_o;
  /* generated.vhdl:3623:21  */
  assign n1803_o = n1798_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1822_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1823_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1824_o = {1'b0, n1823_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1826_o = n1824_o == 32'b00000000000000000000000000001001;
  /* generated.vhdl:3623:34  */
  assign n1827_o = n1826_o & n1822_o;
  /* generated.vhdl:3623:21  */
  assign n1832_o = n1827_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1851_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1852_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1853_o = {1'b0, n1852_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1855_o = n1853_o == 32'b00000000000000000000000000001010;
  /* generated.vhdl:3623:34  */
  assign n1856_o = n1855_o & n1851_o;
  /* generated.vhdl:3623:21  */
  assign n1861_o = n1856_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1880_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1881_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1882_o = {1'b0, n1881_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1884_o = n1882_o == 32'b00000000000000000000000000001011;
  /* generated.vhdl:3623:34  */
  assign n1885_o = n1884_o & n1880_o;
  /* generated.vhdl:3623:21  */
  assign n1890_o = n1885_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1909_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1910_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1911_o = {1'b0, n1910_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1913_o = n1911_o == 32'b00000000000000000000000000001100;
  /* generated.vhdl:3623:34  */
  assign n1914_o = n1913_o & n1909_o;
  /* generated.vhdl:3623:21  */
  assign n1919_o = n1914_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1938_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1939_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1940_o = {1'b0, n1939_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1942_o = n1940_o == 32'b00000000000000000000000000001101;
  /* generated.vhdl:3623:34  */
  assign n1943_o = n1942_o & n1938_o;
  /* generated.vhdl:3623:21  */
  assign n1948_o = n1943_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1967_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1968_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1969_o = {1'b0, n1968_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1971_o = n1969_o == 32'b00000000000000000000000000001110;
  /* generated.vhdl:3623:34  */
  assign n1972_o = n1971_o & n1967_o;
  /* generated.vhdl:3623:21  */
  assign n1977_o = n1972_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1996_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1997_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1998_o = {1'b0, n1997_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2000_o = n1998_o == 32'b00000000000000000000000000001111;
  /* generated.vhdl:3623:34  */
  assign n2001_o = n2000_o & n1996_o;
  /* generated.vhdl:3623:21  */
  assign n2006_o = n2001_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2025_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2026_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2027_o = {1'b0, n2026_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2029_o = n2027_o == 32'b00000000000000000000000000010000;
  /* generated.vhdl:3623:34  */
  assign n2030_o = n2029_o & n2025_o;
  /* generated.vhdl:3623:21  */
  assign n2035_o = n2030_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2054_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2055_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2056_o = {1'b0, n2055_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2058_o = n2056_o == 32'b00000000000000000000000000010001;
  /* generated.vhdl:3623:34  */
  assign n2059_o = n2058_o & n2054_o;
  /* generated.vhdl:3623:21  */
  assign n2064_o = n2059_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n2083_o = mmui[18]; // extract
  /* generated.vhdl:3643:38  */
  assign n2084_o = mm_i[111:104]; // extract
  /* generated.vhdl:3646:27  */
  assign n2088_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n2089_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2090_o = {1'b0, n2089_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2092_o = n2090_o == 32'b00000000000000000000000000010010;
  /* generated.vhdl:3646:34  */
  assign n2093_o = n2092_o & n2088_o;
  /* generated.vhdl:3646:21  */
  assign n2096_o = n2093_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2113_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2114_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2115_o = {1'b0, n2114_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2117_o = n2115_o == 32'b00000000000000000000000000010011;
  /* generated.vhdl:3623:34  */
  assign n2118_o = n2117_o & n2113_o;
  /* generated.vhdl:3623:21  */
  assign n2123_o = n2118_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2142_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2143_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2144_o = {1'b0, n2143_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2146_o = n2144_o == 32'b00000000000000000000000000010100;
  /* generated.vhdl:3623:34  */
  assign n2147_o = n2146_o & n2142_o;
  /* generated.vhdl:3623:21  */
  assign n2152_o = n2147_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2171_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2172_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2173_o = {1'b0, n2172_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2175_o = n2173_o == 32'b00000000000000000000000000010101;
  /* generated.vhdl:3623:34  */
  assign n2176_o = n2175_o & n2171_o;
  /* generated.vhdl:3623:21  */
  assign n2181_o = n2176_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n2200_o = mmui[22]; // extract
  /* generated.vhdl:3643:38  */
  assign n2201_o = mm_i[79:72]; // extract
  /* generated.vhdl:3646:27  */
  assign n2205_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n2206_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2207_o = {1'b0, n2206_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2209_o = n2207_o == 32'b00000000000000000000000000010110;
  /* generated.vhdl:3646:34  */
  assign n2210_o = n2209_o & n2205_o;
  /* generated.vhdl:3646:21  */
  assign n2213_o = n2210_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2230_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2231_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2232_o = {1'b0, n2231_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2234_o = n2232_o == 32'b00000000000000000000000000010111;
  /* generated.vhdl:3623:34  */
  assign n2235_o = n2234_o & n2230_o;
  /* generated.vhdl:3623:21  */
  assign n2240_o = n2235_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2259_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2260_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2261_o = {1'b0, n2260_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2263_o = n2261_o == 32'b00000000000000000000000000011000;
  /* generated.vhdl:3623:34  */
  assign n2264_o = n2263_o & n2259_o;
  /* generated.vhdl:3623:21  */
  assign n2269_o = n2264_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2288_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2289_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2290_o = {1'b0, n2289_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2292_o = n2290_o == 32'b00000000000000000000000000011001;
  /* generated.vhdl:3623:34  */
  assign n2293_o = n2292_o & n2288_o;
  /* generated.vhdl:3623:21  */
  assign n2298_o = n2293_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2317_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2318_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2319_o = {1'b0, n2318_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2321_o = n2319_o == 32'b00000000000000000000000000011010;
  /* generated.vhdl:3623:34  */
  assign n2322_o = n2321_o & n2317_o;
  /* generated.vhdl:3623:21  */
  assign n2327_o = n2322_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n2346_o = mmui[27]; // extract
  /* generated.vhdl:3643:38  */
  assign n2347_o = mm_i[39:32]; // extract
  /* generated.vhdl:3646:27  */
  assign n2351_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n2352_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2353_o = {1'b0, n2352_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2355_o = n2353_o == 32'b00000000000000000000000000011011;
  /* generated.vhdl:3646:34  */
  assign n2356_o = n2355_o & n2351_o;
  /* generated.vhdl:3646:21  */
  assign n2359_o = n2356_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2376_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2377_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2378_o = {1'b0, n2377_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2380_o = n2378_o == 32'b00000000000000000000000000011100;
  /* generated.vhdl:3623:34  */
  assign n2381_o = n2380_o & n2376_o;
  /* generated.vhdl:3623:21  */
  assign n2386_o = n2381_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2405_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2406_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2407_o = {1'b0, n2406_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2409_o = n2407_o == 32'b00000000000000000000000000011101;
  /* generated.vhdl:3623:34  */
  assign n2410_o = n2409_o & n2405_o;
  /* generated.vhdl:3623:21  */
  assign n2415_o = n2410_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n2434_o = mmui[30]; // extract
  /* generated.vhdl:3643:38  */
  assign n2435_o = mm_i[15:8]; // extract
  /* generated.vhdl:3646:27  */
  assign n2439_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n2440_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2441_o = {1'b0, n2440_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2443_o = n2441_o == 32'b00000000000000000000000000011110;
  /* generated.vhdl:3646:34  */
  assign n2444_o = n2443_o & n2439_o;
  /* generated.vhdl:3646:21  */
  assign n2447_o = n2444_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2464_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2465_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2466_o = {1'b0, n2465_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2468_o = n2466_o == 32'b00000000000000000000000000011111;
  /* generated.vhdl:3623:34  */
  assign n2469_o = n2468_o & n2464_o;
  /* generated.vhdl:3623:21  */
  assign n2474_o = n2469_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3622:17  */
  assign n2487_o = mm[7:0]; // extract
  /* generated.vhdl:3622:17  */
  assign n2488_o = n2469_o ? mmmi : n2487_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2489_q <= 8'b00000000;
    else
      n2489_q <= n2488_o;
  /* generated.vhdl:3639:17  */
  assign n2490_o = mm[15:8]; // extract
  /* generated.vhdl:3639:17  */
  assign n2491_o = n2434_o ? n2435_o : n2490_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2492_q <= 8'b00000000;
    else
      n2492_q <= n2491_o;
  /* generated.vhdl:3622:17  */
  assign n2493_o = mm[23:16]; // extract
  /* generated.vhdl:3622:17  */
  assign n2494_o = n2410_o ? mmmi : n2493_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2495_q <= 8'b00000000;
    else
      n2495_q <= n2494_o;
  /* generated.vhdl:3622:17  */
  assign n2496_o = mm[31:24]; // extract
  /* generated.vhdl:3622:17  */
  assign n2497_o = n2381_o ? mmmi : n2496_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2498_q <= 8'b00000000;
    else
      n2498_q <= n2497_o;
  /* generated.vhdl:3639:17  */
  assign n2499_o = mm[39:32]; // extract
  /* generated.vhdl:3639:17  */
  assign n2500_o = n2346_o ? n2347_o : n2499_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2501_q <= 8'b00000000;
    else
      n2501_q <= n2500_o;
  /* generated.vhdl:3622:17  */
  assign n2502_o = mm[47:40]; // extract
  /* generated.vhdl:3622:17  */
  assign n2503_o = n2322_o ? mmmi : n2502_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2504_q <= 8'b00000000;
    else
      n2504_q <= n2503_o;
  /* generated.vhdl:3622:17  */
  assign n2505_o = mm[55:48]; // extract
  /* generated.vhdl:3622:17  */
  assign n2506_o = n2293_o ? mmmi : n2505_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2507_q <= 8'b00000000;
    else
      n2507_q <= n2506_o;
  /* generated.vhdl:3622:17  */
  assign n2508_o = mm[63:56]; // extract
  /* generated.vhdl:3622:17  */
  assign n2509_o = n2264_o ? mmmi : n2508_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2510_q <= 8'b00000000;
    else
      n2510_q <= n2509_o;
  /* generated.vhdl:3622:17  */
  assign n2511_o = mm[71:64]; // extract
  /* generated.vhdl:3622:17  */
  assign n2512_o = n2235_o ? mmmi : n2511_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2513_q <= 8'b00000000;
    else
      n2513_q <= n2512_o;
  /* generated.vhdl:3639:17  */
  assign n2514_o = mm[79:72]; // extract
  /* generated.vhdl:3639:17  */
  assign n2515_o = n2200_o ? n2201_o : n2514_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2516_q <= 8'b00000000;
    else
      n2516_q <= n2515_o;
  /* generated.vhdl:3622:17  */
  assign n2517_o = mm[87:80]; // extract
  /* generated.vhdl:3622:17  */
  assign n2518_o = n2176_o ? mmmi : n2517_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2519_q <= 8'b00000000;
    else
      n2519_q <= n2518_o;
  /* generated.vhdl:3622:17  */
  assign n2520_o = mm[95:88]; // extract
  /* generated.vhdl:3622:17  */
  assign n2521_o = n2147_o ? mmmi : n2520_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2522_q <= 8'b00000000;
    else
      n2522_q <= n2521_o;
  /* generated.vhdl:3622:17  */
  assign n2523_o = mm[103:96]; // extract
  /* generated.vhdl:3622:17  */
  assign n2524_o = n2118_o ? mmmi : n2523_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2525_q <= 8'b00000000;
    else
      n2525_q <= n2524_o;
  /* generated.vhdl:3639:17  */
  assign n2526_o = mm[111:104]; // extract
  /* generated.vhdl:3639:17  */
  assign n2527_o = n2083_o ? n2084_o : n2526_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2528_q <= 8'b00000000;
    else
      n2528_q <= n2527_o;
  /* generated.vhdl:3622:17  */
  assign n2529_o = mm[119:112]; // extract
  /* generated.vhdl:3622:17  */
  assign n2530_o = n2059_o ? mmmi : n2529_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2531_q <= 8'b00000000;
    else
      n2531_q <= n2530_o;
  /* generated.vhdl:3622:17  */
  assign n2532_o = mm[127:120]; // extract
  /* generated.vhdl:3622:17  */
  assign n2533_o = n2030_o ? mmmi : n2532_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2534_q <= 8'b00000000;
    else
      n2534_q <= n2533_o;
  /* generated.vhdl:3622:17  */
  assign n2535_o = mm[135:128]; // extract
  /* generated.vhdl:3622:17  */
  assign n2536_o = n2001_o ? mmmi : n2535_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2537_q <= 8'b00000000;
    else
      n2537_q <= n2536_o;
  /* generated.vhdl:3622:17  */
  assign n2538_o = mm[143:136]; // extract
  /* generated.vhdl:3622:17  */
  assign n2539_o = n1972_o ? mmmi : n2538_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2540_q <= 8'b00000000;
    else
      n2540_q <= n2539_o;
  /* generated.vhdl:3622:17  */
  assign n2541_o = mm[151:144]; // extract
  /* generated.vhdl:3622:17  */
  assign n2542_o = n1943_o ? mmmi : n2541_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2543_q <= 8'b00000000;
    else
      n2543_q <= n2542_o;
  /* generated.vhdl:3622:17  */
  assign n2544_o = mm[159:152]; // extract
  /* generated.vhdl:3622:17  */
  assign n2545_o = n1914_o ? mmmi : n2544_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2546_q <= 8'b00000000;
    else
      n2546_q <= n2545_o;
  /* generated.vhdl:3622:17  */
  assign n2547_o = mm[167:160]; // extract
  /* generated.vhdl:3622:17  */
  assign n2548_o = n1885_o ? mmmi : n2547_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2549_q <= 8'b00000000;
    else
      n2549_q <= n2548_o;
  /* generated.vhdl:3622:17  */
  assign n2550_o = mm[175:168]; // extract
  /* generated.vhdl:3622:17  */
  assign n2551_o = n1856_o ? mmmi : n2550_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2552_q <= 8'b00000000;
    else
      n2552_q <= n2551_o;
  /* generated.vhdl:3622:17  */
  assign n2553_o = mm[183:176]; // extract
  /* generated.vhdl:3622:17  */
  assign n2554_o = n1827_o ? mmmi : n2553_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2555_q <= 8'b00000000;
    else
      n2555_q <= n2554_o;
  /* generated.vhdl:3622:17  */
  assign n2556_o = mm[191:184]; // extract
  /* generated.vhdl:3622:17  */
  assign n2557_o = n1798_o ? mmmi : n2556_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2558_q <= 8'b00000000;
    else
      n2558_q <= n2557_o;
  /* generated.vhdl:3639:17  */
  assign n2559_o = mm[199:192]; // extract
  /* generated.vhdl:3639:17  */
  assign n2560_o = n1763_o ? n1764_o : n2559_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2561_q <= 8'b00000000;
    else
      n2561_q <= n2560_o;
  /* generated.vhdl:3622:17  */
  assign n2562_o = mm[207:200]; // extract
  /* generated.vhdl:3622:17  */
  assign n2563_o = n1739_o ? mmmi : n2562_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2564_q <= 8'b00000000;
    else
      n2564_q <= n2563_o;
  /* generated.vhdl:3639:17  */
  assign n2565_o = mm[215:208]; // extract
  /* generated.vhdl:3639:17  */
  assign n2566_o = n1704_o ? n1705_o : n2565_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2567_q <= 8'b00000000;
    else
      n2567_q <= n2566_o;
  /* generated.vhdl:3639:17  */
  assign n2568_o = mm[223:216]; // extract
  /* generated.vhdl:3639:17  */
  assign n2569_o = n1674_o ? n1675_o : n2568_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2570_q <= 8'b00000000;
    else
      n2570_q <= n2569_o;
  /* generated.vhdl:3639:17  */
  assign n2571_o = mm[231:224]; // extract
  /* generated.vhdl:3639:17  */
  assign n2572_o = n1644_o ? n1645_o : n2571_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2573_q <= 8'b00000000;
    else
      n2573_q <= n2572_o;
  /* generated.vhdl:3639:17  */
  assign n2574_o = mm[239:232]; // extract
  /* generated.vhdl:3639:17  */
  assign n2575_o = n1614_o ? n1615_o : n2574_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2576_q <= 8'b00000000;
    else
      n2576_q <= n2575_o;
  /* generated.vhdl:3639:17  */
  assign n2577_o = mm[247:240]; // extract
  /* generated.vhdl:3639:17  */
  assign n2578_o = n1584_o ? n1585_o : n2577_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2579_q <= 8'b00000000;
    else
      n2579_q <= n2578_o;
  /* generated.vhdl:3639:17  */
  assign n2580_o = mm[255:248]; // extract
  /* generated.vhdl:3639:17  */
  assign n2581_o = n1554_o ? n1555_o : n2580_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2582_q <= 8'b00000000;
    else
      n2582_q <= n2581_o;
  /* generated.vhdl:3635:17  */
  assign n2583_o = {n2582_q, n2579_q, n2576_q, n2573_q, n2570_q, n2567_q, n2564_q, n2561_q, n2558_q, n2555_q, n2552_q, n2549_q, n2546_q, n2543_q, n2540_q, n2537_q, n2534_q, n2531_q, n2528_q, n2525_q, n2522_q, n2519_q, n2516_q, n2513_q, n2510_q, n2507_q, n2504_q, n2501_q, n2498_q, n2495_q, n2492_q, n2489_q};
  /* generated.vhdl:3602:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2584_q <= 8'b00000000;
    else
      n2584_q <= n1528_o;
  /* generated.vhdl:3622:17  */
  assign n2585_o = n2659_o[7:0]; // extract
  /* generated.vhdl:3622:17  */
  assign n2586_o = n2469_o ? mmmi : n2585_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2587_q <= 8'b00000000;
    else
      n2587_q <= n2586_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2588_q <= 8'b00000000;
    else
      n2588_q <= 8'b00000000;
  /* generated.vhdl:3622:17  */
  assign n2589_o = n2659_o[23:16]; // extract
  /* generated.vhdl:3622:17  */
  assign n2590_o = n2410_o ? mmmi : n2589_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2591_q <= 8'b00000000;
    else
      n2591_q <= n2590_o;
  /* generated.vhdl:3622:17  */
  assign n2592_o = n2659_o[31:24]; // extract
  /* generated.vhdl:3622:17  */
  assign n2593_o = n2381_o ? mmmi : n2592_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2594_q <= 8'b00000000;
    else
      n2594_q <= n2593_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2595_q <= 8'b00000000;
    else
      n2595_q <= 8'b00000000;
  /* generated.vhdl:3622:17  */
  assign n2596_o = n2659_o[47:40]; // extract
  /* generated.vhdl:3622:17  */
  assign n2597_o = n2322_o ? mmmi : n2596_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2598_q <= 8'b00000000;
    else
      n2598_q <= n2597_o;
  /* generated.vhdl:3622:17  */
  assign n2599_o = n2659_o[55:48]; // extract
  /* generated.vhdl:3622:17  */
  assign n2600_o = n2293_o ? mmmi : n2599_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2601_q <= 8'b00000000;
    else
      n2601_q <= n2600_o;
  /* generated.vhdl:3622:17  */
  assign n2602_o = n2659_o[63:56]; // extract
  /* generated.vhdl:3622:17  */
  assign n2603_o = n2264_o ? mmmi : n2602_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2604_q <= 8'b00000000;
    else
      n2604_q <= n2603_o;
  /* generated.vhdl:3622:17  */
  assign n2605_o = n2659_o[71:64]; // extract
  /* generated.vhdl:3622:17  */
  assign n2606_o = n2235_o ? mmmi : n2605_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2607_q <= 8'b00000000;
    else
      n2607_q <= n2606_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2608_q <= 8'b00000000;
    else
      n2608_q <= 8'b00000000;
  /* generated.vhdl:3622:17  */
  assign n2609_o = n2659_o[87:80]; // extract
  /* generated.vhdl:3622:17  */
  assign n2610_o = n2176_o ? mmmi : n2609_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2611_q <= 8'b00000000;
    else
      n2611_q <= n2610_o;
  /* generated.vhdl:3622:17  */
  assign n2612_o = n2659_o[95:88]; // extract
  /* generated.vhdl:3622:17  */
  assign n2613_o = n2147_o ? mmmi : n2612_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2614_q <= 8'b00000000;
    else
      n2614_q <= n2613_o;
  /* generated.vhdl:3622:17  */
  assign n2615_o = n2659_o[103:96]; // extract
  /* generated.vhdl:3622:17  */
  assign n2616_o = n2118_o ? mmmi : n2615_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2617_q <= 8'b00000000;
    else
      n2617_q <= n2616_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2618_q <= 8'b00000000;
    else
      n2618_q <= 8'b00000000;
  /* generated.vhdl:3622:17  */
  assign n2619_o = n2659_o[119:112]; // extract
  /* generated.vhdl:3622:17  */
  assign n2620_o = n2059_o ? mmmi : n2619_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2621_q <= 8'b00000000;
    else
      n2621_q <= n2620_o;
  /* generated.vhdl:3622:17  */
  assign n2622_o = n2659_o[127:120]; // extract
  /* generated.vhdl:3622:17  */
  assign n2623_o = n2030_o ? mmmi : n2622_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2624_q <= 8'b00000000;
    else
      n2624_q <= n2623_o;
  /* generated.vhdl:3622:17  */
  assign n2625_o = n2659_o[135:128]; // extract
  /* generated.vhdl:3622:17  */
  assign n2626_o = n2001_o ? mmmi : n2625_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2627_q <= 8'b00000000;
    else
      n2627_q <= n2626_o;
  /* generated.vhdl:3622:17  */
  assign n2628_o = n2659_o[143:136]; // extract
  /* generated.vhdl:3622:17  */
  assign n2629_o = n1972_o ? mmmi : n2628_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2630_q <= 8'b00000000;
    else
      n2630_q <= n2629_o;
  /* generated.vhdl:3622:17  */
  assign n2631_o = n2659_o[151:144]; // extract
  /* generated.vhdl:3622:17  */
  assign n2632_o = n1943_o ? mmmi : n2631_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2633_q <= 8'b00000000;
    else
      n2633_q <= n2632_o;
  /* generated.vhdl:3622:17  */
  assign n2634_o = n2659_o[159:152]; // extract
  /* generated.vhdl:3622:17  */
  assign n2635_o = n1914_o ? mmmi : n2634_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2636_q <= 8'b00000000;
    else
      n2636_q <= n2635_o;
  /* generated.vhdl:3622:17  */
  assign n2637_o = n2659_o[167:160]; // extract
  /* generated.vhdl:3622:17  */
  assign n2638_o = n1885_o ? mmmi : n2637_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2639_q <= 8'b00000000;
    else
      n2639_q <= n2638_o;
  /* generated.vhdl:3622:17  */
  assign n2640_o = n2659_o[175:168]; // extract
  /* generated.vhdl:3622:17  */
  assign n2641_o = n1856_o ? mmmi : n2640_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2642_q <= 8'b00000000;
    else
      n2642_q <= n2641_o;
  /* generated.vhdl:3622:17  */
  assign n2643_o = n2659_o[183:176]; // extract
  /* generated.vhdl:3622:17  */
  assign n2644_o = n1827_o ? mmmi : n2643_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2645_q <= 8'b00000000;
    else
      n2645_q <= n2644_o;
  /* generated.vhdl:3622:17  */
  assign n2646_o = n2659_o[191:184]; // extract
  /* generated.vhdl:3622:17  */
  assign n2647_o = n1798_o ? mmmi : n2646_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2648_q <= 8'b00000000;
    else
      n2648_q <= n2647_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2649_q <= 8'b00000000;
    else
      n2649_q <= 8'b00000000;
  /* generated.vhdl:3622:17  */
  assign n2650_o = n2659_o[207:200]; // extract
  /* generated.vhdl:3622:17  */
  assign n2651_o = n1739_o ? mmmi : n2650_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2652_q <= 8'b00000000;
    else
      n2652_q <= n2651_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2653_q <= 8'b00000000;
    else
      n2653_q <= 8'b00000000;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2654_q <= 8'b00000000;
    else
      n2654_q <= 8'b00000000;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2655_q <= 8'b00000000;
    else
      n2655_q <= 8'b00000000;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2656_q <= 8'b00000000;
    else
      n2656_q <= 8'b00000000;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2657_q <= 8'b00000000;
    else
      n2657_q <= 8'b00000000;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2658_q <= 8'b00000000;
    else
      n2658_q <= 8'b00000000;
  /* generated.vhdl:3635:17  */
  assign n2659_o = {n2658_q, n2657_q, n2656_q, n2655_q, n2654_q, n2653_q, n2652_q, n2649_q, n2648_q, n2645_q, n2642_q, n2639_q, n2636_q, n2633_q, n2630_q, n2627_q, n2624_q, n2621_q, n2618_q, n2617_q, n2614_q, n2611_q, n2608_q, n2607_q, n2604_q, n2601_q, n2598_q, n2595_q, n2594_q, n2591_q, n2588_q, n2587_q};
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2660_q <= 1'b0;
    else
      n2660_q <= n2474_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2661_q <= 1'b0;
    else
      n2661_q <= n2447_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2662_q <= 1'b0;
    else
      n2662_q <= n2415_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2663_q <= 1'b0;
    else
      n2663_q <= n2386_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2664_q <= 1'b0;
    else
      n2664_q <= n2359_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2665_q <= 1'b0;
    else
      n2665_q <= n2327_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2666_q <= 1'b0;
    else
      n2666_q <= n2298_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2667_q <= 1'b0;
    else
      n2667_q <= n2269_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2668_q <= 1'b0;
    else
      n2668_q <= n2240_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2669_q <= 1'b0;
    else
      n2669_q <= n2213_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2670_q <= 1'b0;
    else
      n2670_q <= n2181_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2671_q <= 1'b0;
    else
      n2671_q <= n2152_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2672_q <= 1'b0;
    else
      n2672_q <= n2123_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2673_q <= 1'b0;
    else
      n2673_q <= n2096_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2674_q <= 1'b0;
    else
      n2674_q <= n2064_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2675_q <= 1'b0;
    else
      n2675_q <= n2035_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2676_q <= 1'b0;
    else
      n2676_q <= n2006_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2677_q <= 1'b0;
    else
      n2677_q <= n1977_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2678_q <= 1'b0;
    else
      n2678_q <= n1948_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2679_q <= 1'b0;
    else
      n2679_q <= n1919_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2680_q <= 1'b0;
    else
      n2680_q <= n1890_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2681_q <= 1'b0;
    else
      n2681_q <= n1861_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2682_q <= 1'b0;
    else
      n2682_q <= n1832_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2683_q <= 1'b0;
    else
      n2683_q <= n1803_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2684_q <= 1'b0;
    else
      n2684_q <= n1776_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2685_q <= 1'b0;
    else
      n2685_q <= n1744_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2686_q <= 1'b0;
    else
      n2686_q <= n1717_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2687_q <= 1'b0;
    else
      n2687_q <= n1687_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2688_q <= 1'b0;
    else
      n2688_q <= n1657_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2689_q <= 1'b0;
    else
      n2689_q <= n1627_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2690_q <= 1'b0;
    else
      n2690_q <= n1597_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2691_q <= 1'b0;
    else
      n2691_q <= n1567_o;
  /* generated.vhdl:3635:17  */
  assign n2692_o = {n2660_q, n2661_q, n2662_q, n2663_q, n2664_q, n2665_q, n2666_q, n2667_q, n2668_q, n2669_q, n2670_q, n2671_q, n2672_q, n2673_q, n2674_q, n2675_q, n2676_q, n2677_q, n2678_q, n2679_q, n2680_q, n2681_q, n2682_q, n2683_q, n2684_q, n2685_q, n2686_q, n2687_q, n2688_q, n2689_q, n2690_q, n2691_q};
  /* generated.vhdl:3598:5  */
  assign n2693_o = ~rst;
  /* generated.vhdl:3602:9  */
  assign n2694_o = n2693_o ? n2806_o : n2695_q;
  /* generated.vhdl:3602:9  */
  always @(posedge clk)
    n2695_q <= n2694_o;
  /* generated.vhdl:3598:5  */
  assign n2696_o = ~rst;
  /* generated.vhdl:3602:9  */
  assign n2697_o = n2696_o ? n2860_o : n2698_q;
  /* generated.vhdl:3602:9  */
  always @(posedge clk)
    n2698_q <= n2697_o;
  /* generated.vhdl:3591:9  */
  assign n2699_o = mm[7:0]; // extract
  /* generated.vhdl:3588:9  */
  assign n2700_o = mm[15:8]; // extract
  /* generated.vhdl:3584:9  */
  assign n2701_o = mm[23:16]; // extract
  /* generated.vhdl:3583:9  */
  assign n2702_o = mm[31:24]; // extract
  /* generated.vhdl:3577:9  */
  assign n2703_o = mm[39:32]; // extract
  assign n2704_o = mm[47:40]; // extract
  /* generated.vhdl:3622:17  */
  assign n2705_o = mm[55:48]; // extract
  assign n2706_o = mm[63:56]; // extract
  assign n2707_o = mm[71:64]; // extract
  /* generated.vhdl:3622:17  */
  assign n2708_o = mm[79:72]; // extract
  assign n2709_o = mm[87:80]; // extract
  assign n2710_o = mm[95:88]; // extract
  assign n2711_o = mm[103:96]; // extract
  /* generated.vhdl:3616:13  */
  assign n2712_o = mm[111:104]; // extract
  assign n2713_o = mm[119:112]; // extract
  /* generated.vhdl:3639:17  */
  assign n2714_o = mm[127:120]; // extract
  assign n2715_o = mm[135:128]; // extract
  assign n2716_o = mm[143:136]; // extract
  assign n2717_o = mm[151:144]; // extract
  assign n2718_o = mm[159:152]; // extract
  /* generated.vhdl:3633:13  */
  assign n2719_o = mm[167:160]; // extract
  assign n2720_o = mm[175:168]; // extract
  /* generated.vhdl:3622:17  */
  assign n2721_o = mm[183:176]; // extract
  assign n2722_o = mm[191:184]; // extract
  assign n2723_o = mm[199:192]; // extract
  /* generated.vhdl:3622:17  */
  assign n2724_o = mm[207:200]; // extract
  assign n2725_o = mm[215:208]; // extract
  assign n2726_o = mm[223:216]; // extract
  assign n2727_o = mm[231:224]; // extract
  /* generated.vhdl:3616:13  */
  assign n2728_o = mm[239:232]; // extract
  assign n2729_o = mm[247:240]; // extract
  /* generated.vhdl:3622:17  */
  assign n2730_o = mm[255:248]; // extract
  /* generated.vhdl:3606:27  */
  assign n2731_o = n1524_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2731_o)
      2'b00: n2732_o = n2699_o;
      2'b01: n2732_o = n2700_o;
      2'b10: n2732_o = n2701_o;
      2'b11: n2732_o = n2702_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2733_o = n1524_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2733_o)
      2'b00: n2734_o = n2703_o;
      2'b01: n2734_o = n2704_o;
      2'b10: n2734_o = n2705_o;
      2'b11: n2734_o = n2706_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2735_o = n1524_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2735_o)
      2'b00: n2736_o = n2707_o;
      2'b01: n2736_o = n2708_o;
      2'b10: n2736_o = n2709_o;
      2'b11: n2736_o = n2710_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2737_o = n1524_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2737_o)
      2'b00: n2738_o = n2711_o;
      2'b01: n2738_o = n2712_o;
      2'b10: n2738_o = n2713_o;
      2'b11: n2738_o = n2714_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2739_o = n1524_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2739_o)
      2'b00: n2740_o = n2715_o;
      2'b01: n2740_o = n2716_o;
      2'b10: n2740_o = n2717_o;
      2'b11: n2740_o = n2718_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2741_o = n1524_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2741_o)
      2'b00: n2742_o = n2719_o;
      2'b01: n2742_o = n2720_o;
      2'b10: n2742_o = n2721_o;
      2'b11: n2742_o = n2722_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2743_o = n1524_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2743_o)
      2'b00: n2744_o = n2723_o;
      2'b01: n2744_o = n2724_o;
      2'b10: n2744_o = n2725_o;
      2'b11: n2744_o = n2726_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2745_o = n1524_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2745_o)
      2'b00: n2746_o = n2727_o;
      2'b01: n2746_o = n2728_o;
      2'b10: n2746_o = n2729_o;
      2'b11: n2746_o = n2730_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2747_o = n1524_o[3:2]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2747_o)
      2'b00: n2748_o = n2732_o;
      2'b01: n2748_o = n2734_o;
      2'b10: n2748_o = n2736_o;
      2'b11: n2748_o = n2738_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2749_o = n1524_o[3:2]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2749_o)
      2'b00: n2750_o = n2740_o;
      2'b01: n2750_o = n2742_o;
      2'b10: n2750_o = n2744_o;
      2'b11: n2750_o = n2746_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2751_o = n1524_o[4]; // extract
  /* generated.vhdl:3606:27  */
  assign n2752_o = n2751_o ? n2750_o : n2748_o;
  /* generated.vhdl:3606:27  */
  assign n2753_o = mm[7:0]; // extract
  /* generated.vhdl:3606:28  */
  assign n2754_o = mm[15:8]; // extract
  /* generated.vhdl:3616:13  */
  assign n2755_o = mm[23:16]; // extract
  assign n2756_o = mm[31:24]; // extract
  /* generated.vhdl:3622:17  */
  assign n2757_o = mm[39:32]; // extract
  assign n2758_o = mm[47:40]; // extract
  assign n2759_o = mm[55:48]; // extract
  /* generated.vhdl:3622:17  */
  assign n2760_o = mm[63:56]; // extract
  assign n2761_o = mm[71:64]; // extract
  assign n2762_o = mm[79:72]; // extract
  assign n2763_o = mm[87:80]; // extract
  /* generated.vhdl:3616:13  */
  assign n2764_o = mm[95:88]; // extract
  assign n2765_o = mm[103:96]; // extract
  /* generated.vhdl:3622:17  */
  assign n2766_o = mm[111:104]; // extract
  assign n2767_o = mm[119:112]; // extract
  assign n2768_o = mm[127:120]; // extract
  /* generated.vhdl:3622:17  */
  assign n2769_o = mm[135:128]; // extract
  assign n2770_o = mm[143:136]; // extract
  assign n2771_o = mm[151:144]; // extract
  assign n2772_o = mm[159:152]; // extract
  /* generated.vhdl:3616:13  */
  assign n2773_o = mm[167:160]; // extract
  assign n2774_o = mm[175:168]; // extract
  /* generated.vhdl:3622:17  */
  assign n2775_o = mm[183:176]; // extract
  assign n2776_o = mm[191:184]; // extract
  assign n2777_o = mm[199:192]; // extract
  /* generated.vhdl:3622:17  */
  assign n2778_o = mm[207:200]; // extract
  assign n2779_o = mm[215:208]; // extract
  assign n2780_o = mm[223:216]; // extract
  assign n2781_o = mm[231:224]; // extract
  /* generated.vhdl:3616:13  */
  assign n2782_o = mm[239:232]; // extract
  assign n2783_o = mm[247:240]; // extract
  /* generated.vhdl:3639:17  */
  assign n2784_o = mm[255:248]; // extract
  /* generated.vhdl:3609:24  */
  assign n2785_o = n1532_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2785_o)
      2'b00: n2786_o = n2753_o;
      2'b01: n2786_o = n2754_o;
      2'b10: n2786_o = n2755_o;
      2'b11: n2786_o = n2756_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2787_o = n1532_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2787_o)
      2'b00: n2788_o = n2757_o;
      2'b01: n2788_o = n2758_o;
      2'b10: n2788_o = n2759_o;
      2'b11: n2788_o = n2760_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2789_o = n1532_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2789_o)
      2'b00: n2790_o = n2761_o;
      2'b01: n2790_o = n2762_o;
      2'b10: n2790_o = n2763_o;
      2'b11: n2790_o = n2764_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2791_o = n1532_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2791_o)
      2'b00: n2792_o = n2765_o;
      2'b01: n2792_o = n2766_o;
      2'b10: n2792_o = n2767_o;
      2'b11: n2792_o = n2768_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2793_o = n1532_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2793_o)
      2'b00: n2794_o = n2769_o;
      2'b01: n2794_o = n2770_o;
      2'b10: n2794_o = n2771_o;
      2'b11: n2794_o = n2772_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2795_o = n1532_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2795_o)
      2'b00: n2796_o = n2773_o;
      2'b01: n2796_o = n2774_o;
      2'b10: n2796_o = n2775_o;
      2'b11: n2796_o = n2776_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2797_o = n1532_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2797_o)
      2'b00: n2798_o = n2777_o;
      2'b01: n2798_o = n2778_o;
      2'b10: n2798_o = n2779_o;
      2'b11: n2798_o = n2780_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2799_o = n1532_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2799_o)
      2'b00: n2800_o = n2781_o;
      2'b01: n2800_o = n2782_o;
      2'b10: n2800_o = n2783_o;
      2'b11: n2800_o = n2784_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2801_o = n1532_o[3:2]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2801_o)
      2'b00: n2802_o = n2786_o;
      2'b01: n2802_o = n2788_o;
      2'b10: n2802_o = n2790_o;
      2'b11: n2802_o = n2792_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2803_o = n1532_o[3:2]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2803_o)
      2'b00: n2804_o = n2794_o;
      2'b01: n2804_o = n2796_o;
      2'b10: n2804_o = n2798_o;
      2'b11: n2804_o = n2800_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2805_o = n1532_o[4]; // extract
  /* generated.vhdl:3609:24  */
  assign n2806_o = n2805_o ? n2804_o : n2802_o;
  /* generated.vhdl:3609:24  */
  assign n2807_o = mm[7:0]; // extract
  /* generated.vhdl:3609:25  */
  assign n2808_o = mm[15:8]; // extract
  /* generated.vhdl:3616:13  */
  assign n2809_o = mm[23:16]; // extract
  assign n2810_o = mm[31:24]; // extract
  /* generated.vhdl:3622:17  */
  assign n2811_o = mm[39:32]; // extract
  assign n2812_o = mm[47:40]; // extract
  assign n2813_o = mm[55:48]; // extract
  /* generated.vhdl:3622:17  */
  assign n2814_o = mm[63:56]; // extract
  assign n2815_o = mm[71:64]; // extract
  assign n2816_o = mm[79:72]; // extract
  assign n2817_o = mm[87:80]; // extract
  /* generated.vhdl:3616:13  */
  assign n2818_o = mm[95:88]; // extract
  assign n2819_o = mm[103:96]; // extract
  /* generated.vhdl:3639:17  */
  assign n2820_o = mm[111:104]; // extract
  assign n2821_o = mm[119:112]; // extract
  assign n2822_o = mm[127:120]; // extract
  assign n2823_o = mm[135:128]; // extract
  assign n2824_o = mm[143:136]; // extract
  /* generated.vhdl:3633:13  */
  assign n2825_o = mm[151:144]; // extract
  assign n2826_o = mm[159:152]; // extract
  /* generated.vhdl:3622:17  */
  assign n2827_o = mm[167:160]; // extract
  assign n2828_o = mm[175:168]; // extract
  assign n2829_o = mm[183:176]; // extract
  /* generated.vhdl:3622:17  */
  assign n2830_o = mm[191:184]; // extract
  assign n2831_o = mm[199:192]; // extract
  assign n2832_o = mm[207:200]; // extract
  assign n2833_o = mm[215:208]; // extract
  /* generated.vhdl:3616:13  */
  assign n2834_o = mm[223:216]; // extract
  assign n2835_o = mm[231:224]; // extract
  /* generated.vhdl:3622:17  */
  assign n2836_o = mm[239:232]; // extract
  assign n2837_o = mm[247:240]; // extract
  assign n2838_o = mm[255:248]; // extract
  /* generated.vhdl:3610:24  */
  assign n2839_o = n1537_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n2839_o)
      2'b00: n2840_o = n2807_o;
      2'b01: n2840_o = n2808_o;
      2'b10: n2840_o = n2809_o;
      2'b11: n2840_o = n2810_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n2841_o = n1537_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n2841_o)
      2'b00: n2842_o = n2811_o;
      2'b01: n2842_o = n2812_o;
      2'b10: n2842_o = n2813_o;
      2'b11: n2842_o = n2814_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n2843_o = n1537_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n2843_o)
      2'b00: n2844_o = n2815_o;
      2'b01: n2844_o = n2816_o;
      2'b10: n2844_o = n2817_o;
      2'b11: n2844_o = n2818_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n2845_o = n1537_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n2845_o)
      2'b00: n2846_o = n2819_o;
      2'b01: n2846_o = n2820_o;
      2'b10: n2846_o = n2821_o;
      2'b11: n2846_o = n2822_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n2847_o = n1537_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n2847_o)
      2'b00: n2848_o = n2823_o;
      2'b01: n2848_o = n2824_o;
      2'b10: n2848_o = n2825_o;
      2'b11: n2848_o = n2826_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n2849_o = n1537_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n2849_o)
      2'b00: n2850_o = n2827_o;
      2'b01: n2850_o = n2828_o;
      2'b10: n2850_o = n2829_o;
      2'b11: n2850_o = n2830_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n2851_o = n1537_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n2851_o)
      2'b00: n2852_o = n2831_o;
      2'b01: n2852_o = n2832_o;
      2'b10: n2852_o = n2833_o;
      2'b11: n2852_o = n2834_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n2853_o = n1537_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n2853_o)
      2'b00: n2854_o = n2835_o;
      2'b01: n2854_o = n2836_o;
      2'b10: n2854_o = n2837_o;
      2'b11: n2854_o = n2838_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n2855_o = n1537_o[3:2]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n2855_o)
      2'b00: n2856_o = n2840_o;
      2'b01: n2856_o = n2842_o;
      2'b10: n2856_o = n2844_o;
      2'b11: n2856_o = n2846_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n2857_o = n1537_o[3:2]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n2857_o)
      2'b00: n2858_o = n2848_o;
      2'b01: n2858_o = n2850_o;
      2'b10: n2858_o = n2852_o;
      2'b11: n2858_o = n2854_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n2859_o = n1537_o[4]; // extract
  /* generated.vhdl:3610:24  */
  assign n2860_o = n2859_o ? n2858_o : n2856_o;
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
  wire [4:0] n1083_o;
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
  wire n1121_o;
  wire [1:0] n1122_o;
  wire n1124_o;
  wire n1125_o;
  wire n1126_o;
  wire [2:0] n1148_o;
  wire n1149_o;
  wire n1174_o;
  wire [1:0] n1176_o;
  wire n1177_o;
  wire [2:0] n1178_o;
  wire n1181_o;
  wire n1183_o;
  wire [1:0] n1185_o;
  wire n1187_o;
  wire n1188_o;
  wire [2:0] n1189_o;
  wire n1192_o;
  wire [1:0] n1194_o;
  wire n1196_o;
  wire [2:0] n1197_o;
  wire [1:0] n1199_o;
  wire n1201_o;
  wire [2:0] n1202_o;
  wire n1205_o;
  wire n1207_o;
  wire n1209_o;
  wire n1211_o;
  wire [7:0] n1212_o;
  reg [2:0] n1218_o;
  wire n1222_o;
  wire n1224_o;
  wire n1226_o;
  wire n1228_o;
  wire n1230_o;
  wire n1232_o;
  wire n1234_o;
  wire [1:0] n1235_o;
  wire n1237_o;
  wire [7:0] n1239_o;
  wire n1241_o;
  wire [7:0] n1242_o;
  reg [7:0] n1244_o;
  reg n1248_o;
  reg [2:0] n1251_o;
  reg [7:0] n1253_o;
  reg [7:0] n1255_o;
  reg [7:0] n1257_o;
  reg [2:0] n1259_o;
  reg [7:0] n1262_o;
  reg [7:0] n1265_o;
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
  wire [1:0] n1315_o;
  wire [2:0] n1316_o;
  wire n1317_o;
  wire [2:0] n1318_o;
  wire n1319_o;
  wire n1320_o;
  wire [4:0] n1321_o;
  wire [7:0] n1322_o;
  wire [4:0] n1324_o;
  wire [7:0] n1326_o;
  wire n1327_o;
  wire [4:0] n1328_o;
  wire [7:0] n1329_o;
  wire [4:0] n1331_o;
  wire [7:0] n1333_o;
  wire n1335_o;
  wire [2:0] n1336_o;
  wire n1337_o;
  wire n1338_o;
  wire [4:0] n1339_o;
  wire n1342_o;
  wire n1343_o;
  wire [7:0] n1345_o;
  wire [1:0] n1347_o;
  wire [4:0] n1349_o;
  wire [7:0] n1351_o;
  wire n1353_o;
  wire [7:0] n1355_o;
  wire [7:0] n1357_o;
  wire n1359_o;
  wire n1360_o;
  wire [1:0] n1362_o;
  wire n1364_o;
  wire n1365_o;
  wire [1:0] n1368_o;
  wire n1370_o;
  wire n1371_o;
  wire n1374_o;
  wire [7:0] n1376_o;
  wire [7:0] n1378_o;
  wire n1380_o;
  wire [7:0] n1382_o;
  wire [7:0] n1384_o;
  wire [7:0] n1385_o;
  wire n1387_o;
  wire [2:0] n1388_o;
  wire n1389_o;
  wire n1390_o;
  wire [1:0] n1391_o;
  wire [4:0] n1392_o;
  wire [1:0] n1394_o;
  wire n1396_o;
  wire n1397_o;
  wire [7:0] n1399_o;
  wire [1:0] n1401_o;
  wire [4:0] n1403_o;
  wire [7:0] n1405_o;
  wire n1407_o;
  wire [7:0] n1409_o;
  wire [7:0] n1411_o;
  wire [1:0] n1413_o;
  wire n1415_o;
  wire n1416_o;
  wire [7:0] n1418_o;
  wire [1:0] n1420_o;
  wire [4:0] n1422_o;
  wire [7:0] n1424_o;
  wire n1426_o;
  wire [7:0] n1428_o;
  wire [7:0] n1430_o;
  wire n1432_o;
  wire [7:0] n1434_o;
  wire [7:0] n1436_o;
  wire [2:0] n1437_o;
  reg [7:0] n1439_o;
  reg [7:0] n1442_o;
  reg [7:0] n1445_o;
  reg [7:0] n1448_o;
  reg [1:0] n1451_o;
  reg [4:0] n1454_o;
  reg [7:0] n1457_o;
  reg [4:0] n1460_o;
  reg [4:0] n1463_o;
  reg n1466_o;
  reg [7:0] n1468_o;
  reg [7:0] n1471_o;
  reg [7:0] n1474_o;
  reg n1477_o;
  reg [7:0] n1480_o;
  reg [7:0] n1483_o;
  reg [7:0] n1486_o;
  reg n1489_o;
  reg n1492_o;
  reg [2:0] n1500_q;
  reg [2:0] n1504_q;
  reg [7:0] n1505_q;
  reg [7:0] n1506_q;
  reg [7:0] n1507_q;
  reg n1508_q;
  reg n1509_q;
  reg n1510_q;
  reg n1511_q;
  reg n1512_q;
  assign dout = n1439_o; //(module output)
  assign dout_a = n1442_o; //(module output)
  assign dout_b = n1445_o; //(module output)
  assign mmso = n1244_o; //(module output)
  assign mmsu = n1248_o; //(module output)
  assign exo = n1448_o; //(module output)
  assign mmmc = n1451_o; //(module output)
  assign mmma = n1454_o; //(module output)
  assign mmmi = n1457_o; //(module output)
  assign mmapa = n1460_o; //(module output)
  assign mmbpa = n1463_o; //(module output)
  assign ms0w0 = mergem0_s0w; //(module output)
  assign ms0a0 = mergem0_s0a; //(module output)
  assign ms0i0 = mergem0_s0i; //(module output)
  assign ms0w1 = mergem1_s0w; //(module output)
  assign ms0a1 = mergem1_s0a; //(module output)
  assign ms0i1 = mergem1_s0i; //(module output)
  assign ms1w0 = mergem0_s1w; //(module output)
  assign ms1a0 = mergem0_s1a; //(module output)
  assign ms1i0 = mergem0_s1i; //(module output)
  assign ms1w1 = mergem1_s1w; //(module output)
  assign ms1a1 = mergem1_s1a; //(module output)
  assign ms1i1 = mergem1_s1i; //(module output)
  assign ss0w0 = merges0_s0w; //(module output)
  assign ss0a0 = merges0_s0a; //(module output)
  assign ss0i0 = merges0_s0i; //(module output)
  assign ss0w1 = merges1_s0w; //(module output)
  assign ss0a1 = merges1_s0a; //(module output)
  assign ss0i1 = merges1_s0i; //(module output)
  assign ss1w0 = merges0_s1w; //(module output)
  assign ss1a0 = merges0_s1a; //(module output)
  assign ss1i0 = merges0_s1i; //(module output)
  assign ss1w1 = merges1_s1w; //(module output)
  assign ss1a1 = merges1_s1a; //(module output)
  assign ss1i1 = merges1_s1i; //(module output)
  assign n1083_o = {phase_adv, phase_advp, phase_o};
  /* generated.vhdl:3136:16  */
  assign ss = n1500_q; // (signal)
  /* generated.vhdl:3136:20  */
  assign ssn = n1218_o; // (signal)
  /* generated.vhdl:3137:16  */
  assign phasef = n1126_o; // (signal)
  /* generated.vhdl:3137:24  */
  assign phasestillf = fdelay_o; // (signal)
  /* generated.vhdl:3140:16  */
  assign m0w = muxifa_saw; // (signal)
  /* generated.vhdl:3141:16  */
  assign m0a = muxifa_saa; // (signal)
  /* generated.vhdl:3142:16  */
  assign m0i = muxifa_sai; // (signal)
  /* generated.vhdl:3143:16  */
  assign m0o = mergem0_t_o; // (signal)
  /* generated.vhdl:3145:16  */
  assign m1w = muxifb_saw; // (signal)
  /* generated.vhdl:3146:16  */
  assign m1a = muxifb_saa; // (signal)
  /* generated.vhdl:3147:16  */
  assign m1i = muxifb_sai; // (signal)
  /* generated.vhdl:3148:16  */
  assign m1o = mergem1_t_o; // (signal)
  /* generated.vhdl:3150:16  */
  assign s0w = muxifa_sbw; // (signal)
  /* generated.vhdl:3151:16  */
  assign s0a = muxifa_sba; // (signal)
  /* generated.vhdl:3152:16  */
  assign s0i = muxifa_sbi; // (signal)
  /* generated.vhdl:3153:16  */
  assign s0o = merges0_t_o; // (signal)
  /* generated.vhdl:3155:16  */
  assign s1w = muxifb_sbw; // (signal)
  /* generated.vhdl:3156:16  */
  assign s1a = muxifb_sba; // (signal)
  /* generated.vhdl:3157:16  */
  assign s1i = muxifb_sbi; // (signal)
  /* generated.vhdl:3158:16  */
  assign s1o = merges1_t_o; // (signal)
  /* generated.vhdl:3161:16  */
  assign maw = n1466_o; // (signal)
  /* generated.vhdl:3162:16  */
  assign maa = n1468_o; // (signal)
  /* generated.vhdl:3163:16  */
  assign mai = n1471_o; // (signal)
  /* generated.vhdl:3164:16  */
  assign mao = muxifa_tao; // (signal)
  /* generated.vhdl:3166:16  */
  assign mbw = 1'b0; // (signal)
  /* generated.vhdl:3167:16  */
  assign mba = n1474_o; // (signal)
  /* generated.vhdl:3168:16  */
  assign mbi = 8'b00000000; // (signal)
  /* generated.vhdl:3169:16  */
  assign mbo = muxifb_tao; // (signal)
  /* generated.vhdl:3171:16  */
  assign saw = n1477_o; // (signal)
  /* generated.vhdl:3172:16  */
  assign saa = n1480_o; // (signal)
  /* generated.vhdl:3173:16  */
  assign sai = n1483_o; // (signal)
  /* generated.vhdl:3174:16  */
  assign sao = muxifa_tbo; // (signal)
  /* generated.vhdl:3176:16  */
  assign sbw = 1'bX; // (signal)
  /* generated.vhdl:3177:16  */
  assign sba = 8'bX; // (signal)
  /* generated.vhdl:3178:16  */
  assign sbi = 8'bX; // (signal)
  /* generated.vhdl:3182:16  */
  assign sc = n1251_o; // (signal)
  /* generated.vhdl:3182:20  */
  assign scff = n1504_q; // (signal)
  /* generated.vhdl:3183:16  */
  assign sa = n1253_o; // (signal)
  /* generated.vhdl:3183:20  */
  assign saff = n1505_q; // (signal)
  /* generated.vhdl:3184:16  */
  assign si = n1255_o; // (signal)
  /* generated.vhdl:3184:20  */
  assign siff = n1506_q; // (signal)
  /* generated.vhdl:3185:16  */
  assign so = n1257_o; // (signal)
  /* generated.vhdl:3185:20  */
  assign soff = n1507_q; // (signal)
  /* generated.vhdl:3187:16  */
  assign isc = n1259_o; // (signal)
  /* generated.vhdl:3188:16  */
  assign isa = n1262_o; // (signal)
  /* generated.vhdl:3189:16  */
  assign isi = n1265_o; // (signal)
  /* generated.vhdl:3190:16  */
  assign iso = n1486_o; // (signal)
  /* generated.vhdl:3193:16  */
  assign rotint = muxguard_o; // (signal)
  /* generated.vhdl:3194:16  */
  assign amms = n1508_q; // (signal)
  /* generated.vhdl:3194:22  */
  assign bmms = n1509_q; // (signal)
  /* generated.vhdl:3195:16  */
  assign amma = n1489_o; // (signal)
  /* generated.vhdl:3195:22  */
  assign bmma = n1492_o; // (signal)
  /* generated.vhdl:3196:16  */
  assign ammi = n1510_q; // (signal)
  /* generated.vhdl:3196:22  */
  assign bmmi = n1511_q; // (signal)
  /* generated.vhdl:3197:16  */
  assign mmasliceff = n1512_q; // (signal)
  /* generated.vhdl:3200:9  */
  n_delay_3 fdelay (
    .clk(clk),
    .rst(rst),
    .i(phasef),
    .o(fdelay_o));
  /* generated.vhdl:3209:37  */
  assign n1121_o = n1083_o[4]; // extract
  /* generated.vhdl:3209:57  */
  assign n1122_o = n1083_o[3:2]; // extract
  /* generated.vhdl:3209:62  */
  assign n1124_o = n1122_o == 2'b01;
  /* generated.vhdl:3209:47  */
  assign n1125_o = n1124_o & n1121_o;
  /* generated.vhdl:3209:26  */
  assign n1126_o = n1125_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3225:63  */
  assign n1148_o = addr[7:5]; // extract
  /* generated.vhdl:3225:55  */
  assign n1149_o = &(n1148_o);
  /* generated.vhdl:3254:17  */
  assign n1174_o = ss == 3'b000;
  /* generated.vhdl:3255:53  */
  assign n1176_o = mmsc[1:0]; // extract
  /* generated.vhdl:3255:45  */
  assign n1177_o = ^(n1176_o);
  /* generated.vhdl:3255:39  */
  assign n1178_o = n1177_o ? 3'b010 : 3'b001;
  /* generated.vhdl:3255:17  */
  assign n1181_o = ss == 3'b001;
  /* generated.vhdl:3256:17  */
  assign n1183_o = ss == 3'b010;
  /* generated.vhdl:3257:50  */
  assign n1185_o = n1083_o[1:0]; // extract
  /* generated.vhdl:3257:52  */
  assign n1187_o = n1185_o == 2'b00;
  /* generated.vhdl:3257:56  */
  assign n1188_o = n1187_o | phasestillf;
  /* generated.vhdl:3257:39  */
  assign n1189_o = n1188_o ? 3'b100 : 3'b011;
  /* generated.vhdl:3257:17  */
  assign n1192_o = ss == 3'b011;
  /* generated.vhdl:3258:48  */
  assign n1194_o = scff[1:0]; // extract
  /* generated.vhdl:3258:61  */
  assign n1196_o = n1194_o == 2'b10;
  /* generated.vhdl:3258:39  */
  assign n1197_o = n1196_o ? 3'b110 : n1202_o;
  /* generated.vhdl:3259:48  */
  assign n1199_o = scff[1:0]; // extract
  /* generated.vhdl:3259:61  */
  assign n1201_o = n1199_o == 2'b01;
  /* generated.vhdl:3259:31  */
  assign n1202_o = n1201_o ? 3'b101 : 3'b000;
  /* generated.vhdl:3258:17  */
  assign n1205_o = ss == 3'b100;
  /* generated.vhdl:3261:17  */
  assign n1207_o = ss == 3'b110;
  /* generated.vhdl:3262:17  */
  assign n1209_o = ss == 3'b101;
  /* generated.vhdl:3263:17  */
  assign n1211_o = ss == 3'b111;
  assign n1212_o = {n1211_o, n1209_o, n1207_o, n1205_o, n1192_o, n1183_o, n1181_o, n1174_o};
  /* generated.vhdl:3253:13  */
  always @*
    case (n1212_o)
      8'b10000000: n1218_o = 3'b000;
      8'b01000000: n1218_o = 3'b111;
      8'b00100000: n1218_o = 3'b111;
      8'b00010000: n1218_o = n1197_o;
      8'b00001000: n1218_o = n1189_o;
      8'b00000100: n1218_o = 3'b011;
      8'b00000010: n1218_o = n1178_o;
      8'b00000001: n1218_o = 3'b001;
      default: n1218_o = ss;
    endcase
  /* generated.vhdl:3283:17  */
  assign n1222_o = ss == 3'b000;
  /* generated.vhdl:3289:17  */
  assign n1224_o = ss == 3'b001;
  /* generated.vhdl:3293:17  */
  assign n1226_o = ss == 3'b010;
  /* generated.vhdl:3294:17  */
  assign n1228_o = ss == 3'b011;
  /* generated.vhdl:3295:17  */
  assign n1230_o = ss == 3'b100;
  /* generated.vhdl:3299:17  */
  assign n1232_o = ss == 3'b101;
  /* generated.vhdl:3303:17  */
  assign n1234_o = ss == 3'b110;
  /* generated.vhdl:3307:43  */
  assign n1235_o = scff[1:0]; // extract
  /* generated.vhdl:3307:56  */
  assign n1237_o = n1235_o == 2'b10;
  /* generated.vhdl:3307:21  */
  assign n1239_o = n1237_o ? soff : 8'b00000000;
  /* generated.vhdl:3305:17  */
  assign n1241_o = ss == 3'b111;
  assign n1242_o = {n1241_o, n1234_o, n1232_o, n1230_o, n1228_o, n1226_o, n1224_o, n1222_o};
  /* generated.vhdl:3282:13  */
  always @*
    case (n1242_o)
      8'b10000000: n1244_o = n1239_o;
      8'b01000000: n1244_o = 8'b00000000;
      8'b00100000: n1244_o = 8'b00000000;
      8'b00010000: n1244_o = 8'b00000000;
      8'b00001000: n1244_o = 8'b00000000;
      8'b00000100: n1244_o = 8'b00000000;
      8'b00000010: n1244_o = 8'b00000000;
      8'b00000001: n1244_o = 8'b00000000;
      default: n1244_o = 8'b00000000;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1242_o)
      8'b10000000: n1248_o = 1'b1;
      8'b01000000: n1248_o = 1'b0;
      8'b00100000: n1248_o = 1'b0;
      8'b00010000: n1248_o = 1'b0;
      8'b00001000: n1248_o = 1'b0;
      8'b00000100: n1248_o = 1'b0;
      8'b00000010: n1248_o = 1'b0;
      8'b00000001: n1248_o = 1'b0;
      default: n1248_o = 1'b0;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1242_o)
      8'b10000000: n1251_o = scff;
      8'b01000000: n1251_o = scff;
      8'b00100000: n1251_o = scff;
      8'b00010000: n1251_o = scff;
      8'b00001000: n1251_o = scff;
      8'b00000100: n1251_o = scff;
      8'b00000010: n1251_o = mmsc;
      8'b00000001: n1251_o = 3'b000;
      default: n1251_o = scff;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1242_o)
      8'b10000000: n1253_o = saff;
      8'b01000000: n1253_o = saff;
      8'b00100000: n1253_o = saff;
      8'b00010000: n1253_o = saff;
      8'b00001000: n1253_o = saff;
      8'b00000100: n1253_o = saff;
      8'b00000010: n1253_o = mmsa;
      8'b00000001: n1253_o = 8'b00000000;
      default: n1253_o = saff;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1242_o)
      8'b10000000: n1255_o = siff;
      8'b01000000: n1255_o = siff;
      8'b00100000: n1255_o = siff;
      8'b00010000: n1255_o = siff;
      8'b00001000: n1255_o = siff;
      8'b00000100: n1255_o = siff;
      8'b00000010: n1255_o = mmsi;
      8'b00000001: n1255_o = 8'b00000000;
      default: n1255_o = siff;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1242_o)
      8'b10000000: n1257_o = soff;
      8'b01000000: n1257_o = iso;
      8'b00100000: n1257_o = soff;
      8'b00010000: n1257_o = soff;
      8'b00001000: n1257_o = soff;
      8'b00000100: n1257_o = soff;
      8'b00000010: n1257_o = soff;
      8'b00000001: n1257_o = 8'b00000000;
      default: n1257_o = soff;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1242_o)
      8'b10000000: n1259_o = 3'b000;
      8'b01000000: n1259_o = 3'b000;
      8'b00100000: n1259_o = sc;
      8'b00010000: n1259_o = sc;
      8'b00001000: n1259_o = 3'b000;
      8'b00000100: n1259_o = 3'b000;
      8'b00000010: n1259_o = 3'b000;
      8'b00000001: n1259_o = 3'b000;
      default: n1259_o = 3'b000;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1242_o)
      8'b10000000: n1262_o = 8'b00000000;
      8'b01000000: n1262_o = 8'b00000000;
      8'b00100000: n1262_o = sa;
      8'b00010000: n1262_o = sa;
      8'b00001000: n1262_o = 8'b00000000;
      8'b00000100: n1262_o = 8'b00000000;
      8'b00000010: n1262_o = 8'b00000000;
      8'b00000001: n1262_o = 8'b00000000;
      default: n1262_o = 8'b00000000;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1242_o)
      8'b10000000: n1265_o = 8'b00000000;
      8'b01000000: n1265_o = 8'b00000000;
      8'b00100000: n1265_o = si;
      8'b00010000: n1265_o = si;
      8'b00001000: n1265_o = 8'b00000000;
      8'b00000100: n1265_o = 8'b00000000;
      8'b00000010: n1265_o = 8'b00000000;
      8'b00000001: n1265_o = 8'b00000000;
      default: n1265_o = 8'b00000000;
    endcase
  /* generated.vhdl:3312:9  */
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
  /* generated.vhdl:3329:9  */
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
  /* generated.vhdl:3346:9  */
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
  /* generated.vhdl:3363:9  */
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
  /* generated.vhdl:3381:9  */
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
  /* generated.vhdl:3404:9  */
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
  /* generated.vhdl:3428:9  */
  phasedupdateguardif muxguard (
    .clk(clk),
    .rst(rst),
    .phase_allow(phasef),
    .trq(rotate),
    .o(muxguard_o));
  /* generated.vhdl:3471:24  */
  assign n1315_o = n1083_o[1:0]; // extract
  /* generated.vhdl:3473:39  */
  assign n1316_o = addr_a[7:5]; // extract
  /* generated.vhdl:3473:29  */
  assign n1317_o = &(n1316_o);
  /* generated.vhdl:3474:39  */
  assign n1318_o = addr_b[7:5]; // extract
  /* generated.vhdl:3474:29  */
  assign n1319_o = &(n1318_o);
  /* generated.vhdl:3476:30  */
  assign n1320_o = amms | ammi;
  /* generated.vhdl:3477:40  */
  assign n1321_o = addr_a[4:0]; // extract
  /* generated.vhdl:3476:21  */
  assign n1322_o = n1320_o ? mmapo : mao;
  /* generated.vhdl:3476:21  */
  assign n1324_o = n1320_o ? n1321_o : 5'b00000;
  /* generated.vhdl:3476:21  */
  assign n1326_o = n1320_o ? 8'b00000000 : addr_a;
  /* generated.vhdl:3486:30  */
  assign n1327_o = bmms | bmmi;
  /* generated.vhdl:3487:40  */
  assign n1328_o = addr_b[4:0]; // extract
  /* generated.vhdl:3486:21  */
  assign n1329_o = n1327_o ? mmbpo : mbo;
  /* generated.vhdl:3486:21  */
  assign n1331_o = n1327_o ? n1328_o : 5'b00000;
  /* generated.vhdl:3486:21  */
  assign n1333_o = n1327_o ? 8'b00000000 : addr_b;
  /* generated.vhdl:3472:17  */
  assign n1335_o = n1315_o == 2'b10;
  /* generated.vhdl:3496:41  */
  assign n1336_o = addr[7:5]; // extract
  /* generated.vhdl:3496:33  */
  assign n1337_o = &(n1336_o);
  /* generated.vhdl:3498:34  */
  assign n1338_o = n1337_o | mmasliceff;
  /* generated.vhdl:3500:37  */
  assign n1339_o = addr[4:0]; // extract
  /* generated.vhdl:3504:44  */
  assign n1342_o = rw == 2'b01;
  /* generated.vhdl:3504:36  */
  assign n1343_o = n1342_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3498:21  */
  assign n1345_o = n1338_o ? mmmo : mao;
  /* generated.vhdl:3498:21  */
  assign n1347_o = n1338_o ? rw : 2'b00;
  /* generated.vhdl:3498:21  */
  assign n1349_o = n1338_o ? n1339_o : 5'b00000;
  /* generated.vhdl:3498:21  */
  assign n1351_o = n1338_o ? din : 8'b00000000;
  /* generated.vhdl:3498:21  */
  assign n1353_o = n1338_o ? 1'b0 : n1343_o;
  /* generated.vhdl:3498:21  */
  assign n1355_o = n1338_o ? 8'b00000000 : addr;
  /* generated.vhdl:3498:21  */
  assign n1357_o = n1338_o ? 8'b00000000 : din;
  /* generated.vhdl:3495:17  */
  assign n1359_o = n1315_o == 2'b11;
  /* generated.vhdl:3510:27  */
  assign n1360_o = isc[2]; // extract
  /* generated.vhdl:3511:44  */
  assign n1362_o = isc[1:0]; // extract
  /* generated.vhdl:3511:57  */
  assign n1364_o = n1362_o == 2'b01;
  /* generated.vhdl:3511:36  */
  assign n1365_o = n1364_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3516:44  */
  assign n1368_o = isc[1:0]; // extract
  /* generated.vhdl:3516:57  */
  assign n1370_o = n1368_o == 2'b01;
  /* generated.vhdl:3516:36  */
  assign n1371_o = n1370_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3510:21  */
  assign n1374_o = n1360_o ? n1365_o : 1'b0;
  /* generated.vhdl:3510:21  */
  assign n1376_o = n1360_o ? isa : 8'b00000000;
  /* generated.vhdl:3510:21  */
  assign n1378_o = n1360_o ? isi : 8'b00000000;
  /* generated.vhdl:3510:21  */
  assign n1380_o = n1360_o ? 1'b0 : n1371_o;
  /* generated.vhdl:3510:21  */
  assign n1382_o = n1360_o ? 8'b00000000 : isa;
  /* generated.vhdl:3510:21  */
  assign n1384_o = n1360_o ? 8'b00000000 : isi;
  /* generated.vhdl:3510:21  */
  assign n1385_o = n1360_o ? mao : sao;
  /* generated.vhdl:3509:17  */
  assign n1387_o = n1315_o == 2'b01;
  /* generated.vhdl:3522:40  */
  assign n1388_o = exa[7:5]; // extract
  /* generated.vhdl:3522:33  */
  assign n1389_o = &(n1388_o);
  /* generated.vhdl:3523:27  */
  assign n1390_o = exc[2]; // extract
  /* generated.vhdl:3525:40  */
  assign n1391_o = exc[1:0]; // extract
  /* generated.vhdl:3526:40  */
  assign n1392_o = exa[4:0]; // extract
  /* generated.vhdl:3530:48  */
  assign n1394_o = exc[1:0]; // extract
  /* generated.vhdl:3530:61  */
  assign n1396_o = n1394_o == 2'b01;
  /* generated.vhdl:3530:40  */
  assign n1397_o = n1396_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3524:25  */
  assign n1399_o = n1389_o ? mmmo : mao;
  /* generated.vhdl:3524:25  */
  assign n1401_o = n1389_o ? n1391_o : 2'b00;
  /* generated.vhdl:3524:25  */
  assign n1403_o = n1389_o ? n1392_o : 5'b00000;
  /* generated.vhdl:3524:25  */
  assign n1405_o = n1389_o ? exi : 8'b00000000;
  /* generated.vhdl:3524:25  */
  assign n1407_o = n1389_o ? 1'b0 : n1397_o;
  /* generated.vhdl:3524:25  */
  assign n1409_o = n1389_o ? 8'b00000000 : exa;
  /* generated.vhdl:3524:25  */
  assign n1411_o = n1389_o ? 8'b00000000 : exi;
  /* generated.vhdl:3536:44  */
  assign n1413_o = exc[1:0]; // extract
  /* generated.vhdl:3536:57  */
  assign n1415_o = n1413_o == 2'b01;
  /* generated.vhdl:3536:36  */
  assign n1416_o = n1415_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3523:21  */
  assign n1418_o = n1390_o ? n1399_o : sao;
  /* generated.vhdl:3523:21  */
  assign n1420_o = n1390_o ? n1401_o : 2'b00;
  /* generated.vhdl:3523:21  */
  assign n1422_o = n1390_o ? n1403_o : 5'b00000;
  /* generated.vhdl:3523:21  */
  assign n1424_o = n1390_o ? n1405_o : 8'b00000000;
  /* generated.vhdl:3523:21  */
  assign n1426_o = n1390_o ? n1407_o : 1'b0;
  /* generated.vhdl:3523:21  */
  assign n1428_o = n1390_o ? n1409_o : 8'b00000000;
  /* generated.vhdl:3523:21  */
  assign n1430_o = n1390_o ? n1411_o : 8'b00000000;
  /* generated.vhdl:3523:21  */
  assign n1432_o = n1390_o ? 1'b0 : n1416_o;
  /* generated.vhdl:3523:21  */
  assign n1434_o = n1390_o ? 8'b00000000 : exa;
  /* generated.vhdl:3523:21  */
  assign n1436_o = n1390_o ? 8'b00000000 : exi;
  assign n1437_o = {n1387_o, n1359_o, n1335_o};
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1439_o = 8'b00000000;
      3'b010: n1439_o = n1345_o;
      3'b001: n1439_o = 8'b00000000;
      default: n1439_o = 8'b00000000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1442_o = 8'b00000000;
      3'b010: n1442_o = 8'b00000000;
      3'b001: n1442_o = n1322_o;
      default: n1442_o = 8'b00000000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1445_o = 8'b00000000;
      3'b010: n1445_o = 8'b00000000;
      3'b001: n1445_o = n1329_o;
      default: n1445_o = 8'b00000000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1448_o = 8'b00000000;
      3'b010: n1448_o = 8'b00000000;
      3'b001: n1448_o = 8'b00000000;
      default: n1448_o = n1418_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1451_o = 2'b00;
      3'b010: n1451_o = n1347_o;
      3'b001: n1451_o = 2'b00;
      default: n1451_o = n1420_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1454_o = 5'b00000;
      3'b010: n1454_o = n1349_o;
      3'b001: n1454_o = 5'b00000;
      default: n1454_o = n1422_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1457_o = 8'b00000000;
      3'b010: n1457_o = n1351_o;
      3'b001: n1457_o = 8'b00000000;
      default: n1457_o = n1424_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1460_o = 5'b00000;
      3'b010: n1460_o = 5'b00000;
      3'b001: n1460_o = n1324_o;
      default: n1460_o = 5'b00000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1463_o = 5'b00000;
      3'b010: n1463_o = 5'b00000;
      3'b001: n1463_o = n1331_o;
      default: n1463_o = 5'b00000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1466_o = n1374_o;
      3'b010: n1466_o = n1353_o;
      3'b001: n1466_o = 1'b0;
      default: n1466_o = n1426_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1468_o = n1376_o;
      3'b010: n1468_o = n1355_o;
      3'b001: n1468_o = n1326_o;
      default: n1468_o = n1428_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1471_o = n1378_o;
      3'b010: n1471_o = n1357_o;
      3'b001: n1471_o = 8'b00000000;
      default: n1471_o = n1430_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1474_o = 8'b00000000;
      3'b010: n1474_o = 8'b00000000;
      3'b001: n1474_o = n1333_o;
      default: n1474_o = 8'b00000000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1477_o = n1380_o;
      3'b010: n1477_o = 1'b0;
      3'b001: n1477_o = 1'b0;
      default: n1477_o = n1432_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1480_o = n1382_o;
      3'b010: n1480_o = 8'b00000000;
      3'b001: n1480_o = 8'b00000000;
      default: n1480_o = n1434_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1483_o = n1384_o;
      3'b010: n1483_o = 8'b00000000;
      3'b001: n1483_o = 8'b00000000;
      default: n1483_o = n1436_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1486_o = n1385_o;
      3'b010: n1486_o = 8'b00000000;
      3'b001: n1486_o = 8'b00000000;
      default: n1486_o = 8'b00000000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1489_o = 1'b0;
      3'b010: n1489_o = 1'b0;
      3'b001: n1489_o = n1317_o;
      default: n1489_o = 1'b0;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1437_o)
      3'b100: n1492_o = 1'b0;
      3'b010: n1492_o = 1'b0;
      3'b001: n1492_o = n1319_o;
      default: n1492_o = 1'b0;
    endcase
  /* generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1500_q <= 3'b000;
    else
      n1500_q <= ssn;
  /* generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1504_q <= 3'b000;
    else
      n1504_q <= sc;
  /* generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1505_q <= 8'b00000000;
    else
      n1505_q <= sa;
  /* generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1506_q <= 8'b00000000;
    else
      n1506_q <= si;
  /* generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1507_q <= 8'b00000000;
    else
      n1507_q <= so;
  /* generated.vhdl:3213:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1508_q <= 1'b0;
    else
      n1508_q <= ammi;
  /* generated.vhdl:3219:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1509_q <= 1'b0;
    else
      n1509_q <= bmmi;
  /* generated.vhdl:3213:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1510_q <= 1'b0;
    else
      n1510_q <= amma;
  /* generated.vhdl:3219:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1511_q <= 1'b0;
    else
      n1511_q <= bmma;
  /* generated.vhdl:3225:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1512_q <= 1'b0;
    else
      n1512_q <= n1149_o;
endmodule

module fsmphaseif_3_6_5_4
  (input  clk,
   input  rst,
   input  en,
   output [1:0] p_o,
   output [1:0] p_advp,
   output p_adv);
  wire [1:0] n1008_o;
  wire [1:0] n1009_o;
  wire n1010_o;
  wire [2:0] cf;
  wire [2:0] ca;
  wire [2:0] ce;
  wire n1014_o;
  wire n1016_o;
  wire n1018_o;
  wire [2:0] n1020_o;
  wire [4:0] n1023_o;
  wire [2:0] n1025_o;
  wire [2:0] n1027_o;
  wire [2:0] n1029_o;
  wire n1031_o;
  wire [2:0] n1033_o;
  wire [2:0] n1035_o;
  wire [4:0] n1038_o;
  wire [2:0] n1039_o;
  wire [4:0] n1040_o;
  wire n1041_o;
  wire [2:0] n1042_o;
  wire [2:0] n1043_o;
  wire n1045_o;
  wire [2:0] n1047_o;
  wire [2:0] n1049_o;
  wire [4:0] n1052_o;
  wire [2:0] n1053_o;
  wire [4:0] n1054_o;
  wire [2:0] n1055_o;
  wire [2:0] n1056_o;
  wire n1057_o;
  wire [4:0] n1059_o;
  wire [2:0] n1061_o;
  wire [2:0] n1063_o;
  wire [2:0] n1065_o;
  reg [2:0] n1079_q;
  reg [2:0] n1080_q;
  reg [2:0] n1081_q;
  reg [4:0] n1082_q;
  assign p_o = n1008_o; //(module output)
  assign p_advp = n1009_o; //(module output)
  assign p_adv = n1010_o; //(module output)
  assign n1008_o = n1082_q[1:0]; // extract
  /* generated.vhdl:407:17  */
  assign n1009_o = n1082_q[3:2]; // extract
  assign n1010_o = n1082_q[4]; // extract
  /* generated.vhdl:1859:12  */
  assign cf = n1079_q; // (signal)
  /* generated.vhdl:1859:15  */
  assign ca = n1080_q; // (signal)
  /* generated.vhdl:1859:18  */
  assign ce = n1081_q; // (signal)
  /* generated.vhdl:1872:23  */
  assign n1014_o = cf == 3'b110;
  /* generated.vhdl:1874:27  */
  assign n1016_o = ca == 3'b101;
  /* generated.vhdl:1876:31  */
  assign n1018_o = ce == 3'b011;
  /* generated.vhdl:1883:38  */
  assign n1020_o = ce + 3'b001;
  /* generated.vhdl:1876:25  */
  assign n1023_o = n1018_o ? 5'b10111 : 5'b00111;
  /* generated.vhdl:1874:21  */
  assign n1025_o = n1041_o ? 3'b000 : cf;
  /* generated.vhdl:1876:25  */
  assign n1027_o = n1018_o ? 3'b000 : ca;
  /* generated.vhdl:1876:25  */
  assign n1029_o = n1018_o ? 3'b000 : n1020_o;
  /* generated.vhdl:1887:31  */
  assign n1031_o = ca == 3'b100;
  /* generated.vhdl:1888:38  */
  assign n1033_o = ca + 3'b001;
  /* generated.vhdl:1891:38  */
  assign n1035_o = ca + 3'b001;
  /* generated.vhdl:1887:25  */
  assign n1038_o = n1031_o ? 5'b11110 : 5'b01110;
  /* generated.vhdl:1887:25  */
  assign n1039_o = n1031_o ? n1033_o : n1035_o;
  /* generated.vhdl:1874:21  */
  assign n1040_o = n1016_o ? n1023_o : n1038_o;
  /* generated.vhdl:1874:21  */
  assign n1041_o = n1018_o & n1016_o;
  /* generated.vhdl:1874:21  */
  assign n1042_o = n1016_o ? n1027_o : n1039_o;
  /* generated.vhdl:1872:17  */
  assign n1043_o = n1057_o ? n1029_o : ce;
  /* generated.vhdl:1896:27  */
  assign n1045_o = cf == 3'b101;
  /* generated.vhdl:1897:34  */
  assign n1047_o = cf + 3'b001;
  /* generated.vhdl:1900:34  */
  assign n1049_o = cf + 3'b001;
  /* generated.vhdl:1896:21  */
  assign n1052_o = n1045_o ? 5'b11001 : 5'b01001;
  /* generated.vhdl:1896:21  */
  assign n1053_o = n1045_o ? n1047_o : n1049_o;
  /* generated.vhdl:1872:17  */
  assign n1054_o = n1014_o ? n1040_o : n1052_o;
  /* generated.vhdl:1872:17  */
  assign n1055_o = n1014_o ? n1025_o : n1053_o;
  /* generated.vhdl:1872:17  */
  assign n1056_o = n1014_o ? n1042_o : ca;
  /* generated.vhdl:1872:17  */
  assign n1057_o = n1016_o & n1014_o;
  /* generated.vhdl:1871:13  */
  assign n1059_o = en ? n1054_o : 5'b00000;
  /* generated.vhdl:1871:13  */
  assign n1061_o = en ? n1055_o : 3'b000;
  /* generated.vhdl:1871:13  */
  assign n1063_o = en ? n1056_o : 3'b000;
  /* generated.vhdl:1871:13  */
  assign n1065_o = en ? n1043_o : 3'b000;
  /* generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1079_q <= 3'b000;
    else
      n1079_q <= n1061_o;
  /* generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1080_q <= 3'b000;
    else
      n1080_q <= n1063_o;
  /* generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1081_q <= 3'b000;
    else
      n1081_q <= n1065_o;
  /* generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1082_q <= 5'b00000;
    else
      n1082_q <= n1059_o;
endmodule

module edgendr_618693d4c2afb4e3ef2e619ba31282512d1bc813
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n1004_o;
  reg n1006_q;
  assign o = n1004_o; //(module output)
  /* generated.vhdl:393:16  */
  always @*
    prev = n1006_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:408:28  */
  assign n1004_o = i ^ prev;
  /* generated.vhdl:400:21  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1006_q <= 1'b0;
    else
      n1006_q <= i;
endmodule

module den_ffn_2
  (input  clk,
   input  rst,
   input  en,
   input  [1:0] i,
   output [1:0] o);
  wire [1:0] n990_o;
  reg [1:0] n991_q;
  assign o = n991_q; //(module output)
  /* generated.vhdl:117:13  */
  assign n990_o = en ? i : n991_q;
  /* generated.vhdl:117:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n991_q <= 2'b00;
    else
      n991_q <= n990_o;
endmodule

module sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e
  (input  clk,
   input  s,
   input  r,
   output o);
  wire n976_o;
  wire n978_o;
  reg n981_q;
  assign o = n981_q; //(module output)
  /* generated.vhdl:150:21  */
  assign n976_o = s ? 1'b1 : n981_q;
  /* generated.vhdl:148:21  */
  assign n978_o = r ? 1'b0 : n976_o;
  /* generated.vhdl:147:17  */
  always @(posedge clk)
    n981_q <= n978_o;
  initial
    n981_q = 1'b0;
endmodule

module edgendr_5040372d2656ec5c7d07bb1171905cc70d066a1a
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n966_o;
  wire n967_o;
  reg n969_q;
  assign o = n967_o; //(module output)
  /* generated.vhdl:393:16  */
  always @*
    prev = n969_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:425:33  */
  assign n966_o = ~prev;
  /* generated.vhdl:425:28  */
  assign n967_o = i & n966_o;
  /* generated.vhdl:417:21  */
  always @(posedge clk or posedge rst)
    if (rst)
      n969_q <= 1'b0;
    else
      n969_q <= i;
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
  wire n821_o;
  wire [3:0] n823_o;
  wire n826_o;
  wire [3:0] n828_o;
  wire n831_o;
  wire n833_o;
  wire [3:0] n834_o;
  wire n837_o;
  wire [3:0] n839_o;
  wire n842_o;
  wire n845_o;
  wire [3:0] n846_o;
  wire n849_o;
  wire [3:0] n851_o;
  wire n854_o;
  wire [3:0] n856_o;
  wire n859_o;
  wire [3:0] n861_o;
  wire n864_o;
  wire [8:0] n865_o;
  reg [3:0] n867_o;
  wire n871_o;
  wire n873_o;
  wire n875_o;
  wire n877_o;
  wire n879_o;
  wire [2:0] n881_o;
  wire n886_o;
  wire n888_o;
  wire n890_o;
  wire n892_o;
  wire [8:0] n893_o;
  reg n897_o;
  reg [7:0] n901_o;
  reg n907_o;
  reg [2:0] n911_o;
  reg [7:0] n914_o;
  reg [3:0] n916_q;
  reg [2:0] n917_q;
  reg [7:0] n918_q;
  wire n919_o;
  wire n920_o;
  wire n921_o;
  wire n922_o;
  wire n923_o;
  wire n924_o;
  wire n925_o;
  wire n926_o;
  wire n927_o;
  wire n928_o;
  wire n929_o;
  wire n930_o;
  wire n931_o;
  wire n932_o;
  wire n933_o;
  wire n934_o;
  wire n935_o;
  wire n936_o;
  wire n937_o;
  wire n938_o;
  wire n939_o;
  wire n940_o;
  wire n941_o;
  wire n942_o;
  wire n943_o;
  wire n944_o;
  wire n945_o;
  wire n946_o;
  wire n947_o;
  wire n948_o;
  wire n949_o;
  wire n950_o;
  wire n951_o;
  wire n952_o;
  wire [7:0] n953_o;
  assign av = n897_o; //(module output)
  assign o = n901_o; //(module output)
  /* generated.vhdl:1555:12  */
  assign s = n916_q; // (signal)
  /* generated.vhdl:1555:15  */
  assign sn = n867_o; // (signal)
  /* generated.vhdl:1557:12  */
  assign rxs = rx_sync_o; // (signal)
  /* generated.vhdl:1557:17  */
  assign rxf = rxf_edge_o; // (signal)
  /* generated.vhdl:1558:12  */
  assign rx_en = rxen_o; // (signal)
  /* generated.vhdl:1560:12  */
  assign cdr = n907_o; // (signal)
  /* generated.vhdl:1560:17  */
  assign cd = clkif_cy; // (signal)
  /* generated.vhdl:1562:12  */
  assign bc = n911_o; // (signal)
  /* generated.vhdl:1562:16  */
  assign bcff = n917_q; // (signal)
  /* generated.vhdl:1563:12  */
  assign d = n914_o; // (signal)
  /* generated.vhdl:1563:15  */
  assign dff = n918_q; // (signal)
  /* generated.vhdl:1566:9  */
  sync2 rx_sync (
    .clk(clk),
    .rst(rst),
    .i(rx),
    .o(rx_sync_o));
  /* generated.vhdl:1573:9  */
  edger_444d4678962b430a220e65fc651441febdde9a5b rxf_edge (
    .clk(clk),
    .rst(rst),
    .i(rxs),
    .o(rxf_edge_o));
  /* generated.vhdl:1583:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e rxen (
    .clk(clk),
    .s(rxf),
    .r(cdr),
    .o(rxen_o));
  /* generated.vhdl:1592:9  */
  uartclkif clkif (
    .clk(clk),
    .rst(rst),
    .en(rx_en),
    .ticks(ticks),
    .cx(),
    .cy(clkif_cy));
  /* generated.vhdl:1622:17  */
  assign n821_o = s == 4'b0000;
  /* generated.vhdl:1623:39  */
  assign n823_o = rxf ? 4'b0010 : 4'b0001;
  /* generated.vhdl:1623:17  */
  assign n826_o = s == 4'b0001;
  /* generated.vhdl:1624:38  */
  assign n828_o = cd ? 4'b0011 : 4'b0010;
  /* generated.vhdl:1624:17  */
  assign n831_o = s == 4'b0010;
  /* generated.vhdl:1625:48  */
  assign n833_o = ~rxs;
  /* generated.vhdl:1625:39  */
  assign n834_o = n833_o ? 4'b0100 : 4'b0000;
  /* generated.vhdl:1625:17  */
  assign n837_o = s == 4'b0011;
  /* generated.vhdl:1626:38  */
  assign n839_o = cd ? 4'b0101 : 4'b0100;
  /* generated.vhdl:1626:17  */
  assign n842_o = s == 4'b0100;
  /* generated.vhdl:1627:49  */
  assign n845_o = bcff == 3'b111;
  /* generated.vhdl:1627:39  */
  assign n846_o = n845_o ? 4'b0110 : 4'b0100;
  /* generated.vhdl:1627:17  */
  assign n849_o = s == 4'b0101;
  /* generated.vhdl:1628:38  */
  assign n851_o = cd ? 4'b0111 : 4'b0110;
  /* generated.vhdl:1628:17  */
  assign n854_o = s == 4'b0110;
  /* generated.vhdl:1629:39  */
  assign n856_o = rxs ? 4'b1000 : 4'b0000;
  /* generated.vhdl:1629:17  */
  assign n859_o = s == 4'b0111;
  /* generated.vhdl:1630:39  */
  assign n861_o = ack ? 4'b0000 : 4'b1000;
  /* generated.vhdl:1630:17  */
  assign n864_o = s == 4'b1000;
  assign n865_o = {n864_o, n859_o, n854_o, n849_o, n842_o, n837_o, n831_o, n826_o, n821_o};
  /* generated.vhdl:1621:13  */
  always @*
    case (n865_o)
      9'b100000000: n867_o = n861_o;
      9'b010000000: n867_o = n856_o;
      9'b001000000: n867_o = n851_o;
      9'b000100000: n867_o = n846_o;
      9'b000010000: n867_o = n839_o;
      9'b000001000: n867_o = n834_o;
      9'b000000100: n867_o = n828_o;
      9'b000000010: n867_o = n823_o;
      9'b000000001: n867_o = 4'b0001;
      default: n867_o = s;
    endcase
  /* generated.vhdl:1646:17  */
  assign n871_o = s == 4'b0000;
  /* generated.vhdl:1650:17  */
  assign n873_o = s == 4'b0001;
  /* generated.vhdl:1651:17  */
  assign n875_o = s == 4'b0010;
  /* generated.vhdl:1652:17  */
  assign n877_o = s == 4'b0011;
  /* generated.vhdl:1653:17  */
  assign n879_o = s == 4'b0100;
  /* generated.vhdl:1655:32  */
  assign n881_o = bcff + 3'b001;
  /* generated.vhdl:1654:17  */
  assign n886_o = s == 4'b0101;
  /* generated.vhdl:1657:17  */
  assign n888_o = s == 4'b0110;
  /* generated.vhdl:1658:17  */
  assign n890_o = s == 4'b0111;
  /* generated.vhdl:1660:17  */
  assign n892_o = s == 4'b1000;
  assign n893_o = {n892_o, n890_o, n888_o, n886_o, n879_o, n877_o, n875_o, n873_o, n871_o};
  /* generated.vhdl:1645:13  */
  always @*
    case (n893_o)
      9'b100000000: n897_o = 1'b1;
      9'b010000000: n897_o = 1'b0;
      9'b001000000: n897_o = 1'b0;
      9'b000100000: n897_o = 1'b0;
      9'b000010000: n897_o = 1'b0;
      9'b000001000: n897_o = 1'b0;
      9'b000000100: n897_o = 1'b0;
      9'b000000010: n897_o = 1'b0;
      9'b000000001: n897_o = 1'b0;
      default: n897_o = 1'bX;
    endcase
  /* generated.vhdl:1645:13  */
  always @*
    case (n893_o)
      9'b100000000: n901_o = dff;
      9'b010000000: n901_o = 8'b00000000;
      9'b001000000: n901_o = 8'b00000000;
      9'b000100000: n901_o = 8'b00000000;
      9'b000010000: n901_o = 8'b00000000;
      9'b000001000: n901_o = 8'b00000000;
      9'b000000100: n901_o = 8'b00000000;
      9'b000000010: n901_o = 8'b00000000;
      9'b000000001: n901_o = 8'b00000000;
      default: n901_o = 8'bX;
    endcase
  /* generated.vhdl:1645:13  */
  always @*
    case (n893_o)
      9'b100000000: n907_o = 1'b0;
      9'b010000000: n907_o = 1'b1;
      9'b001000000: n907_o = 1'b0;
      9'b000100000: n907_o = 1'b0;
      9'b000010000: n907_o = 1'b0;
      9'b000001000: n907_o = 1'b0;
      9'b000000100: n907_o = 1'b0;
      9'b000000010: n907_o = 1'b0;
      9'b000000001: n907_o = 1'b1;
      default: n907_o = 1'bX;
    endcase
  /* generated.vhdl:1645:13  */
  always @*
    case (n893_o)
      9'b100000000: n911_o = bcff;
      9'b010000000: n911_o = bcff;
      9'b001000000: n911_o = bcff;
      9'b000100000: n911_o = n881_o;
      9'b000010000: n911_o = bcff;
      9'b000001000: n911_o = bcff;
      9'b000000100: n911_o = bcff;
      9'b000000010: n911_o = bcff;
      9'b000000001: n911_o = 3'b000;
      default: n911_o = 3'bX;
    endcase
  /* generated.vhdl:1645:13  */
  always @*
    case (n893_o)
      9'b100000000: n914_o = dff;
      9'b010000000: n914_o = dff;
      9'b001000000: n914_o = dff;
      9'b000100000: n914_o = n953_o;
      9'b000010000: n914_o = dff;
      9'b000001000: n914_o = dff;
      9'b000000100: n914_o = dff;
      9'b000000010: n914_o = dff;
      9'b000000001: n914_o = 8'b00000000;
      default: n914_o = 8'bX;
    endcase
  /* generated.vhdl:1611:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n916_q <= 4'b0000;
    else
      n916_q <= sn;
  /* generated.vhdl:1611:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n917_q <= 3'b000;
    else
      n917_q <= bc;
  /* generated.vhdl:1611:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n918_q <= 8'b00000000;
    else
      n918_q <= d;
  /* generated.vhdl:1656:21  */
  assign n919_o = bcff[2]; // extract
  /* generated.vhdl:1656:21  */
  assign n920_o = ~n919_o;
  /* generated.vhdl:1656:21  */
  assign n921_o = bcff[1]; // extract
  /* generated.vhdl:1656:21  */
  assign n922_o = ~n921_o;
  /* generated.vhdl:1656:21  */
  assign n923_o = n920_o & n922_o;
  /* generated.vhdl:1656:21  */
  assign n924_o = n920_o & n921_o;
  /* generated.vhdl:1656:21  */
  assign n925_o = n919_o & n922_o;
  /* generated.vhdl:1656:21  */
  assign n926_o = n919_o & n921_o;
  /* generated.vhdl:1656:21  */
  assign n927_o = bcff[0]; // extract
  /* generated.vhdl:1656:21  */
  assign n928_o = ~n927_o;
  /* generated.vhdl:1656:21  */
  assign n929_o = n923_o & n928_o;
  /* generated.vhdl:1656:21  */
  assign n930_o = n923_o & n927_o;
  /* generated.vhdl:1656:21  */
  assign n931_o = n924_o & n928_o;
  /* generated.vhdl:1656:21  */
  assign n932_o = n924_o & n927_o;
  /* generated.vhdl:1656:21  */
  assign n933_o = n925_o & n928_o;
  /* generated.vhdl:1656:21  */
  assign n934_o = n925_o & n927_o;
  /* generated.vhdl:1656:21  */
  assign n935_o = n926_o & n928_o;
  /* generated.vhdl:1656:21  */
  assign n936_o = n926_o & n927_o;
  /* generated.vhdl:1606:13  */
  assign n937_o = dff[0]; // extract
  /* generated.vhdl:1656:21  */
  assign n938_o = n929_o ? rxs : n937_o;
  assign n939_o = dff[1]; // extract
  /* generated.vhdl:1656:21  */
  assign n940_o = n930_o ? rxs : n939_o;
  assign n941_o = dff[2]; // extract
  /* generated.vhdl:1656:21  */
  assign n942_o = n931_o ? rxs : n941_o;
  assign n943_o = dff[3]; // extract
  /* generated.vhdl:1656:21  */
  assign n944_o = n932_o ? rxs : n943_o;
  assign n945_o = dff[4]; // extract
  /* generated.vhdl:1656:21  */
  assign n946_o = n933_o ? rxs : n945_o;
  assign n947_o = dff[5]; // extract
  /* generated.vhdl:1656:21  */
  assign n948_o = n934_o ? rxs : n947_o;
  assign n949_o = dff[6]; // extract
  /* generated.vhdl:1656:21  */
  assign n950_o = n935_o ? rxs : n949_o;
  assign n951_o = dff[7]; // extract
  /* generated.vhdl:1656:21  */
  assign n952_o = n936_o ? rxs : n951_o;
  assign n953_o = {n952_o, n950_o, n948_o, n946_o, n944_o, n942_o, n940_o, n938_o};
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
  wire n697_o;
  wire [2:0] n699_o;
  wire n702_o;
  wire n704_o;
  wire n707_o;
  wire [2:0] n708_o;
  wire n711_o;
  wire [2:0] n713_o;
  wire n716_o;
  wire [2:0] n718_o;
  wire n721_o;
  wire n723_o;
  wire [6:0] n724_o;
  reg [2:0] n728_o;
  wire n732_o;
  wire n734_o;
  wire [8:0] n736_o;
  wire [9:0] n738_o;
  wire n740_o;
  wire [7:0] n742_o;
  wire [3:0] n744_o;
  wire n748_o;
  wire n750_o;
  wire n752_o;
  wire n754_o;
  wire [6:0] n755_o;
  reg n758_o;
  reg n762_o;
  reg n769_o;
  reg [9:0] n771_o;
  reg [7:0] n773_o;
  reg n775_o;
  reg [2:0] n777_q;
  reg [9:0] n778_q;
  reg [7:0] n779_q;
  reg n780_q;
  wire n781_o;
  wire n782_o;
  wire n783_o;
  wire n784_o;
  wire n785_o;
  wire n786_o;
  wire n787_o;
  wire n788_o;
  wire n789_o;
  wire n790_o;
  wire [1:0] n791_o;
  reg n792_o;
  wire [1:0] n793_o;
  reg n794_o;
  wire n795_o;
  wire n796_o;
  wire n797_o;
  wire n798_o;
  wire n799_o;
  wire n800_o;
  assign tx = txff; //(module output)
  assign rdy = n758_o; //(module output)
  assign fin = n762_o; //(module output)
  /* generated.vhdl:1703:12  */
  assign s = n777_q; // (signal)
  /* generated.vhdl:1703:15  */
  assign sn = n728_o; // (signal)
  /* generated.vhdl:1705:12  */
  assign cx = clkif_cx; // (signal)
  /* generated.vhdl:1705:16  */
  assign txen = n769_o; // (signal)
  /* generated.vhdl:1707:12  */
  assign idly = ishift_o; // (signal)
  /* generated.vhdl:1709:12  */
  assign id = n771_o; // (signal)
  /* generated.vhdl:1709:16  */
  assign idff = n778_q; // (signal)
  /* generated.vhdl:1710:12  */
  assign c = n773_o; // (signal)
  /* generated.vhdl:1710:15  */
  assign cff = n779_q; // (signal)
  /* generated.vhdl:1711:12  */
  assign txn = n775_o; // (signal)
  /* generated.vhdl:1711:17  */
  assign txff = n780_q; // (signal)
  /* generated.vhdl:1714:9  */
  n_shift_1_8 ishift (
    .clk(clk),
    .rst(rst),
    .i(i),
    .o(ishift_o));
  /* generated.vhdl:1727:9  */
  uartclkif clkif (
    .clk(clk),
    .rst(rst),
    .en(txen),
    .ticks(ticks),
    .cx(clkif_cx),
    .cy());
  /* generated.vhdl:1756:17  */
  assign n697_o = s == 3'b000;
  /* generated.vhdl:1757:38  */
  assign n699_o = en ? 3'b010 : 3'b001;
  /* generated.vhdl:1757:17  */
  assign n702_o = s == 3'b001;
  /* generated.vhdl:1758:17  */
  assign n704_o = s == 3'b010;
  /* generated.vhdl:1759:48  */
  assign n707_o = cff == 8'b00001001;
  /* generated.vhdl:1759:39  */
  assign n708_o = n707_o ? 3'b101 : 3'b100;
  /* generated.vhdl:1759:17  */
  assign n711_o = s == 3'b011;
  /* generated.vhdl:1760:38  */
  assign n713_o = cx ? 3'b011 : 3'b100;
  /* generated.vhdl:1760:17  */
  assign n716_o = s == 3'b100;
  /* generated.vhdl:1761:38  */
  assign n718_o = cx ? 3'b110 : 3'b101;
  /* generated.vhdl:1761:17  */
  assign n721_o = s == 3'b101;
  /* generated.vhdl:1762:17  */
  assign n723_o = s == 3'b110;
  assign n724_o = {n723_o, n721_o, n716_o, n711_o, n704_o, n702_o, n697_o};
  /* generated.vhdl:1755:13  */
  always @*
    case (n724_o)
      7'b1000000: n728_o = 3'b000;
      7'b0100000: n728_o = n718_o;
      7'b0010000: n728_o = n713_o;
      7'b0001000: n728_o = n708_o;
      7'b0000100: n728_o = 3'b011;
      7'b0000010: n728_o = n699_o;
      7'b0000001: n728_o = 3'b001;
      default: n728_o = s;
    endcase
  /* generated.vhdl:1779:17  */
  assign n732_o = s == 3'b000;
  /* generated.vhdl:1782:17  */
  assign n734_o = s == 3'b001;
  /* generated.vhdl:1785:31  */
  assign n736_o = {1'b1, idly};
  /* generated.vhdl:1785:38  */
  assign n738_o = {n736_o, 1'b0};
  /* generated.vhdl:1784:17  */
  assign n740_o = s == 3'b010;
  /* generated.vhdl:1787:30  */
  assign n742_o = cff + 8'b00000001;
  /* generated.vhdl:1788:33  */
  assign n744_o = cff[3:0];  // trunc
  /* generated.vhdl:1786:17  */
  assign n748_o = s == 3'b011;
  /* generated.vhdl:1789:17  */
  assign n750_o = s == 3'b100;
  /* generated.vhdl:1790:17  */
  assign n752_o = s == 3'b101;
  /* generated.vhdl:1791:17  */
  assign n754_o = s == 3'b110;
  assign n755_o = {n754_o, n752_o, n750_o, n748_o, n740_o, n734_o, n732_o};
  /* generated.vhdl:1778:13  */
  always @*
    case (n755_o)
      7'b1000000: n758_o = 1'b0;
      7'b0100000: n758_o = 1'b0;
      7'b0010000: n758_o = 1'b0;
      7'b0001000: n758_o = 1'b0;
      7'b0000100: n758_o = 1'b0;
      7'b0000010: n758_o = 1'b1;
      7'b0000001: n758_o = 1'b0;
      default: n758_o = 1'b0;
    endcase
  /* generated.vhdl:1778:13  */
  always @*
    case (n755_o)
      7'b1000000: n762_o = 1'b1;
      7'b0100000: n762_o = 1'b0;
      7'b0010000: n762_o = 1'b0;
      7'b0001000: n762_o = 1'b0;
      7'b0000100: n762_o = 1'b0;
      7'b0000010: n762_o = 1'b0;
      7'b0000001: n762_o = 1'b0;
      default: n762_o = 1'b0;
    endcase
  /* generated.vhdl:1778:13  */
  always @*
    case (n755_o)
      7'b1000000: n769_o = 1'b0;
      7'b0100000: n769_o = 1'b1;
      7'b0010000: n769_o = 1'b1;
      7'b0001000: n769_o = 1'b1;
      7'b0000100: n769_o = 1'b1;
      7'b0000010: n769_o = 1'b0;
      7'b0000001: n769_o = 1'b0;
      default: n769_o = 1'b0;
    endcase
  /* generated.vhdl:1778:13  */
  always @*
    case (n755_o)
      7'b1000000: n771_o = idff;
      7'b0100000: n771_o = idff;
      7'b0010000: n771_o = idff;
      7'b0001000: n771_o = idff;
      7'b0000100: n771_o = n738_o;
      7'b0000010: n771_o = idff;
      7'b0000001: n771_o = idff;
      default: n771_o = idff;
    endcase
  /* generated.vhdl:1778:13  */
  always @*
    case (n755_o)
      7'b1000000: n773_o = cff;
      7'b0100000: n773_o = cff;
      7'b0010000: n773_o = cff;
      7'b0001000: n773_o = n742_o;
      7'b0000100: n773_o = cff;
      7'b0000010: n773_o = cff;
      7'b0000001: n773_o = 8'b00000000;
      default: n773_o = cff;
    endcase
  /* generated.vhdl:1778:13  */
  always @*
    case (n755_o)
      7'b1000000: n775_o = txff;
      7'b0100000: n775_o = txff;
      7'b0010000: n775_o = txff;
      7'b0001000: n775_o = n800_o;
      7'b0000100: n775_o = txff;
      7'b0000010: n775_o = txff;
      7'b0000001: n775_o = 1'b1;
      default: n775_o = txff;
    endcase
  /* generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n777_q <= 3'b000;
    else
      n777_q <= sn;
  /* generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n778_q <= 10'b0000000000;
    else
      n778_q <= id;
  /* generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n779_q <= 8'b00000000;
    else
      n779_q <= c;
  /* generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n780_q <= 1'b1;
    else
      n780_q <= txn;
  /* generated.vhdl:1733:23  */
  assign n781_o = idff[0]; // extract
  /* generated.vhdl:1723:24  */
  assign n782_o = idff[1]; // extract
  /* generated.vhdl:1697:9  */
  assign n783_o = idff[2]; // extract
  /* generated.vhdl:1696:9  */
  assign n784_o = idff[3]; // extract
  /* generated.vhdl:1691:9  */
  assign n785_o = idff[4]; // extract
  assign n786_o = idff[5]; // extract
  assign n787_o = idff[6]; // extract
  assign n788_o = idff[7]; // extract
  assign n789_o = idff[8]; // extract
  /* generated.vhdl:1788:33  */
  assign n790_o = idff[9]; // extract
  /* generated.vhdl:1788:32  */
  assign n791_o = n744_o[1:0]; // extract
  /* generated.vhdl:1788:32  */
  always @*
    case (n791_o)
      2'b00: n792_o = n781_o;
      2'b01: n792_o = n782_o;
      2'b10: n792_o = n783_o;
      2'b11: n792_o = n784_o;
    endcase
  /* generated.vhdl:1788:32  */
  assign n793_o = n744_o[1:0]; // extract
  /* generated.vhdl:1788:32  */
  always @*
    case (n793_o)
      2'b00: n794_o = n785_o;
      2'b01: n794_o = n786_o;
      2'b10: n794_o = n787_o;
      2'b11: n794_o = n788_o;
    endcase
  /* generated.vhdl:1738:9  */
  assign n795_o = n744_o[0]; // extract
  /* generated.vhdl:1788:32  */
  assign n796_o = n795_o ? n790_o : n789_o;
  /* generated.vhdl:1740:13  */
  assign n797_o = n744_o[2]; // extract
  /* generated.vhdl:1788:32  */
  assign n798_o = n797_o ? n794_o : n792_o;
  /* generated.vhdl:1740:13  */
  assign n799_o = n744_o[3]; // extract
  /* generated.vhdl:1788:32  */
  assign n800_o = n799_o ? n796_o : n798_o;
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
  localparam n618_o = 1'b0;
  localparam [7:0] n619_o = 8'b00000000;
  wire n622_o;
  wire in_gpsmi_n2_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n2_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n2_gpsmi_gpsmi_u;
  localparam n623_o = 1'b0;
  localparam [7:0] n624_o = 8'b00000000;
  wire n627_o;
  wire in_gpsmi_n3_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n3_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n3_gpsmi_gpsmi_u;
  localparam n628_o = 1'b0;
  localparam [7:0] n629_o = 8'b00000000;
  wire n632_o;
  wire in_gpsmi_n4_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n4_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n4_gpsmi_gpsmi_u;
  localparam n633_o = 1'b0;
  localparam [7:0] n634_o = 8'b00000000;
  wire n637_o;
  wire in_gpsmi_n5_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n5_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n5_gpsmi_gpsmi_u;
  localparam n638_o = 1'b0;
  localparam [7:0] n639_o = 8'b00000000;
  wire n642_o;
  wire in_gpsmi_n6_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n6_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n6_gpsmi_gpsmi_u;
  localparam n643_o = 1'b0;
  localparam [7:0] n644_o = 8'b00000000;
  wire n647_o;
  wire out_gpsmi_n1_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n1_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n1_gpsmi_gpsmi_u;
  wire n648_o;
  wire [7:0] n649_o;
  localparam n651_o = 1'b0;
  wire out_gpsmi_n2_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n2_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n2_gpsmi_gpsmi_u;
  wire n652_o;
  wire [7:0] n653_o;
  localparam n655_o = 1'b0;
  wire out_gpsmi_n3_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n3_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n3_gpsmi_gpsmi_u;
  wire n656_o;
  wire [7:0] n657_o;
  localparam n659_o = 1'b0;
  wire out_gpsmi_n4_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n4_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n4_gpsmi_gpsmi_u;
  wire n660_o;
  wire [7:0] n661_o;
  localparam n663_o = 1'b0;
  wire out_gpsmi_n5_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n5_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n5_gpsmi_gpsmi_u;
  wire n664_o;
  wire [7:0] n665_o;
  localparam n667_o = 1'b0;
  wire out_gpsmi_n6_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n6_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n6_gpsmi_gpsmi_u;
  wire n668_o;
  wire [7:0] n669_o;
  localparam n671_o = 1'b0;
  wire [47:0] n672_o;
  wire [5:0] n673_o;
  wire [5:0] n674_o;
  assign gpsmi_mm_o = n672_o; //(module output)
  assign gpsmi_mm_n = n673_o; //(module output)
  assign gpsmi_o = n674_o; //(module output)
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n1_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n618_o),
    .gpsmi_mm_i(n619_o),
    .gpsmi_i(n622_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n1_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n1_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n622_o = gpsmi_i[0]; // extract
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n2_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n623_o),
    .gpsmi_mm_i(n624_o),
    .gpsmi_i(n627_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n2_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n2_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n627_o = gpsmi_i[1]; // extract
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n3_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n628_o),
    .gpsmi_mm_i(n629_o),
    .gpsmi_i(n632_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n3_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n3_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n632_o = gpsmi_i[2]; // extract
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n4_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n633_o),
    .gpsmi_mm_i(n634_o),
    .gpsmi_i(n637_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n4_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n4_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n637_o = gpsmi_i[3]; // extract
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n5_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n638_o),
    .gpsmi_mm_i(n639_o),
    .gpsmi_i(n642_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n5_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n5_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n642_o = gpsmi_i[4]; // extract
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n6_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n643_o),
    .gpsmi_mm_i(n644_o),
    .gpsmi_i(n647_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n6_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n6_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n647_o = gpsmi_i[5]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n1_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n648_o),
    .gpsmi_mm_i(n649_o),
    .gpsmi_i(n651_o),
    .gpsmi_o(out_gpsmi_n1_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n648_o = gpsmi_mm_u[0]; // extract
  /* generated.vhdl:3717:41  */
  assign n649_o = gpsmi_mm_i[47:40]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n2_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n652_o),
    .gpsmi_mm_i(n653_o),
    .gpsmi_i(n655_o),
    .gpsmi_o(out_gpsmi_n2_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n652_o = gpsmi_mm_u[1]; // extract
  /* generated.vhdl:3717:41  */
  assign n653_o = gpsmi_mm_i[39:32]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n3_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n656_o),
    .gpsmi_mm_i(n657_o),
    .gpsmi_i(n659_o),
    .gpsmi_o(out_gpsmi_n3_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n656_o = gpsmi_mm_u[2]; // extract
  /* generated.vhdl:3717:41  */
  assign n657_o = gpsmi_mm_i[31:24]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n4_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n660_o),
    .gpsmi_mm_i(n661_o),
    .gpsmi_i(n663_o),
    .gpsmi_o(out_gpsmi_n4_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n660_o = gpsmi_mm_u[3]; // extract
  /* generated.vhdl:3717:41  */
  assign n661_o = gpsmi_mm_i[23:16]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n5_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n664_o),
    .gpsmi_mm_i(n665_o),
    .gpsmi_i(n667_o),
    .gpsmi_o(out_gpsmi_n5_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n664_o = gpsmi_mm_u[4]; // extract
  /* generated.vhdl:3717:41  */
  assign n665_o = gpsmi_mm_i[15:8]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n6_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n668_o),
    .gpsmi_mm_i(n669_o),
    .gpsmi_i(n671_o),
    .gpsmi_o(out_gpsmi_n6_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n668_o = gpsmi_mm_u[5]; // extract
  /* generated.vhdl:3717:41  */
  assign n669_o = gpsmi_mm_i[7:0]; // extract
  /* generated.vhdl:4979:13  */
  assign n672_o = {in_gpsmi_n1_gpsmi_gpsmi_mm_o, in_gpsmi_n2_gpsmi_gpsmi_mm_o, in_gpsmi_n3_gpsmi_gpsmi_mm_o, in_gpsmi_n4_gpsmi_gpsmi_mm_o, in_gpsmi_n5_gpsmi_gpsmi_mm_o, in_gpsmi_n6_gpsmi_gpsmi_mm_o};
  /* generated.vhdl:4978:13  */
  assign n673_o = {in_gpsmi_n6_gpsmi_gpsmi_u, in_gpsmi_n5_gpsmi_gpsmi_u, in_gpsmi_n4_gpsmi_gpsmi_u, in_gpsmi_n3_gpsmi_gpsmi_u, in_gpsmi_n2_gpsmi_gpsmi_u, in_gpsmi_n1_gpsmi_gpsmi_u};
  /* generated.vhdl:4975:13  */
  assign n674_o = {out_gpsmi_n6_gpsmi_gpsmi_o, out_gpsmi_n5_gpsmi_gpsmi_o, out_gpsmi_n4_gpsmi_gpsmi_o, out_gpsmi_n3_gpsmi_gpsmi_o, out_gpsmi_n2_gpsmi_gpsmi_o, out_gpsmi_n1_gpsmi_gpsmi_o};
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
  wire [7:0] n600_o;
  wire [7:0] n601_o;
  wire [15:0] n602_o;
  wire [7:0] n603_o;
  wire [23:0] n604_o;
  wire [1:0] n610_o;
  wire n611_o;
  wire n612_o;
  wire [23:0] n613_o;
  reg [23:0] n614_q;
  assign rx_ack = msui; //(module output)
  assign ux_ticks = n614_q; //(module output)
  assign tx_en = mmmu; //(module output)
  assign tx_i = mmmo; //(module output)
  assign mmstp = n610_o; //(module output)
  assign mustp = n612_o; //(module output)
  assign mmsu = rxu; //(module output)
  assign mmmi = rx_o; //(module output)
  /* generated.vhdl:4409:12  */
  assign txu = rxavedge_o; // (signal)
  /* generated.vhdl:4409:17  */
  assign rxu = txrdyedge_o; // (signal)
  /* generated.vhdl:4411:5  */
  edger_618693d4c2afb4e3ef2e619ba31282512d1bc813 txrdyedge (
    .clk(clk),
    .rst(rst),
    .i(rx_av),
    .o(txrdyedge_o));
  /* generated.vhdl:4422:5  */
  edger_5040372d2656ec5c7d07bb1171905cc70d066a1a rxavedge (
    .clk(clk),
    .rst(rst),
    .i(tx_rdy),
    .o(rxavedge_o));
  /* generated.vhdl:4439:33  */
  assign n600_o = mmmc[23:16]; // extract
  /* generated.vhdl:4439:43  */
  assign n601_o = mmmc[15:8]; // extract
  /* generated.vhdl:4439:37  */
  assign n602_o = {n600_o, n601_o};
  /* generated.vhdl:4439:53  */
  assign n603_o = mmmc[7:0]; // extract
  /* generated.vhdl:4439:47  */
  assign n604_o = {n602_o, n603_o};
  /* generated.vhdl:4447:21  */
  assign n610_o = {tx_rdy, rx_av};
  /* generated.vhdl:4448:18  */
  assign n611_o = txu | tx_fin;
  /* generated.vhdl:4448:28  */
  assign n612_o = n611_o | rxu;
  /* generated.vhdl:4437:9  */
  assign n613_o = mmuc ? n604_o : n614_q;
  /* generated.vhdl:4437:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n614_q <= 24'b000000000000000011101010;
    else
      n614_q <= n613_o;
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
  wire n403_o;
  wire n404_o;
  wire [1:0] o_dff_o;
  wire enfedge_o;
  wire [1:0] phaseif_p_o;
  wire [1:0] phaseif_p_advp;
  wire phaseif_p_adv;
  wire [4:0] n407_o;
  wire [1:0] n410_o;
  wire n412_o;
  wire n413_o;
  wire [1:0] n416_o;
  wire n418_o;
  wire n419_o;
  wire [1:0] n422_o;
  wire n424_o;
  wire n425_o;
  wire n427_o;
  wire n428_o;
  wire n429_o;
  wire n430_o;
  wire n431_o;
  wire n432_o;
  wire n433_o;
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
  wire [1:0] n434_o;
  wire [1:0] n435_o;
  wire n436_o;
  wire n437_o;
  wire [2:0] n441_o;
  wire [7:0] n442_o;
  wire [7:0] n443_o;
  wire [7:0] mmiob_mmmo;
  wire [255:0] mmiob_mm_o;
  wire [31:0] mmiob_mmuo;
  wire [7:0] mmiob_mmapo;
  wire [7:0] mmiob_mmbpo;
  wire [7:0] n481_o;
  wire n482_o;
  wire [7:0] n483_o;
  wire n484_o;
  wire [7:0] n485_o;
  wire n486_o;
  wire [7:0] n487_o;
  wire n488_o;
  wire [7:0] n489_o;
  wire n490_o;
  wire [7:0] n491_o;
  wire n492_o;
  wire [7:0] n493_o;
  wire n494_o;
  wire [7:0] n495_o;
  wire n496_o;
  wire [7:0] n497_o;
  wire n498_o;
  wire [7:0] n499_o;
  wire n500_o;
  wire [7:0] n501_o;
  wire n502_o;
  wire [7:0] n503_o;
  wire n504_o;
  wire [7:0] n505_o;
  wire n506_o;
  wire [7:0] n507_o;
  wire n508_o;
  wire [7:0] n509_o;
  wire n510_o;
  wire [7:0] n511_o;
  wire n512_o;
  wire [7:0] n513_o;
  wire n514_o;
  wire [7:0] n515_o;
  wire n516_o;
  wire [7:0] n517_o;
  wire n518_o;
  wire [7:0] n519_o;
  wire n520_o;
  wire n521_o;
  wire [7:0] n522_o;
  wire n523_o;
  wire [5:0] n524_o;
  wire n525_o;
  wire n526_o;
  wire bitwise_mmm_mmsu;
  wire [7:0] bitwise_mmm_mmmq;
  wire n527_o;
  wire [7:0] n529_o;
  wire [7:0] n530_o;
  wire [7:0] n531_o;
  wire [1:0] arif_flag;
  wire [7:0] arif_addr_a;
  wire [7:0] arif_addr_b;
  wire [1:0] arif_ins_o_depth0;
  wire [1:0] arif_ins_o_depth1;
  wire [3:0] arif_ins_o_cmd;
  wire [7:0] arif_ins_o_param0;
  wire [7:0] arif_ins_o_param1;
  wire [1:0] n536_o;
  wire [1:0] n537_o;
  wire [3:0] n538_o;
  wire [7:0] n539_o;
  wire [7:0] n540_o;
  wire [23:0] n541_o;
  wire [7:0] smif_doe;
  wire [7:0] smif_dmo;
  wire [1:0] smif_ins_depth0;
  wire [1:0] smif_ins_depth1;
  wire [3:0] smif_ins_cmd;
  wire [7:0] smif_ins_param0;
  wire [7:0] smif_ins_param1;
  wire [23:0] n545_o;
  wire [15:0] pcif_pc;
  wire [1:0] exu_pc_cmd;
  wire [15:0] exu_pc_ovr;
  wire [1:0] exu_reg_cmd;
  wire [7:0] exu_reg_addr;
  wire [7:0] exu_reg_din;
  wire [1:0] n553_o;
  wire [1:0] n554_o;
  wire [3:0] n555_o;
  wire [7:0] n556_o;
  wire [7:0] n557_o;
  wire n559_o;
  wire n560_o;
  wire n561_o;
  wire n562_o;
  wire [255:0] n569_o;
  wire [31:0] n576_o;
  wire [255:0] n582_o;
  wire [31:0] n587_o;
  assign o = o_dff_o; //(module output)
  assign doe = smif_doe; //(module output)
  assign dmo = smif_dmo; //(module output)
  assign exo = regb_exo; //(module output)
  assign mmoo = n582_o; //(module output)
  assign muoo = n587_o; //(module output)
  assign ms0w0 = regb_ms0w0; //(module output)
  assign ms0a0 = regb_ms0a0; //(module output)
  assign ms0i0 = regb_ms0i0; //(module output)
  assign ms0w1 = regb_ms0w1; //(module output)
  assign ms0a1 = regb_ms0a1; //(module output)
  assign ms0i1 = regb_ms0i1; //(module output)
  assign ms1w0 = regb_ms1w0; //(module output)
  assign ms1a0 = regb_ms1a0; //(module output)
  assign ms1i0 = regb_ms1i0; //(module output)
  assign ms1w1 = regb_ms1w1; //(module output)
  assign ms1a1 = regb_ms1a1; //(module output)
  assign ms1i1 = regb_ms1i1; //(module output)
  assign ss0w0 = regb_ss0w0; //(module output)
  assign ss0a0 = regb_ss0a0; //(module output)
  assign ss0i0 = regb_ss0i0; //(module output)
  assign ss0w1 = regb_ss0w1; //(module output)
  assign ss0a1 = regb_ss0a1; //(module output)
  assign ss0i1 = regb_ss0i1; //(module output)
  assign ss1w0 = regb_ss1w0; //(module output)
  assign ss1a0 = regb_ss1a0; //(module output)
  assign ss1i0 = regb_ss1i0; //(module output)
  assign ss1w1 = regb_ss1w1; //(module output)
  assign ss1a1 = regb_ss1a1; //(module output)
  assign ss1i1 = regb_ss1i1; //(module output)
  /* generated.vhdl:5042:16  */
  assign p = n407_o; // (signal)
  /* generated.vhdl:5044:16  */
  assign advf = n429_o; // (signal)
  /* generated.vhdl:5044:22  */
  assign adva = n431_o; // (signal)
  /* generated.vhdl:5044:28  */
  assign adve = n433_o; // (signal)
  /* generated.vhdl:5045:16  */
  assign pf = n413_o; // (signal)
  /* generated.vhdl:5045:20  */
  assign pa = n419_o; // (signal)
  /* generated.vhdl:5045:24  */
  assign pe = n425_o; // (signal)
  /* generated.vhdl:5047:16  */
  assign enre = enedge_o; // (signal)
  /* generated.vhdl:5047:22  */
  assign enrst = n404_o; // (signal)
  /* generated.vhdl:5047:29  */
  assign ena = enff_o; // (signal)
  /* generated.vhdl:5047:34  */
  assign enu = enfedge_o; // (signal)
  /* generated.vhdl:5049:16  */
  assign rm_cmd = exu_reg_cmd; // (signal)
  /* generated.vhdl:5050:16  */
  assign rm_addr = exu_reg_addr; // (signal)
  /* generated.vhdl:5051:16  */
  assign rm_i = exu_reg_din; // (signal)
  /* generated.vhdl:5052:16  */
  assign rm_o = regb_dout; // (signal)
  /* generated.vhdl:5054:16  */
  assign rp_addr_a = arif_addr_a; // (signal)
  /* generated.vhdl:5055:16  */
  assign rp_addr_b = arif_addr_b; // (signal)
  /* generated.vhdl:5056:16  */
  assign rp_dout_a = regb_dout_a; // (signal)
  /* generated.vhdl:5057:16  */
  assign rp_dout_b = regb_dout_b; // (signal)
  /* generated.vhdl:5060:16  */
  assign pc_cmd = exu_pc_cmd; // (signal)
  /* generated.vhdl:5061:16  */
  assign pc_ovr = exu_pc_ovr; // (signal)
  /* generated.vhdl:5062:16  */
  assign pc_out = pcif_pc; // (signal)
  /* generated.vhdl:5065:16  */
  assign flag = arif_flag; // (signal)
  /* generated.vhdl:5066:16  */
  assign arif_en = n559_o; // (signal)
  /* generated.vhdl:5067:16  */
  assign arif_rst = n560_o; // (signal)
  /* generated.vhdl:5068:16  */
  assign arif_ins_o = n541_o; // (signal)
  /* generated.vhdl:5071:16  */
  assign exu_en = pe; // (signal)
  /* generated.vhdl:5074:16  */
  assign ins_o = n545_o; // (signal)
  /* generated.vhdl:5075:16  */
  assign sif_pre = n562_o; // (signal)
  /* generated.vhdl:5078:16  */
  assign mmmc = regb_mmmc; // (signal)
  /* generated.vhdl:5079:16  */
  assign mmma = regb_mmma; // (signal)
  /* generated.vhdl:5080:16  */
  assign mmmi = regb_mmmi; // (signal)
  /* generated.vhdl:5081:16  */
  assign mmmo = mmiob_mmmo; // (signal)
  /* generated.vhdl:5083:16  */
  assign mmii = n569_o; // (signal)
  /* generated.vhdl:5084:16  */
  assign mmio = mmiob_mm_o; // (signal)
  /* generated.vhdl:5085:16  */
  assign mmui = n576_o; // (signal)
  /* generated.vhdl:5086:16  */
  assign mmuo = mmiob_mmuo; // (signal)
  /* generated.vhdl:5089:16  */
  assign mmapa = regb_mmapa; // (signal)
  /* generated.vhdl:5090:16  */
  assign mmapo = mmiob_mmapo; // (signal)
  /* generated.vhdl:5092:16  */
  assign mmbpa = regb_mmbpa; // (signal)
  /* generated.vhdl:5093:16  */
  assign mmbpo = mmiob_mmbpo; // (signal)
  /* generated.vhdl:5097:9  */
  edgendr_5040372d2656ec5c7d07bb1171905cc70d066a1a enedge (
    .clk(clk),
    .rst(rst),
    .i(en),
    .o(enedge_o));
  /* generated.vhdl:5108:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e enff (
    .clk(clk),
    .s(enre),
    .r(enrst),
    .o(enff_o));
  /* generated.vhdl:5114:22  */
  assign n403_o = |(flag);
  /* generated.vhdl:5114:31  */
  assign n404_o = n403_o | rst;
  /* generated.vhdl:5116:9  */
  den_ffn_2 o_dff (
    .clk(clk),
    .rst(rst),
    .en(ena),
    .i(flag),
    .o(o_dff_o));
  /* generated.vhdl:5127:9  */
  edgendr_618693d4c2afb4e3ef2e619ba31282512d1bc813 enfedge (
    .clk(clk),
    .rst(rst),
    .i(ena),
    .o(enfedge_o));
  /* generated.vhdl:5139:9  */
  fsmphaseif_3_6_5_4 phaseif (
    .clk(clk),
    .rst(rst),
    .en(ena),
    .p_o(phaseif_p_o),
    .p_advp(phaseif_p_advp),
    .p_adv(phaseif_p_adv));
  assign n407_o = {phaseif_p_adv, phaseif_p_advp, phaseif_p_o};
  /* generated.vhdl:5152:26  */
  assign n410_o = p[1:0]; // extract
  /* generated.vhdl:5152:28  */
  assign n412_o = n410_o == 2'b01;
  /* generated.vhdl:5152:19  */
  assign n413_o = n412_o ? 1'b1 : 1'b0;
  /* generated.vhdl:5153:26  */
  assign n416_o = p[1:0]; // extract
  /* generated.vhdl:5153:28  */
  assign n418_o = n416_o == 2'b10;
  /* generated.vhdl:5153:19  */
  assign n419_o = n418_o ? 1'b1 : 1'b0;
  /* generated.vhdl:5154:26  */
  assign n422_o = p[1:0]; // extract
  /* generated.vhdl:5154:28  */
  assign n424_o = n422_o == 2'b11;
  /* generated.vhdl:5154:19  */
  assign n425_o = n424_o ? 1'b1 : 1'b0;
  /* generated.vhdl:5156:20  */
  assign n427_o = p[4]; // extract
  /* generated.vhdl:5156:24  */
  assign n428_o = n427_o & pe;
  /* generated.vhdl:5156:32  */
  assign n429_o = n428_o | enre;
  /* generated.vhdl:5157:19  */
  assign n430_o = p[4]; // extract
  /* generated.vhdl:5157:23  */
  assign n431_o = n430_o & pf;
  /* generated.vhdl:5158:19  */
  assign n432_o = p[4]; // extract
  /* generated.vhdl:5158:23  */
  assign n433_o = n432_o & pa;
  /* generated.vhdl:5162:9  */
  registerbank regb (
    .clk(clk),
    .rst(rst),
    .phase_o(n434_o),
    .phase_advp(n435_o),
    .phase_adv(n436_o),
    .rotate(n437_o),
    .rw(rm_cmd),
    .addr(rm_addr),
    .din(rm_i),
    .addr_a(rp_addr_a),
    .addr_b(rp_addr_b),
    .mmsc(n441_o),
    .mmsa(n442_o),
    .mmsi(n443_o),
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
  assign n434_o = p[1:0]; // extract
  assign n435_o = p[3:2]; // extract
  assign n436_o = p[4]; // extract
  /* generated.vhdl:5167:31  */
  assign n437_o = mmuo[31]; // extract
  /* generated.vhdl:5176:41  */
  assign n441_o = mmio[98:96]; // extract
  /* generated.vhdl:5177:40  */
  assign n442_o = mmio[95:88]; // extract
  /* generated.vhdl:5178:31  */
  assign n443_o = mmio[87:80]; // extract
  /* generated.vhdl:5228:13  */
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
  /* generated.vhdl:5250:49  */
  assign n481_o = mmoi[255:248]; // extract
  /* generated.vhdl:5251:49  */
  assign n482_o = muoi[0]; // extract
  /* generated.vhdl:5250:49  */
  assign n483_o = mmoi[247:240]; // extract
  /* generated.vhdl:5251:49  */
  assign n484_o = muoi[1]; // extract
  /* generated.vhdl:5250:49  */
  assign n485_o = mmoi[239:232]; // extract
  /* generated.vhdl:5251:49  */
  assign n486_o = muoi[2]; // extract
  /* generated.vhdl:5250:49  */
  assign n487_o = mmoi[231:224]; // extract
  /* generated.vhdl:5251:49  */
  assign n488_o = muoi[3]; // extract
  /* generated.vhdl:5250:49  */
  assign n489_o = mmoi[223:216]; // extract
  /* generated.vhdl:5251:49  */
  assign n490_o = muoi[4]; // extract
  /* generated.vhdl:5250:49  */
  assign n491_o = mmoi[215:208]; // extract
  /* generated.vhdl:5251:49  */
  assign n492_o = muoi[5]; // extract
  /* generated.vhdl:5255:49  */
  assign n493_o = mmio[191:184]; // extract
  /* generated.vhdl:5256:49  */
  assign n494_o = mmuo[8]; // extract
  /* generated.vhdl:5255:49  */
  assign n495_o = mmio[183:176]; // extract
  /* generated.vhdl:5256:49  */
  assign n496_o = mmuo[9]; // extract
  /* generated.vhdl:5255:49  */
  assign n497_o = mmio[175:168]; // extract
  /* generated.vhdl:5256:49  */
  assign n498_o = mmuo[10]; // extract
  /* generated.vhdl:5255:49  */
  assign n499_o = mmio[167:160]; // extract
  /* generated.vhdl:5256:49  */
  assign n500_o = mmuo[11]; // extract
  /* generated.vhdl:5255:49  */
  assign n501_o = mmio[159:152]; // extract
  /* generated.vhdl:5256:49  */
  assign n502_o = mmuo[12]; // extract
  /* generated.vhdl:5255:49  */
  assign n503_o = mmio[151:144]; // extract
  /* generated.vhdl:5256:49  */
  assign n504_o = mmuo[13]; // extract
  /* generated.vhdl:5260:39  */
  assign n505_o = mmio[127:120]; // extract
  /* generated.vhdl:5261:39  */
  assign n506_o = mmuo[16]; // extract
  /* generated.vhdl:5262:39  */
  assign n507_o = mmio[119:112]; // extract
  /* generated.vhdl:5263:39  */
  assign n508_o = mmuo[17]; // extract
  /* generated.vhdl:5265:39  */
  assign n509_o = mmoi[111:104]; // extract
  /* generated.vhdl:5266:39  */
  assign n510_o = muoi[18]; // extract
  /* generated.vhdl:5270:46  */
  assign n511_o = mmio[143:136]; // extract
  /* generated.vhdl:5271:46  */
  assign n512_o = mmuo[14]; // extract
  /* generated.vhdl:5270:46  */
  assign n513_o = mmio[135:128]; // extract
  /* generated.vhdl:5271:46  */
  assign n514_o = mmuo[15]; // extract
  /* generated.vhdl:5270:46  */
  assign n515_o = mmio[71:64]; // extract
  /* generated.vhdl:5271:46  */
  assign n516_o = mmuo[23]; // extract
  /* generated.vhdl:5274:39  */
  assign n517_o = mmio[207:200]; // extract
  /* generated.vhdl:5275:39  */
  assign n518_o = mmuo[6]; // extract
  /* generated.vhdl:5277:39  */
  assign n519_o = mmoi[199:192]; // extract
  /* generated.vhdl:5278:39  */
  assign n520_o = muoi[7]; // extract
  /* generated.vhdl:5279:39  */
  assign n521_o = mmuo[7]; // extract
  /* generated.vhdl:5282:39  */
  assign n522_o = mmio[23:16]; // extract
  /* generated.vhdl:5283:39  */
  assign n523_o = mmuo[29]; // extract
  /* generated.vhdl:5286:38  */
  assign n524_o = mmoi[15:10]; // extract
  /* generated.vhdl:5287:39  */
  assign n525_o = muoi[30]; // extract
  /* generated.vhdl:5287:50  */
  assign n526_o = n525_o | enu;
  /* generated.vhdl:5290:13  */
  bitwiseoperationsengine bitwise_mmm (
    .clk(clk),
    .rst(rst),
    .mmmu(n527_o),
    .mmmx(n529_o),
    .mmma(n530_o),
    .mmmb(n531_o),
    .mmsu(bitwise_mmm_mmsu),
    .mmmq(bitwise_mmm_mmmq));
  /* generated.vhdl:5294:33  */
  assign n527_o = mmuo[24]; // extract
  /* generated.vhdl:5296:33  */
  assign n529_o = mmio[63:56]; // extract
  /* generated.vhdl:5297:33  */
  assign n530_o = mmio[55:48]; // extract
  /* generated.vhdl:5298:33  */
  assign n531_o = mmio[47:40]; // extract
  /* generated.vhdl:5307:9  */
  addressresolutionif arif (
    .clk(clk),
    .rst(arif_rst),
    .en(arif_en),
    .din_a(rp_dout_a),
    .din_b(rp_dout_b),
    .ins_i_depth0(n536_o),
    .ins_i_depth1(n537_o),
    .ins_i_cmd(n538_o),
    .ins_i_param0(n539_o),
    .ins_i_param1(n540_o),
    .flag(arif_flag),
    .addr_a(arif_addr_a),
    .addr_b(arif_addr_b),
    .ins_o_depth0(arif_ins_o_depth0),
    .ins_o_depth1(arif_ins_o_depth1),
    .ins_o_cmd(arif_ins_o_cmd),
    .ins_o_param0(arif_ins_o_param0),
    .ins_o_param1(arif_ins_o_param1));
  assign n536_o = ins_o[1:0]; // extract
  assign n537_o = ins_o[3:2]; // extract
  assign n538_o = ins_o[7:4]; // extract
  assign n539_o = ins_o[15:8]; // extract
  assign n540_o = ins_o[23:16]; // extract
  assign n541_o = {arif_ins_o_param1, arif_ins_o_param0, arif_ins_o_cmd, arif_ins_o_depth1, arif_ins_o_depth0};
  /* generated.vhdl:5322:9  */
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
  assign n545_o = {smif_ins_param1, smif_ins_param0, smif_ins_cmd, smif_ins_depth1, smif_ins_depth0};
  /* generated.vhdl:5336:9  */
  programcounterif pcif (
    .clk(clk),
    .rst(rst),
    .cmd(pc_cmd),
    .ovr(pc_ovr),
    .pc(pcif_pc));
  /* generated.vhdl:5345:9  */
  executionunit exu (
    .clk(clk),
    .rst(rst),
    .en(exu_en),
    .reg_dout(rm_o),
    .ins_i_depth0(n553_o),
    .ins_i_depth1(n554_o),
    .ins_i_cmd(n555_o),
    .ins_i_param0(n556_o),
    .ins_i_param1(n557_o),
    .pc_cmd(exu_pc_cmd),
    .pc_ovr(exu_pc_ovr),
    .reg_cmd(exu_reg_cmd),
    .reg_addr(exu_reg_addr),
    .reg_din(exu_reg_din));
  assign n553_o = arif_ins_o[1:0]; // extract
  assign n554_o = arif_ins_o[3:2]; // extract
  assign n555_o = arif_ins_o[7:4]; // extract
  assign n556_o = arif_ins_o[15:8]; // extract
  assign n557_o = arif_ins_o[23:16]; // extract
  /* generated.vhdl:5363:25  */
  assign n559_o = adva | pa;
  /* generated.vhdl:5364:25  */
  assign n560_o = rst | enre;
  /* generated.vhdl:5368:21  */
  assign n561_o = |(pc_cmd);
  /* generated.vhdl:5368:32  */
  assign n562_o = n561_o | adve;
  assign n569_o = {n481_o, n483_o, n485_o, n487_o, n489_o, n491_o, 8'bZ, n519_o, 80'bZ, n509_o, 24'bZ, regb_mmso, 32'bZ, bitwise_mmm_mmmq, 16'bZ, n524_o, o_dff_o, 8'bZ};
  assign n576_o = {1'bZ, n526_o, 2'bZ, bitwise_mmm_mmsu, 4'bZ, regb_mmsu, 3'bZ, n510_o, 10'bZ, n520_o, 1'bZ, n492_o, n490_o, n488_o, n486_o, n484_o, n482_o};
  assign n582_o = {48'bZ, n517_o, 8'bZ, n493_o, n495_o, n497_o, n499_o, n501_o, n503_o, n511_o, n513_o, n505_o, n507_o, 40'bZ, n515_o, 40'bZ, n522_o, 16'bZ};
  assign n587_o = {2'bZ, n523_o, 5'bZ, n516_o, 5'bZ, n508_o, n506_o, n514_o, n512_o, n504_o, n502_o, n500_o, n498_o, n496_o, n494_o, n521_o, n518_o, 6'bZ};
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
  wire n351_o;
  wire n352_o;
  wire [7:0] n353_o;
  wire n355_o;
  wire [7:0] n357_o;
  wire n359_o;
  wire n361_o;
  wire n363_o;
  wire [7:0] n365_o;
  wire n367_o;
  wire n369_o;
  assign rx_ack = n351_o; //(module output)
  assign tx_en = n352_o; //(module output)
  assign tx_i = n353_o; //(module output)
  assign rx_0_av = n355_o; //(module output)
  assign rx_0_o = n357_o; //(module output)
  assign tx_0_fin = n359_o; //(module output)
  assign tx_0_rdy = n361_o; //(module output)
  assign rx_1_av = n363_o; //(module output)
  assign rx_1_o = n365_o; //(module output)
  assign tx_1_fin = n367_o; //(module output)
  assign tx_1_rdy = n369_o; //(module output)
  /* generated.vhdl:4510:9  */
  assign n351_o = sel ? rx_1_ack : rx_0_ack;
  /* generated.vhdl:4510:9  */
  assign n352_o = sel ? tx_1_en : tx_0_en;
  /* generated.vhdl:4510:9  */
  assign n353_o = sel ? tx_1_i : tx_0_i;
  /* generated.vhdl:4510:9  */
  assign n355_o = sel ? 1'b0 : rx_av;
  /* generated.vhdl:4510:9  */
  assign n357_o = sel ? 8'b00000000 : rx_o;
  /* generated.vhdl:4510:9  */
  assign n359_o = sel ? 1'b0 : tx_fin;
  /* generated.vhdl:4510:9  */
  assign n361_o = sel ? 1'b0 : tx_rdy;
  /* generated.vhdl:4510:9  */
  assign n363_o = sel ? rx_av : 1'b0;
  /* generated.vhdl:4510:9  */
  assign n365_o = sel ? rx_o : 8'b00000000;
  /* generated.vhdl:4510:9  */
  assign n367_o = sel ? tx_fin : 1'b0;
  /* generated.vhdl:4510:9  */
  assign n369_o = sel ? tx_rdy : 1'b0;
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
  assign tx = txif_tx; //(module output)
  assign rx_av = rxif_av; //(module output)
  assign rx_o = rxif_o; //(module output)
  assign tx_fin = txif_fin; //(module output)
  assign tx_rdy = txif_rdy; //(module output)
  /* generated.vhdl:1459:5  */
  uarttxif txif (
    .clk(clk),
    .rst(rst),
    .ticks(ticks),
    .en(tx_en),
    .i(tx_i),
    .tx(txif_tx),
    .rdy(txif_rdy),
    .fin(txif_fin));
  /* generated.vhdl:1470:5  */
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
  wire n165_o;
  wire [3:0] n167_o;
  wire n170_o;
  wire [3:0] n172_o;
  wire n175_o;
  wire [3:0] n177_o;
  wire n180_o;
  wire [3:0] n182_o;
  wire n185_o;
  wire [3:0] n187_o;
  wire n190_o;
  wire n192_o;
  wire [3:0] n194_o;
  wire n197_o;
  wire n199_o;
  wire [3:0] n201_o;
  wire n204_o;
  wire n206_o;
  wire [10:0] n207_o;
  reg [3:0] n212_o;
  wire n216_o;
  wire n218_o;
  wire [4:0] n219_o;
  wire n221_o;
  wire [1:0] n222_o;
  wire n223_o;
  wire n224_o;
  wire n227_o;
  wire n228_o;
  wire n229_o;
  wire n231_o;
  wire n233_o;
  wire n235_o;
  wire n237_o;
  wire n239_o;
  wire n240_o;
  wire n241_o;
  wire [2:0] n242_o;
  wire [2:0] n244_o;
  wire [7:0] n245_o;
  wire [7:0] n247_o;
  wire [2:0] n248_o;
  wire [7:0] n249_o;
  wire [7:0] n250_o;
  wire [2:0] n251_o;
  wire [7:0] n252_o;
  wire [7:0] n254_o;
  wire n256_o;
  wire n257_o;
  wire n258_o;
  wire [2:0] n259_o;
  wire [2:0] n261_o;
  wire [7:0] n262_o;
  wire [7:0] n264_o;
  wire [7:0] n265_o;
  wire [2:0] n267_o;
  wire [7:0] n269_o;
  wire [7:0] n270_o;
  wire n272_o;
  wire n274_o;
  wire n276_o;
  wire [10:0] n277_o;
  reg n282_o;
  reg n286_o;
  reg [7:0] n289_o;
  reg [2:0] n292_o;
  reg [7:0] n295_o;
  reg [7:0] n298_o;
  reg n301_o;
  reg n304_o;
  reg n308_o;
  wire [7:0] n310_o;
  reg [7:0] n311_o;
  wire [7:0] n313_o;
  reg [7:0] n314_o;
  wire [7:0] n316_o;
  reg [7:0] n317_o;
  reg [7:0] n321_o;
  reg [3:0] n323_q;
  reg n324_q;
  reg n325_q;
  wire [23:0] n326_o;
  reg [23:0] n327_q;
  reg [7:0] n328_q;
  assign rx_ack = n282_o; //(module output)
  assign tx_en = n286_o; //(module output)
  assign tx_i = n289_o; //(module output)
  assign exc = n292_o; //(module output)
  assign exa = n295_o; //(module output)
  assign exi = n298_o; //(module output)
  /* generated.vhdl:4583:16  */
  assign s = n323_q; // (signal)
  /* generated.vhdl:4583:19  */
  assign sn = n212_o; // (signal)
  /* generated.vhdl:4586:16  */
  assign cmdv = n301_o; // (signal)
  /* generated.vhdl:4587:16  */
  assign cmd = n304_o; // (signal)
  /* generated.vhdl:4587:21  */
  assign cmdff = n324_q; // (signal)
  /* generated.vhdl:4588:16  */
  assign p = n308_o; // (signal)
  /* generated.vhdl:4588:19  */
  assign pff = n325_q; // (signal)
  /* generated.vhdl:4591:16  */
  assign rxn = n326_o; // (signal)
  /* generated.vhdl:4591:21  */
  assign rxff = n327_q; // (signal)
  /* generated.vhdl:4592:16  */
  assign txn = n321_o; // (signal)
  /* generated.vhdl:4592:21  */
  assign txff = n328_q; // (signal)
  /* generated.vhdl:4617:17  */
  assign n165_o = s == 4'b0000;
  /* generated.vhdl:4618:38  */
  assign n167_o = rx_av ? 4'b0010 : 4'b0001;
  /* generated.vhdl:4618:17  */
  assign n170_o = s == 4'b0001;
  /* generated.vhdl:4619:38  */
  assign n172_o = cmdv ? 4'b0011 : 4'b0000;
  /* generated.vhdl:4619:17  */
  assign n175_o = s == 4'b0010;
  /* generated.vhdl:4620:38  */
  assign n177_o = rx_av ? 4'b0100 : 4'b0011;
  /* generated.vhdl:4620:17  */
  assign n180_o = s == 4'b0011;
  /* generated.vhdl:4621:38  */
  assign n182_o = cmdff ? 4'b0101 : 4'b0111;
  /* generated.vhdl:4621:17  */
  assign n185_o = s == 4'b0100;
  /* generated.vhdl:4622:38  */
  assign n187_o = rx_av ? 4'b0110 : 4'b0101;
  /* generated.vhdl:4622:17  */
  assign n190_o = s == 4'b0101;
  /* generated.vhdl:4623:17  */
  assign n192_o = s == 4'b0110;
  /* generated.vhdl:4624:38  */
  assign n194_o = pff ? 4'b1000 : 4'b0111;
  /* generated.vhdl:4624:17  */
  assign n197_o = s == 4'b0111;
  /* generated.vhdl:4625:17  */
  assign n199_o = s == 4'b1000;
  /* generated.vhdl:4626:38  */
  assign n201_o = tx_rdy ? 4'b1010 : 4'b1001;
  /* generated.vhdl:4626:17  */
  assign n204_o = s == 4'b1001;
  /* generated.vhdl:4627:17  */
  assign n206_o = s == 4'b1010;
  /* generated.vhdl:5591:9  */
  assign n207_o = {n206_o, n204_o, n199_o, n197_o, n192_o, n190_o, n185_o, n180_o, n175_o, n170_o, n165_o};
  /* generated.vhdl:4616:13  */
  always @*
    case (n207_o)
      11'b10000000000: n212_o = 4'b0000;
      11'b01000000000: n212_o = n201_o;
      11'b00100000000: n212_o = 4'b1001;
      11'b00010000000: n212_o = n194_o;
      11'b00001000000: n212_o = 4'b0111;
      11'b00000100000: n212_o = n187_o;
      11'b00000010000: n212_o = n182_o;
      11'b00000001000: n212_o = n177_o;
      11'b00000000100: n212_o = n172_o;
      11'b00000000010: n212_o = n167_o;
      11'b00000000001: n212_o = 4'b0001;
      default: n212_o = s;
    endcase
  /* generated.vhdl:4651:17  */
  assign n216_o = s == 4'b0000;
  /* generated.vhdl:4656:17  */
  assign n218_o = s == 4'b0001;
  /* generated.vhdl:4661:42  */
  assign n219_o = rx_o[7:3]; // extract
  /* generated.vhdl:4661:59  */
  assign n221_o = n219_o == 5'b01011;
  /* generated.vhdl:4661:82  */
  assign n222_o = rx_o[1:0]; // extract
  /* generated.vhdl:4661:74  */
  assign n223_o = ^(n222_o);
  /* generated.vhdl:4661:69  */
  assign n224_o = n223_o & n221_o;
  /* generated.vhdl:4661:21  */
  assign n227_o = n224_o ? 1'b1 : 1'b0;
  /* generated.vhdl:4662:32  */
  assign n228_o = rx_o[0]; // extract
  /* generated.vhdl:4662:21  */
  assign n229_o = cmdv ? n228_o : cmdff;
  /* generated.vhdl:4657:17  */
  assign n231_o = s == 4'b0010;
  /* generated.vhdl:4663:17  */
  assign n233_o = s == 4'b0011;
  /* generated.vhdl:4664:17  */
  assign n235_o = s == 4'b0100;
  /* generated.vhdl:4668:17  */
  assign n237_o = s == 4'b0101;
  /* generated.vhdl:4669:17  */
  assign n239_o = s == 4'b0110;
  /* generated.vhdl:4675:31  */
  assign n240_o = rxff[16]; // extract
  /* generated.vhdl:4675:35  */
  assign n241_o = ~n240_o;
  /* generated.vhdl:4676:39  */
  assign n242_o = rxff[18:16]; // extract
  /* generated.vhdl:4676:25  */
  assign n244_o = pff ? n242_o : 3'b000;
  /* generated.vhdl:4677:45  */
  assign n245_o = rxff[15:8]; // extract
  /* generated.vhdl:4677:25  */
  assign n247_o = pff ? n245_o : 8'b00000000;
  /* generated.vhdl:4679:39  */
  assign n248_o = rxff[18:16]; // extract
  /* generated.vhdl:4680:45  */
  assign n249_o = rxff[15:8]; // extract
  /* generated.vhdl:4681:36  */
  assign n250_o = rxff[7:0]; // extract
  /* generated.vhdl:4675:21  */
  assign n251_o = n241_o ? n244_o : n248_o;
  /* generated.vhdl:4675:21  */
  assign n252_o = n241_o ? n247_o : n249_o;
  /* generated.vhdl:4675:21  */
  assign n254_o = n241_o ? 8'b00000000 : n250_o;
  /* generated.vhdl:4673:17  */
  assign n256_o = s == 4'b0111;
  /* generated.vhdl:4685:31  */
  assign n257_o = rxff[16]; // extract
  /* generated.vhdl:4685:35  */
  assign n258_o = ~n257_o;
  /* generated.vhdl:4686:39  */
  assign n259_o = rxff[18:16]; // extract
  /* generated.vhdl:4686:25  */
  assign n261_o = pff ? n259_o : 3'b000;
  /* generated.vhdl:4687:45  */
  assign n262_o = rxff[15:8]; // extract
  /* generated.vhdl:4687:25  */
  assign n264_o = pff ? n262_o : 8'b00000000;
  /* generated.vhdl:4690:36  */
  assign n265_o = rxff[7:0]; // extract
  /* generated.vhdl:4685:21  */
  assign n267_o = n258_o ? n261_o : 3'b000;
  /* generated.vhdl:4685:21  */
  assign n269_o = n258_o ? n264_o : 8'b00000000;
  /* generated.vhdl:4685:21  */
  assign n270_o = n258_o ? exo : n265_o;
  /* generated.vhdl:4683:17  */
  assign n272_o = s == 4'b1000;
  /* generated.vhdl:4692:17  */
  assign n274_o = s == 4'b1001;
  /* generated.vhdl:4693:17  */
  assign n276_o = s == 4'b1010;
  assign n277_o = {n276_o, n274_o, n272_o, n256_o, n239_o, n237_o, n235_o, n233_o, n231_o, n218_o, n216_o};
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n282_o = 1'b0;
      11'b01000000000: n282_o = 1'b0;
      11'b00100000000: n282_o = 1'b0;
      11'b00010000000: n282_o = 1'b0;
      11'b00001000000: n282_o = 1'b1;
      11'b00000100000: n282_o = 1'b0;
      11'b00000010000: n282_o = 1'b1;
      11'b00000001000: n282_o = 1'b0;
      11'b00000000100: n282_o = 1'b1;
      11'b00000000010: n282_o = 1'b0;
      11'b00000000001: n282_o = 1'b0;
      default: n282_o = 1'b0;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n286_o = 1'b1;
      11'b01000000000: n286_o = 1'b0;
      11'b00100000000: n286_o = 1'b0;
      11'b00010000000: n286_o = 1'b0;
      11'b00001000000: n286_o = 1'b0;
      11'b00000100000: n286_o = 1'b0;
      11'b00000010000: n286_o = 1'b0;
      11'b00000001000: n286_o = 1'b0;
      11'b00000000100: n286_o = 1'b0;
      11'b00000000010: n286_o = 1'b0;
      11'b00000000001: n286_o = 1'b0;
      default: n286_o = 1'b0;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n289_o = txff;
      11'b01000000000: n289_o = 8'b00000000;
      11'b00100000000: n289_o = 8'b00000000;
      11'b00010000000: n289_o = 8'b00000000;
      11'b00001000000: n289_o = 8'b00000000;
      11'b00000100000: n289_o = 8'b00000000;
      11'b00000010000: n289_o = 8'b00000000;
      11'b00000001000: n289_o = 8'b00000000;
      11'b00000000100: n289_o = 8'b00000000;
      11'b00000000010: n289_o = 8'b00000000;
      11'b00000000001: n289_o = 8'b00000000;
      default: n289_o = 8'b00000000;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n292_o = 3'b000;
      11'b01000000000: n292_o = 3'b000;
      11'b00100000000: n292_o = n267_o;
      11'b00010000000: n292_o = n251_o;
      11'b00001000000: n292_o = 3'b000;
      11'b00000100000: n292_o = 3'b000;
      11'b00000010000: n292_o = 3'b000;
      11'b00000001000: n292_o = 3'b000;
      11'b00000000100: n292_o = 3'b000;
      11'b00000000010: n292_o = 3'b000;
      11'b00000000001: n292_o = 3'b000;
      default: n292_o = 3'b000;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n295_o = 8'b00000000;
      11'b01000000000: n295_o = 8'b00000000;
      11'b00100000000: n295_o = n269_o;
      11'b00010000000: n295_o = n252_o;
      11'b00001000000: n295_o = 8'b00000000;
      11'b00000100000: n295_o = 8'b00000000;
      11'b00000010000: n295_o = 8'b00000000;
      11'b00000001000: n295_o = 8'b00000000;
      11'b00000000100: n295_o = 8'b00000000;
      11'b00000000010: n295_o = 8'b00000000;
      11'b00000000001: n295_o = 8'b00000000;
      default: n295_o = 8'b00000000;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n298_o = 8'b00000000;
      11'b01000000000: n298_o = 8'b00000000;
      11'b00100000000: n298_o = 8'b00000000;
      11'b00010000000: n298_o = n254_o;
      11'b00001000000: n298_o = 8'b00000000;
      11'b00000100000: n298_o = 8'b00000000;
      11'b00000010000: n298_o = 8'b00000000;
      11'b00000001000: n298_o = 8'b00000000;
      11'b00000000100: n298_o = 8'b00000000;
      11'b00000000010: n298_o = 8'b00000000;
      11'b00000000001: n298_o = 8'b00000000;
      default: n298_o = 8'b00000000;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n301_o = 1'b0;
      11'b01000000000: n301_o = 1'b0;
      11'b00100000000: n301_o = 1'b0;
      11'b00010000000: n301_o = 1'b0;
      11'b00001000000: n301_o = 1'b0;
      11'b00000100000: n301_o = 1'b0;
      11'b00000010000: n301_o = 1'b0;
      11'b00000001000: n301_o = 1'b0;
      11'b00000000100: n301_o = n227_o;
      11'b00000000010: n301_o = 1'b0;
      11'b00000000001: n301_o = 1'b0;
      default: n301_o = 1'b0;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n304_o = cmdff;
      11'b01000000000: n304_o = cmdff;
      11'b00100000000: n304_o = cmdff;
      11'b00010000000: n304_o = cmdff;
      11'b00001000000: n304_o = cmdff;
      11'b00000100000: n304_o = cmdff;
      11'b00000010000: n304_o = cmdff;
      11'b00000001000: n304_o = cmdff;
      11'b00000000100: n304_o = n229_o;
      11'b00000000010: n304_o = cmdff;
      11'b00000000001: n304_o = 1'b0;
      default: n304_o = cmdff;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n308_o = pff;
      11'b01000000000: n308_o = pff;
      11'b00100000000: n308_o = 1'b0;
      11'b00010000000: n308_o = 1'b1;
      11'b00001000000: n308_o = pff;
      11'b00000100000: n308_o = pff;
      11'b00000010000: n308_o = pff;
      11'b00000001000: n308_o = pff;
      11'b00000000100: n308_o = pff;
      11'b00000000010: n308_o = pff;
      11'b00000000001: n308_o = 1'b0;
      default: n308_o = pff;
    endcase
  assign n310_o = rxff[7:0]; // extract
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n311_o = n310_o;
      11'b01000000000: n311_o = n310_o;
      11'b00100000000: n311_o = n310_o;
      11'b00010000000: n311_o = n310_o;
      11'b00001000000: n311_o = rx_o;
      11'b00000100000: n311_o = n310_o;
      11'b00000010000: n311_o = n310_o;
      11'b00000001000: n311_o = n310_o;
      11'b00000000100: n311_o = n310_o;
      11'b00000000010: n311_o = n310_o;
      11'b00000000001: n311_o = 8'b00000000;
      default: n311_o = n310_o;
    endcase
  assign n313_o = rxff[15:8]; // extract
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n314_o = n313_o;
      11'b01000000000: n314_o = n313_o;
      11'b00100000000: n314_o = n313_o;
      11'b00010000000: n314_o = n313_o;
      11'b00001000000: n314_o = n313_o;
      11'b00000100000: n314_o = n313_o;
      11'b00000010000: n314_o = rx_o;
      11'b00000001000: n314_o = n313_o;
      11'b00000000100: n314_o = n313_o;
      11'b00000000010: n314_o = n313_o;
      11'b00000000001: n314_o = 8'b00000000;
      default: n314_o = n313_o;
    endcase
  assign n316_o = rxff[23:16]; // extract
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n317_o = n316_o;
      11'b01000000000: n317_o = n316_o;
      11'b00100000000: n317_o = n316_o;
      11'b00010000000: n317_o = n316_o;
      11'b00001000000: n317_o = n316_o;
      11'b00000100000: n317_o = n316_o;
      11'b00000010000: n317_o = n316_o;
      11'b00000001000: n317_o = n316_o;
      11'b00000000100: n317_o = rx_o;
      11'b00000000010: n317_o = n316_o;
      11'b00000000001: n317_o = 8'b00000000;
      default: n317_o = n316_o;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n277_o)
      11'b10000000000: n321_o = txff;
      11'b01000000000: n321_o = txff;
      11'b00100000000: n321_o = n270_o;
      11'b00010000000: n321_o = txff;
      11'b00001000000: n321_o = txff;
      11'b00000100000: n321_o = txff;
      11'b00000010000: n321_o = txff;
      11'b00000001000: n321_o = txff;
      11'b00000000100: n321_o = txff;
      11'b00000000010: n321_o = txff;
      11'b00000000001: n321_o = 8'b00000000;
      default: n321_o = txff;
    endcase
  /* generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n323_q <= 4'b0000;
    else
      n323_q <= sn;
  /* generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n324_q <= 1'b0;
    else
      n324_q <= cmd;
  /* generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n325_q <= 1'b0;
    else
      n325_q <= p;
  /* generated.vhdl:4597:13  */
  assign n326_o = {n317_o, n314_o, n311_o};
  /* generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n327_q <= 24'b000000000000000000000000;
    else
      n327_q <= rxn;
  /* generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n328_q <= 8'b00000000;
    else
      n328_q <= txn;
endmodule

module sync2
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg meta;
  reg sync;
  reg n137_q;
  reg n138_q;
  assign o = sync; //(module output)
  /* generated.vhdl:582:16  */
  always @*
    meta = n137_q; // (isignal)
  initial
    meta = 1'b0;
  /* generated.vhdl:583:16  */
  always @*
    sync = n138_q; // (isignal)
  initial
    sync = 1'b0;
  /* generated.vhdl:590:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n137_q <= 1'b0;
    else
      n137_q <= i;
  /* generated.vhdl:590:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n138_q <= 1'b0;
    else
      n138_q <= meta;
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
  wire n93_o;
  wire [3:0] n95_o;
  wire [7:0] n97_o;
  wire [7:0] n98_o;
  wire n99_o;
  wire [7:0] n100_o;
  wire [7:0] n101_o;
  wire [7:0] n102_o;
  wire [9:0] n103_o;
  wire n104_o;
  wire [7:0] n105_o;
  wire [7:0] n106_o;
  wire n107_o;
  wire [47:0] gpsmiif_gpsmi_mm_o;
  wire [5:0] gpsmiif_gpsmi_mm_n;
  wire [5:0] gpsmiif_gpsmi_o;
  wire [47:0] n108_o;
  wire [5:0] n109_o;
  wire [23:0] n113_o;
  wire [255:0] n118_o;
  wire [31:0] n123_o;
  assign o = i_toplevel_o; //(module output)
  assign doe = i_toplevel_doe; //(module output)
  assign dmo = i_toplevel_dmo; //(module output)
  assign gpsmi_o = gpsmiif_gpsmi_o; //(module output)
  assign tx = uartif_tx; //(module output)
  assign t3_ma = n105_o; //(module output)
  assign t3_mb = n106_o; //(module output)
  assign t3_mp = n107_o; //(module output)
  assign ms0w0 = i_toplevel_ms0w0; //(module output)
  assign ms0a0 = i_toplevel_ms0a0; //(module output)
  assign ms0i0 = i_toplevel_ms0i0; //(module output)
  assign ms0w1 = i_toplevel_ms0w1; //(module output)
  assign ms0a1 = i_toplevel_ms0a1; //(module output)
  assign ms0i1 = i_toplevel_ms0i1; //(module output)
  assign ms1w0 = i_toplevel_ms1w0; //(module output)
  assign ms1a0 = i_toplevel_ms1a0; //(module output)
  assign ms1i0 = i_toplevel_ms1i0; //(module output)
  assign ms1w1 = i_toplevel_ms1w1; //(module output)
  assign ms1a1 = i_toplevel_ms1a1; //(module output)
  assign ms1i1 = i_toplevel_ms1i1; //(module output)
  assign ss0w0 = i_toplevel_ss0w0; //(module output)
  assign ss0a0 = i_toplevel_ss0a0; //(module output)
  assign ss0i0 = i_toplevel_ss0i0; //(module output)
  assign ss0w1 = i_toplevel_ss0w1; //(module output)
  assign ss0a1 = i_toplevel_ss0a1; //(module output)
  assign ss0i1 = i_toplevel_ss0i1; //(module output)
  assign ss1w0 = i_toplevel_ss1w0; //(module output)
  assign ss1a0 = i_toplevel_ss1a0; //(module output)
  assign ss1i0 = i_toplevel_ss1i0; //(module output)
  assign ss1w1 = i_toplevel_ss1w1; //(module output)
  assign ss1a1 = i_toplevel_ss1a1; //(module output)
  assign ss1i1 = i_toplevel_ss1i1; //(module output)
  /* generated.vhdl:5646:12  */
  assign ens = ensync_o; // (signal)
  /* generated.vhdl:5649:16  */
  assign exc = i_registeruartif_exc; // (signal)
  /* generated.vhdl:5650:16  */
  assign exa = i_registeruartif_exa; // (signal)
  /* generated.vhdl:5651:16  */
  assign exi = i_registeruartif_exi; // (signal)
  /* generated.vhdl:5652:16  */
  assign exo = i_toplevel_exo; // (signal)
  /* generated.vhdl:5655:16  */
  assign rx_av = uartif_rx_av; // (signal)
  /* generated.vhdl:5656:16  */
  assign rx_o = uartif_rx_o; // (signal)
  /* generated.vhdl:5657:16  */
  assign rx_ack = i_uartmuxif_rx_ack; // (signal)
  /* generated.vhdl:5658:16  */
  assign tx_en = i_uartmuxif_tx_en; // (signal)
  /* generated.vhdl:5659:16  */
  assign tx_i = i_uartmuxif_tx_i; // (signal)
  /* generated.vhdl:5660:16  */
  assign tx_fin = uartif_tx_fin; // (signal)
  /* generated.vhdl:5661:16  */
  assign tx_rdy = uartif_tx_rdy; // (signal)
  /* generated.vhdl:5663:16  */
  assign rx_0_av = i_uartmuxif_rx_0_av; // (signal)
  /* generated.vhdl:5664:16  */
  assign rx_0_o = i_uartmuxif_rx_0_o; // (signal)
  /* generated.vhdl:5665:16  */
  assign rx_0_ack = i_registeruartif_rx_ack; // (signal)
  /* generated.vhdl:5666:16  */
  assign tx_0_en = i_registeruartif_tx_en; // (signal)
  /* generated.vhdl:5667:16  */
  assign tx_0_i = i_registeruartif_tx_i; // (signal)
  /* generated.vhdl:5669:16  */
  assign tx_0_rdy = i_uartmuxif_tx_0_rdy; // (signal)
  /* generated.vhdl:5671:16  */
  assign rx_1_av = i_uartmuxif_rx_1_av; // (signal)
  /* generated.vhdl:5672:16  */
  assign rx_1_o = i_uartmuxif_rx_1_o; // (signal)
  /* generated.vhdl:5673:16  */
  assign rx_1_ack = mm_uart_rx_ack; // (signal)
  /* generated.vhdl:5674:16  */
  assign tx_1_en = mm_uart_tx_en; // (signal)
  /* generated.vhdl:5675:16  */
  assign tx_1_i = mm_uart_tx_i; // (signal)
  /* generated.vhdl:5676:16  */
  assign tx_1_fin = i_uartmuxif_tx_1_fin; // (signal)
  /* generated.vhdl:5677:16  */
  assign tx_1_rdy = i_uartmuxif_tx_1_rdy; // (signal)
  /* generated.vhdl:5680:16  */
  assign ticks = mm_uart_ux_ticks; // (signal)
  /* generated.vhdl:5681:16  */
  assign uart_mmstp = mm_uart_mmstp; // (signal)
  /* generated.vhdl:5682:16  */
  assign uart_mustp = mm_uart_mustp; // (signal)
  /* generated.vhdl:5683:16  */
  assign uart_mmmu = n99_o; // (signal)
  /* generated.vhdl:5684:16  */
  assign uart_mmmo = n98_o; // (signal)
  /* generated.vhdl:5685:16  */
  assign uart_mmsu = mm_uart_mmsu; // (signal)
  /* generated.vhdl:5686:16  */
  assign uart_mmmi = mm_uart_mmmi; // (signal)
  /* generated.vhdl:5687:16  */
  assign uart_mmmc = n113_o; // (signal)
  /* generated.vhdl:5688:16  */
  assign uart_mmuc = n104_o; // (signal)
  /* generated.vhdl:5691:16  */
  assign mmoi = n118_o; // (signal)
  /* generated.vhdl:5692:16  */
  assign mmoo = i_toplevel_mmoo; // (signal)
  /* generated.vhdl:5693:16  */
  assign muoi = n123_o; // (signal)
  /* generated.vhdl:5694:16  */
  assign muoo = i_toplevel_muoo; // (signal)
  /* generated.vhdl:5698:9  */
  sync2 ensync (
    .clk(clk),
    .rst(rst),
    .i(en),
    .o(ensync_o));
  /* generated.vhdl:5707:9  */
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
  /* generated.vhdl:5724:9  */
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
  /* generated.vhdl:5740:9  */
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
  /* generated.vhdl:5767:9  */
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
  /* generated.vhdl:5820:13  */
  mmuartif mm_uart (
    .clk(clk),
    .rst(rst),
    .rx_av(rx_1_av),
    .rx_o(rx_1_o),
    .tx_rdy(tx_1_rdy),
    .tx_fin(tx_1_fin),
    .mmmu(uart_mmmu),
    .mmmo(uart_mmmo),
    .msui(n93_o),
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
  /* generated.vhdl:5840:37  */
  assign n93_o = muoo[7]; // extract
  /* generated.vhdl:5843:42  */
  assign n95_o = {uart_mmstp, 2'b00};
  /* generated.vhdl:5843:49  */
  assign n97_o = {n95_o, 4'b0000};
  /* generated.vhdl:5849:30  */
  assign n98_o = mmoo[207:200]; // extract
  /* generated.vhdl:5850:30  */
  assign n99_o = muoo[6]; // extract
  /* generated.vhdl:5853:37  */
  assign n100_o = mmoo[143:136]; // extract
  /* generated.vhdl:5853:37  */
  assign n101_o = mmoo[135:128]; // extract
  /* generated.vhdl:5853:37  */
  assign n102_o = mmoo[71:64]; // extract
  /* generated.vhdl:5856:33  */
  assign n103_o = muoo[23:14]; // extract
  /* generated.vhdl:5856:26  */
  assign n104_o = |(n103_o);
  /* generated.vhdl:5859:26  */
  assign n105_o = mmoo[127:120]; // extract
  /* generated.vhdl:5860:26  */
  assign n106_o = mmoo[119:112]; // extract
  /* generated.vhdl:5861:26  */
  assign n107_o = muoo[16]; // extract
  /* generated.vhdl:5868:13  */
  gpsmiif gpsmiif (
    .clk(clk),
    .rst(rst),
    .gpsmi_mm_i(n108_o),
    .gpsmi_mm_u(n109_o),
    .gpsmi_i(gpsmi_i),
    .gpsmi_mm_o(gpsmiif_gpsmi_mm_o),
    .gpsmi_mm_n(gpsmiif_gpsmi_mm_n),
    .gpsmi_o(gpsmiif_gpsmi_o));
  /* generated.vhdl:5872:39  */
  assign n108_o = mmoo[191:144]; // extract
  /* generated.vhdl:5873:39  */
  assign n109_o = muoo[13:8]; // extract
  assign n113_o = {n100_o, n101_o, n102_o};
  assign n118_o = {gpsmiif_gpsmi_mm_o, 8'bZ, uart_mmmi, 80'bZ, t3_mq, 88'bZ, n97_o, 8'bZ};
  assign n123_o = {1'bZ, uart_mustp, 11'bZ, t3_mu, 10'bZ, uart_mmsu, 1'bZ, gpsmiif_gpsmi_mm_n};
endmodule

