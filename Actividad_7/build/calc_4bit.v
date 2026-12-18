module hex_7seg_Barch
  (output [6:0] display_out,
   input  [3:0] hex_input);
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:16.35" *) wire n107;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:17.35" *) wire n110;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:18.35" *) wire n113;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:19.35" *) wire n116;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:20.35" *) wire n119;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:21.35" *) wire n122;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:22.35" *) wire n125;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:23.35" *) wire n128;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:24.35" *) wire n131;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:25.35" *) wire n134;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:26.35" *) wire n137;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:27.35" *) wire n140;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:28.35" *) wire n143;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:29.35" *) wire n146;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:30.35" *) wire n149;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:31.35" *) wire n152;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:15.5" *) wire [15:0] n154;
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:15.5" *) reg [6:0] n155;
  assign display_out = n155; //(module output)
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:16:35 */
  assign n107 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:16.35" *) 4'b0000;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:17:35 */
  assign n110 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:17.35" *) 4'b0001;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:18:35 */
  assign n113 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:18.35" *) 4'b0010;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:19:35 */
  assign n116 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:19.35" *) 4'b0011;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:20:35 */
  assign n119 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:20.35" *) 4'b0100;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:21:35 */
  assign n122 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:21.35" *) 4'b0101;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:22:35 */
  assign n125 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:22.35" *) 4'b0110;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:23:35 */
  assign n128 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:23.35" *) 4'b0111;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:24:35 */
  assign n131 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:24.35" *) 4'b1000;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:25:35 */
  assign n134 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:25.35" *) 4'b1001;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:26:35 */
  assign n137 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:26.35" *) 4'b1010;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:27:35 */
  assign n140 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:27.35" *) 4'b1011;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:28:35 */
  assign n143 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:28.35" *) 4'b1100;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:29:35 */
  assign n146 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:29.35" *) 4'b1101;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:30:35 */
  assign n149 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:30.35" *) 4'b1110;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:31:35 */
  assign n152 = hex_input == (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:31.35" *) 4'b1111;
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:15:5 */
  assign n154 = {n152, n149, n146, n143, n140, n137, n134, n131, n128, n125, n122, n119, n116, n113, n110, n107};
  /*# L:/electronica2/Actividad_7/src/hex_7seg.vhd:15:5 */
  (* src="L:/electronica2/Actividad_7/src/hex_7seg.vhd:15.5" *) always @*
    case (n154)
      16'b1000000000000000: n155 = 7'b1110001;
      16'b0100000000000000: n155 = 7'b1111001;
      16'b0010000000000000: n155 = 7'b1011110;
      16'b0001000000000000: n155 = 7'b0111001;
      16'b0000100000000000: n155 = 7'b1111100;
      16'b0000010000000000: n155 = 7'b1110111;
      16'b0000001000000000: n155 = 7'b1100111;
      16'b0000000100000000: n155 = 7'b1111111;
      16'b0000000010000000: n155 = 7'b0000111;
      16'b0000000001000000: n155 = 7'b1111101;
      16'b0000000000100000: n155 = 7'b1101101;
      16'b0000000000010000: n155 = 7'b1100110;
      16'b0000000000001000: n155 = 7'b1001111;
      16'b0000000000000100: n155 = 7'b1011011;
      16'b0000000000000010: n155 = 7'b0000110;
      16'b0000000000000001: n155 = 7'b0111111;
      default: n155 = 7'b0000000;
    endcase
endmodule

module detector_Barch
  (input  clk,
   output salida,
   input  entrada);
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:18.12" *) reg estado_anterior;
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:26.50" *) wire n94;
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:26.30" *) wire n95;
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:26.13" *) wire n98;
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:24.9" *) reg n102;
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:24.9" *) reg n103;
  assign salida = n102; //(module output)
  /*# L:/electronica2/Actividad_7/src/detector_flancos.vhd:18:12 */
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:18.12" *) always @*
    estado_anterior = n103; // (isignal)
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:18.12" *) initial
    estado_anterior = 1'b0;
  /*# L:/electronica2/Actividad_7/src/detector_flancos.vhd:26:50 */
  assign n94 = ~(* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:26.50" *) estado_anterior;
  /*# L:/electronica2/Actividad_7/src/detector_flancos.vhd:26:30 */
  assign n95 = n94 & (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:26.30" *) entrada;
  /*# L:/electronica2/Actividad_7/src/detector_flancos.vhd:26:13 */
  assign n98 = n95 ? (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:26.13" *) 1'b1 : 1'b0;
  /*# L:/electronica2/Actividad_7/src/detector_flancos.vhd:24:9 */
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:24.9" *) always @(posedge clk)
    n102 <= n98;
  /*# L:/electronica2/Actividad_7/src/detector_flancos.vhd:24:9 */
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:24.9" *) always @(posedge clk)
    n103 <= entrada;
  (* src="L:/electronica2/Actividad_7/src/detector_flancos.vhd:24.9" *) initial
    n103 = 1'b0;
endmodule

module alu_Barc_4
  (input  [3:0] a,
   input  [3:0] b,
   output [3:0] y,
   output z,
   input  [3:0] sel_fn);
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:43.40" *) wire [3:0] n33;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:43.55" *) wire n35;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:44.40" *) wire [3:0] n36;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:44.55" *) wire n38;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:45.74" *) wire [1:0] n39;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:45.53" *) wire [30:0] n40;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:45.28" *) wire [3:0] n41;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:45.94" *) wire n43;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:45.106" *) wire n45;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:45.106" *) wire n46;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:46.32" *) wire n47;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:46.18" *) wire [3:0] n49;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:46.47" *) wire n51;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:46.59" *) wire n53;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:46.59" *) wire n54;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:47.34" *) wire n55;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:47.18" *) wire [3:0] n57;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:47.51" *) wire n59;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:47.63" *) wire n61;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:47.63" *) wire n62;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:48.12" *) wire [3:0] n63;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:48.18" *) wire n65;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:48.30" *) wire n67;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:48.30" *) wire n68;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:49.75" *) wire [1:0] n69;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:49.54" *) wire [30:0] n70;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:49.28" *) wire [3:0] n71;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:49.95" *) wire n73;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:50.73" *) wire [1:0] n74;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:50.52" *) wire [30:0] n75;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:50.28" *) wire [3:0] n76;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:50.93" *) wire n78;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:51.12" *) wire [3:0] n79;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:51.17" *) wire n81;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:51.29" *) wire n83;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:51.29" *) wire n84;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:52.12" *) wire [3:0] n85;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:41.5" *) wire [8:0] n86;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:41.5" *) reg [3:0] n87;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:54.10" *) wire n88;
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:54.10" *) wire n89;
  assign y = n87; //(module output)
  assign z = n89; //(module output)
  /*# L:/electronica2/Actividad_7/src/alu.vhd:43:40 */
  assign n33 = a + (* src="L:/electronica2/Actividad_7/src/alu.vhd:43.40" *) b;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:43:55 */
  assign n35 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:43.55" *) 4'b0000;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:44:40 */
  assign n36 = a - (* src="L:/electronica2/Actividad_7/src/alu.vhd:44.40" *) b;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:44:55 */
  assign n38 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:44.55" *) 4'b0001;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:45:74 */
  assign n39 = b[1:0]; // extract
  /*# L:/electronica2/Actividad_7/src/alu.vhd:45:53 */
  assign n40 = {29'b0, n39};  // uext
  /*# L:/electronica2/Actividad_7/src/alu.vhd:45:28 */
  assign n41 = a << (* src="L:/electronica2/Actividad_7/src/alu.vhd:45.28" *) n40;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:45:94 */
  assign n43 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:45.94" *) 4'b0010;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:45:106 */
  assign n45 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:45.106" *) 4'b0011;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:45:106 */
  assign n46 = n43 | (* src="L:/electronica2/Actividad_7/src/alu.vhd:45.106" *) n45;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:46:32 */
  assign n47 = $signed(a) < (* src="L:/electronica2/Actividad_7/src/alu.vhd:46.32" *) $signed(b);
  /*# L:/electronica2/Actividad_7/src/alu.vhd:46:18 */
  assign n49 = {3'b000, n47};
  /*# L:/electronica2/Actividad_7/src/alu.vhd:46:47 */
  assign n51 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:46.47" *) 4'b0100;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:46:59 */
  assign n53 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:46.59" *) 4'b0101;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:46:59 */
  assign n54 = n51 | (* src="L:/electronica2/Actividad_7/src/alu.vhd:46.59" *) n53;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:47:34 */
  assign n55 = $unsigned(a) < (* src="L:/electronica2/Actividad_7/src/alu.vhd:47.34" *) $unsigned(b);
  /*# L:/electronica2/Actividad_7/src/alu.vhd:47:18 */
  assign n57 = {3'b000, n55};
  /*# L:/electronica2/Actividad_7/src/alu.vhd:47:51 */
  assign n59 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:47.51" *) 4'b0110;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:47:63 */
  assign n61 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:47.63" *) 4'b0111;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:47:63 */
  assign n62 = n59 | (* src="L:/electronica2/Actividad_7/src/alu.vhd:47.63" *) n61;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:48:12 */
  assign n63 = a ^ (* src="L:/electronica2/Actividad_7/src/alu.vhd:48.12" *) b;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:48:18 */
  assign n65 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:48.18" *) 4'b1000;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:48:30 */
  assign n67 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:48.30" *) 4'b1001;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:48:30 */
  assign n68 = n65 | (* src="L:/electronica2/Actividad_7/src/alu.vhd:48.30" *) n67;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:49:75 */
  assign n69 = b[1:0]; // extract
  /*# L:/electronica2/Actividad_7/src/alu.vhd:49:54 */
  assign n70 = {29'b0, n69};  // uext
  /*# L:/electronica2/Actividad_7/src/alu.vhd:49:28 */
  assign n71 = a >> (* src="L:/electronica2/Actividad_7/src/alu.vhd:49.28" *) n70;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:49:95 */
  assign n73 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:49.95" *) 4'b1010;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:50:73 */
  assign n74 = b[1:0]; // extract
  /*# L:/electronica2/Actividad_7/src/alu.vhd:50:52 */
  assign n75 = {29'b0, n74};  // uext
  /*# L:/electronica2/Actividad_7/src/alu.vhd:50:28 */
  assign n76 = $signed(a) >>> (* src="L:/electronica2/Actividad_7/src/alu.vhd:50.28" *) n75;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:50:93 */
  assign n78 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:50.93" *) 4'b1011;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:51:12 */
  assign n79 = a | (* src="L:/electronica2/Actividad_7/src/alu.vhd:51.12" *) b;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:51:17 */
  assign n81 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:51.17" *) 4'b1100;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:51:29 */
  assign n83 = sel_fn == (* src="L:/electronica2/Actividad_7/src/alu.vhd:51.29" *) 4'b1101;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:51:29 */
  assign n84 = n81 | (* src="L:/electronica2/Actividad_7/src/alu.vhd:51.29" *) n83;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:52:12 */
  assign n85 = a & (* src="L:/electronica2/Actividad_7/src/alu.vhd:52.12" *) b;
  /*# L:/electronica2/Actividad_7/src/alu.vhd:41:5 */
  assign n86 = {n84, n78, n73, n68, n62, n54, n46, n38, n35};
  /*# L:/electronica2/Actividad_7/src/alu.vhd:41:5 */
  (* src="L:/electronica2/Actividad_7/src/alu.vhd:41.5" *) always @*
    case (n86)
      9'b100000000: n87 = n79;
      9'b010000000: n87 = n76;
      9'b001000000: n87 = n71;
      9'b000100000: n87 = n63;
      9'b000010000: n87 = n57;
      9'b000001000: n87 = n49;
      9'b000000100: n87 = n41;
      9'b000000010: n87 = n36;
      9'b000000001: n87 = n33;
      default: n87 = n85;
    endcase
  /*# L:/electronica2/Actividad_7/src/alu.vhd:54:10 */
  assign n88 = |(* src="L:/electronica2/Actividad_7/src/alu.vhd:54.10" *) (n87);
  /*# L:/electronica2/Actividad_7/src/alu.vhd:54:10 */
  assign n89 = ~(* src="L:/electronica2/Actividad_7/src/alu.vhd:54.10" *) n88;
endmodule

module calc_4bit
  (input  clk,
   input  [7:0] x,
   output [7:0] display);
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:17.12" *) reg flanco_4;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:18.12" *) reg flanco_5;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:19.12" *) reg flanco_6;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:22.12" *) wire [3:0] a;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:23.12" *) wire [3:0] b;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:24.12" *) wire [3:0] sel_fn;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:25.12" *) wire [3:0] y;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:26.12" *) wire z;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:30.12" *) wire [3:0] entrada_hex;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:31.12" *) wire [6:0] salida_display;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:34.8" *) wire [3:0] estado_sig_a;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:35.8" *) wire [3:0] estado_sig_b;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:41.16" *) wire [3:0] n4;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:55.5" *) wire \detector_4.salida ;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:59.25" *) wire n8;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:67.5" *) wire \detector_5.salida ;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:71.25" *) wire n11;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:73.5" *) wire \detector_6.salida ;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:77.25" *) wire n13;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:97.18" *) wire [7:0] n14;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:101.13" *) wire n16;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:101.9" *) wire [3:0] n17;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:112.18" *) wire [3:0] n19;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:112.31" *) wire [3:0] n20;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:114.19" *) wire [3:0] n21;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:115.18" *) wire [3:0] n22;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:114.33" *) wire [3:0] n23;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:122.5" *) reg [3:0] n29;
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:122.5" *) reg [3:0] n30;
  assign display = n14; //(module output)
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:17:12 */
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:17.12" *) always @*
    flanco_4 = \detector_4.salida ; // (isignal)
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:17.12" *) initial
    flanco_4 = 1'b0;
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:18:12 */
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:18.12" *) always @*
    flanco_5 = \detector_5.salida ; // (isignal)
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:18.12" *) initial
    flanco_5 = 1'b0;
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:19:12 */
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:19.12" *) always @*
    flanco_6 = \detector_6.salida ; // (isignal)
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:19.12" *) initial
    flanco_6 = 1'b0;
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:22:12 */
  assign a = n29; // (signal)
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:23:12 */
  assign b = n30; // (signal)
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:24:12 */
  assign sel_fn = n4; // (signal)
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:30:12 */
  assign entrada_hex = n17; // (signal)
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:34:8 */
  assign estado_sig_a = n21; // (signal)
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:35:8 */
  assign estado_sig_b = n20; // (signal)
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:41:16 */
  assign n4 = x[3:0]; // extract
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:45:5 */
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:45.5" *) alu_Barc_4 alu (
    .a(a),
    .b(b),
    .sel_fn(sel_fn),
    .y(y),
    .z(z));
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:55:5 */
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:55.5" *) detector_Barch detector_4 (
    .clk(clk),
    .entrada(n8),
    .salida(\detector_4.salida ));
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:59:25 */
  assign n8 = x[4]; // extract
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:62:5 */
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:62.5" *) hex_7seg_Barch decoder (
    .hex_input(entrada_hex),
    .display_out(salida_display));
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:67:5 */
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:67.5" *) detector_Barch detector_5 (
    .clk(clk),
    .entrada(n11),
    .salida(\detector_5.salida ));
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:71:25 */
  assign n11 = x[5]; // extract
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:73:5 */
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:73.5" *) detector_Barch detector_6 (
    .clk(clk),
    .entrada(n13),
    .salida(\detector_6.salida ));
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:77:25 */
  assign n13 = x[6]; // extract
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:97:18 */
  assign n14 = {z, salida_display};
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:101:13 */
  assign n16 = x[7]; // extract
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:101:9 */
  assign n17 = n16 ? (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:101.9" *) b : a;
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:112:18 */
  assign n19 = x[3:0]; // extract
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:112:31 */
  assign n20 = flanco_5 ? (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:112.31" *) n19 : b;
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:114:19 */
  assign n21 = flanco_6 ? (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:114.19" *) y : n23;
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:115:18 */
  assign n22 = x[3:0]; // extract
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:114:33 */
  assign n23 = flanco_4 ? (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:114.33" *) n22 : a;
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:122:5 */
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:122.5" *) always @(posedge clk)
    n29 <= estado_sig_a;
  /*# L:/electronica2/Actividad_7/src/calc_4bit.vhd:122:5 */
  (* src="L:/electronica2/Actividad_7/src/calc_4bit.vhd:122.5" *) always @(posedge clk)
    n30 <= estado_sig_b;
endmodule

