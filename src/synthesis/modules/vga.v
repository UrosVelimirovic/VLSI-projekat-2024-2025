// vga.v
// module vga (
//     input wire clk,
//     input wire rst_n,
//     input wire [23:0] code,
//     output reg hsync,
//     output reg vsync,
//     output reg [3:0] red,
//     output reg [3:0] green,
//     output reg [3:0] blue
// );

//     // VGA 640x480 @ 60Hz timing parameters
//     localparam H_VISIBLE   = 640;
//     localparam H_FRONT     = 16;
//     localparam H_SYNC      = 96;
//     localparam H_BACK      = 48;
//     localparam H_TOTAL     = H_VISIBLE + H_FRONT + H_SYNC + H_BACK;

//     localparam V_VISIBLE   = 480;
//     localparam V_FRONT     = 10;
//     localparam V_SYNC      = 2;
//     localparam V_BACK      = 33;
//     localparam V_TOTAL     = V_VISIBLE + V_FRONT + V_SYNC + V_BACK;

//     // Counters for horizontal and vertical positions
//     reg [9:0] h_count;
//     reg [9:0] v_count;

//     // Horizontal and vertical sync generation
//     always @(posedge clk or negedge rst_n) begin
//         if (!rst_n) begin
//             h_count <= 0;
//             v_count <= 0;
//         end else begin
//             if (h_count == H_TOTAL - 1) begin
//                 h_count <= 0;
//                 if (v_count == V_TOTAL - 1)
//                     v_count <= 0;
//                 else
//                     v_count <= v_count + 1;
//             end else begin
//                 h_count <= h_count + 1;
//             end
//         end
//     end

//     // Generate sync signals
//     always @(*) begin
//         hsync = ~(h_count >= (H_VISIBLE + H_FRONT) && h_count < (H_VISIBLE + H_FRONT + H_SYNC));
//         vsync = ~(v_count >= (V_VISIBLE + V_FRONT) && v_count < (V_VISIBLE + V_FRONT + V_SYNC));
//     end

//     // Generate RGB signals
//     always @(*) begin
//         // Default black
//         red   = 4'b0000;
//         green = 4'b0000;
//         blue  = 4'b0000;

//         if (h_count < H_VISIBLE && v_count < V_VISIBLE) begin
//             // Determine if we are on left or right half
//             if (h_count < H_VISIBLE/2) begin
//                 // Left half - use upper 12 bits of code
//                 red   = code[23:20];
//                 green = code[19:16];
//                 blue  = code[15:12];
//             end else begin
//                 // Right half - use lower 12 bits of code
//                 red   = code[11:8];
//                 green = code[7:4];
//                 blue  = code[3:0];
//             end
//         end
//     end

// endmodule

module vga (
    input clk,
    input rst_n,
    input [23:0] code,
    output hsync,
    output vsync,
    output [3:0] red,
    output [3:0] green,
    output [3:0] blue
);

    reg [10:0] hcount;
    reg [9:0] vcount;

    localparam H_VISIBLE = 800;
    localparam H_FRONT   = 56;
    localparam H_SYNC    = 120;
    localparam H_BACK    = 64;
    localparam H_TOTAL   = H_VISIBLE + H_FRONT + H_SYNC + H_BACK;

    localparam V_VISIBLE = 600;
    localparam V_FRONT   = 37;
    localparam V_SYNC    = 6;
    localparam V_BACK    = 23;
    localparam V_TOTAL   = V_VISIBLE + V_FRONT + V_SYNC + V_BACK;

    always @(posedge clk, negedge rst_n) begin
        if (!rst_n) begin
            hcount <= 0;
            vcount <= 0;
        end else begin
            if (hcount == H_TOTAL - 1) begin
                hcount <= 0;
                if (vcount == V_TOTAL - 1)
                    vcount <= 0;
                else
                    vcount <= vcount + 1;
            end else begin
                hcount <= hcount + 1;
            end
        end
    end

    assign hsync = ~((hcount >= (H_VISIBLE + H_FRONT)) && (hcount < (H_VISIBLE + H_FRONT + H_SYNC)));
    assign vsync = ~((vcount >= (V_VISIBLE + V_FRONT)) && (vcount < (V_VISIBLE + V_FRONT + V_SYNC)));
    assign red = hcount < H_VISIBLE && vcount < V_VISIBLE ? (hcount < H_VISIBLE / 2 ? code[23:20] : code[11:8]) : 0;
    assign green = hcount < H_VISIBLE && vcount < V_VISIBLE ? (hcount < H_VISIBLE / 2 ? code[19:16] : code[7:4]) : 0;
    assign blue = hcount < H_VISIBLE && vcount < V_VISIBLE ? (hcount < H_VISIBLE / 2 ? code[15:12] : code[3:0]) : 0;
    
endmodule
