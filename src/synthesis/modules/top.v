
// module top #(
//     parameter DIVISOR = 50_000_000,
//     parameter FILE_NAME = "mem_init.mif",
//     parameter ADDR_WIDTH = 6,
//     parameter DATA_WIDTH = 16
// ) (
//     input wire clk,
//     input wire rst_n,
//     input wire [1:0] kbd,
//     input wire [2:0] btn,
//     input wire [8:0] sw,
//     output wire [13:0] mnt,
//     output wire [9:0] led,
//     output wire [27:0] hex
// );

//     //--------------- CLOCK DIVIDER ---------------//
//     wire clk_div_out;
//     wire clk_div_clk;
//     wire clk_div_rst_n;
//     assign clk_div_clk = clk;
//     assign clk_div_rst_n = rst_n;

//     clk_div #(
//         .DIVISOR(DIVISOR)
//     ) clk_div_inst (
//         .clk(clk_div_clk),
//         .rst_n(clk_div_rst_n),
//         .out(clk_div_out)
//     );

//     //--------------- CPU INTERFACE ---------------//
//     wire cpu_clk;
//     wire cpu_rst_n;
//     wire [(DATA_WIDTH - 1):0] cpu_in;
//     wire cpu_we;
//     wire [ADDR_WIDTH-1:0] cpu_addr;
//     wire [DATA_WIDTH - 1:0] cpu_data;
//     wire [DATA_WIDTH - 1:0] cpu_mem;
//     wire [ADDR_WIDTH-1:0] cpu_pc;
//     wire [ADDR_WIDTH-1:0] cpu_sp;
//     wire [(DATA_WIDTH - 1):0] cpu_out;
//     wire cpu_control;
//     wire cpu_status;

//     assign cpu_clk = clk_div_out;
//     assign cpu_rst_n = rst_n;
//     assign led[5] = cpu_status;
//     assign led[4:0] = cpu_out[4:0];

//     cpu #(
//         .ADDR_WIDTH(ADDR_WIDTH),
//         .DATA_WIDTH(DATA_WIDTH)
//     ) cpu_inst (
//         .clk(clk_div_out),
//         .rst_n(rst_n),
//         .in(cpu_in),
//         .status(cpu_status),
//         .control(cpu_control),
//         .we(cpu_we),
//         .addr(cpu_addr),
//         .data(cpu_data),
//         .mem(cpu_mem),
//         .pc(cpu_pc),
//         .sp(cpu_sp),
//         .out(cpu_out)
//     ); 

//     //--------------- MEMORY INTERFACE ---------------//
//     wire memory_clk;
//     wire memory_we;
//     wire [ADDR_WIDTH - 1:0] memory_addr;
//     wire [(DATA_WIDTH - 1):0] memory_data;
//     wire [(DATA_WIDTH - 1):0] memory_out;

//     assign memory_clk = clk_div_out;
//     assign memory_we = cpu_we;
//     assign memory_addr = cpu_addr;
//     assign memory_data = cpu_data;
//     assign memory_out = cpu_mem;

//     memory #(
//         .FILE_NAME(FILE_NAME),
//         .ADDR_WIDTH(ADDR_WIDTH),
//         .DATA_WIDTH(DATA_WIDTH)
//     ) memory_inst (
//         .clk(memory_clk),
//         .we(memory_we),
//         .addr(memory_addr),
//         .data(memory_data),
//         .out(memory_out)
//     );

//     //----------------- BCD CONVERTER ----------------//
//     wire [ADDR_WIDTH-1:0] bcd_inst_1_in;
//     wire [3:0] bcd_inst_1_ones;
//     wire [3:0] bcd_inst_1_tens;
//     assign bcd_inst_1_in = cpu_pc;

//     bcd bcd_inst_1 (
//         .in(bcd_inst_1_in),
//         .ones(bcd_inst_1_ones),
//         .tens(bcd_inst_1_tens)
//     );

//     wire [ADDR_WIDTH-1:0] bcd_inst_2_in;
//     wire [3:0] bcd_inst_2_ones;
//     wire [3:0] bcd_inst_2_tens;
//     assign bcd_inst_2_in = cpu_sp;
//     //assign bcd_inst_2_in = ps2_code[ADDR_WIDTH - 1 :0];

//     bcd bcd_inst_2 (
//         .in(bcd_inst_2_in),
//         .ones(bcd_inst_2_ones),
//         .tens(bcd_inst_2_tens)
//     );

//     //----------------- SSD INTERFACE ----------------//
//     wire [3:0] ssd_inst_1_in;
//     wire [6:0] ssd_inst_1_out;
//     assign ssd_inst_1_in = bcd_inst_1_ones;

//     ssd ssd_inst_1 (
//         .in(ssd_inst_1_in),
//         .out(ssd_inst_1_out)
//     );

//     wire [3:0] ssd_inst_2_in;
//     wire [6:0] ssd_inst_2_out;
//     assign ssd_inst_2_in = bcd_inst_1_tens;
//     ssd ssd_inst_2 (
//         .in(ssd_inst_2_in),
//         .out(ssd_inst_2_out)
//     );

//     wire [3:0] ssd_inst_3_in;
//     wire [6:0] ssd_inst_3_out;
//    // assign ssd_inst_3_in = bcd_inst_2_ones;
//    assign ssd_inst_3_in = bcd_inst_2_ones;
//     ssd ssd_inst_3 (
//         .in(ssd_inst_3_in),
//         .out(ssd_inst_3_out)
//     );

//     wire [3:0] ssd_inst_4_in;
//     wire [6:0] ssd_inst_4_out;
//     assign ssd_inst_4_in = bcd_inst_2_tens;
//     ssd ssd_inst_4 (
//         .in(ssd_inst_4_in),
//         .out(ssd_inst_4_out)
//     );

//     assign hex = {ssd_inst_4_out, ssd_inst_3_out, ssd_inst_2_out, ssd_inst_1_out};

//     //----------------- PS2 INTERFACE ----------------//
//     wire ps2_clk;
//     wire ps2_ps2_clk;
//     wire ps2_rst_n;
//     wire ps2_data;
//     wire [15:0] ps2_code;

//     assign ps2_clk = clk;
//     assign ps2_ps2_clk = kbd[0];
//     assign ps2_rst_n = rst_n;
//     assign ps2_data = kbd[1];

//     ps2 ps2_inst (
//         .clk(ps2_clk),
//         .ps2_clk(ps2_ps2_clk),
//         .rst_n(ps2_rst_n),
//         .ps2_data(ps2_data),
//         .code(ps2_code)
//     );

//     //----------------- SCAN CODES INTERFACE ----------------//
//     wire scan_codes_clk;
//     wire scan_codes_rst_n;
//     wire [15:0] scan_codes_code;
//     wire scan_codes_status;
//     wire [3:0] scan_codes_num;
//     wire scan_codes_control;

//     assign scan_codes_clk = clk;
//     assign scan_codes_rst_n = rst_n;
//     assign scan_codes_code = ps2_code;
//     assign scan_codes_status = cpu_status;
//     assign scan_codes_control = cpu_control;
//     assign cpu_in = {12'b0,scan_codes_num};
    
//     scan_codes scan_codes_inst (
//         .clk(scan_codes_clk),
//         .rst_n(scan_codes_rst_n),
//         .code(scan_codes_code),
//         .status(scan_codes_status),
//         .num(scan_codes_num),
//         .control(scan_codes_control)
//     );

//     //----------------- COLOR CODES INTERFACE ----------------//
//     wire [5:0] color_codes_num;
//     wire [23:0] color_codes_code;
//     assign color_codes_num = cpu_out[5:0];

//     color_codes color_codes_inst (
//         .num(color_codes_num),
//         .code(color_codes_code)
//     );

//     //----------------- VGA INTERFACE ----------------//

//     wire vga_clk;
//     wire vga_rst_n;
//     wire [23:0] vga_code;
//     wire vga_hsync;
//     wire vga_vsync;
//     wire [3:0] vga_red;
//     wire [3:0] vga_green;
//     wire [3:0] vga_blue;

//     assign vga_clk = clk;
//     assign vga_rst_n = rst_n;
//     assign vga_code = color_codes_code;
//     assign vga_hsync = mnt[13];
//     assign vga_vsync = mnt[12];
//     assign vga_red = mnt[11:8];
//     assign vga_green = mnt[7:4];
//     assign vga_blue = mnt[3:0];

//     vga vga_inst (
//         .clk(vga_clk),
//         .rst_n(vga_rst_n),
//         .code(vga_code),
//         .hsync(vga_hsync),
//         .vsync(vga_vsync),
//         .red(vga_red),
//         .green(vga_green),
//         .blue(vga_blue)
//     );


//     wire [23:0] vgacode;
//     color_codes COLOR_CODES (.num(cpu_out[5:0]), .code(vgacode));

//     vga VGA (.clk(clk), .rst_n(rst_n), .code(vgacode), .hsync(mnt[13]), .vsync(mnt[12]), .red(mnt[11:8]), .green(mnt[7:4]), .blue(mnt[3:0]));

//endmodule

module top #(
    parameter DIVISOR = 50_000_000,
    parameter FILE_NAME = "mem_init.mif",
    parameter ADDR_WIDTH = 6,
    parameter DATA_WIDTH = 16
) (
    input clk,
    input rst_n,
    input [1:0] kbd,
    input [2:0] btn,
    input [8:0] sw,
    output [13:0] mnt,
    output [9:0] led,
    output [27:0] hex
);
    
    wire slow_clk;
    clk_div #(.DIVISOR(DIVISOR)) CLK_DIV (.clk(clk), .rst_n(rst_n), .out(slow_clk));

    wire we;
    wire [ADDR_WIDTH - 1:0] addr;
    wire [DATA_WIDTH - 1:0] data;
    wire [DATA_WIDTH - 1:0] mem;
    memory #(.FILE_NAME(FILE_NAME), .ADDR_WIDTH(ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH)) MEMORY (.clk(slow_clk), .we(we), .addr(addr), .data(data), .out(mem));

    wire control, status;
    wire [DATA_WIDTH - 1:0] in;
    wire [ADDR_WIDTH - 1:0] pc, sp;
    wire [DATA_WIDTH - 1:0] out;
   
    cpu #(.ADDR_WIDTH(ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH)) CPU (.clk(slow_clk), .rst_n(rst_n), .mem(mem), .in(in), .control(control), .status(status), .we(we), .addr(addr), .data(data), .out(out), .pc(pc), .sp(sp));

    assign led[4:0] = out[4:0];
    assign led[5] = status;

    wire [3:0] ones_bcd1, tens_bcd1;
    bcd BCD1 (.in(pc[5:0]), .ones(ones_bcd1), .tens(tens_bcd1));
    ssd SSD1 (.in(ones_bcd1), .out(hex[6:0]));
    ssd SSD2 (.in(tens_bcd1), .out(hex[13:7]));
    
    wire [3:0] ones_bcd2, tens_bcd2;
    bcd BCD2 (sp[5:0], ones_bcd2, tens_bcd2);
    ssd SSD3 (.in(ones_bcd2), .out(hex[20:14]));
    ssd SSD4 (.in(tens_bcd2), .out(hex[27:21]));

    wire [15:0] ps2code;
    ps2 PS2 (.clk(clk), .rst_n(rst_n), .ps2_clk(kbd[0]), .ps2_data(kbd[1]), .code(ps2code));

    scan_codes SCAN_CODES (.clk(clk), .rst_n(rst_n), .code(ps2code), .status(status), .control(control), .num(in[3:0]));
    assign in[DATA_WIDTH - 1:4] = 0;

    wire [23:0] vgacode;
    color_codes COLOR_CODES (.num(out[5:0]), .code(vgacode));

    vga VGA (.clk(clk), .rst_n(rst_n), .code(vgacode), .hsync(mnt[13]), .vsync(mnt[12]), .red(mnt[11:8]), .green(mnt[7:4]), .blue(mnt[3:0]));

endmodule