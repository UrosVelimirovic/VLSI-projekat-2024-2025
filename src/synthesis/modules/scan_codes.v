// scan_codes.v
module scan_codes (
    input wire clk,
    input wire rst_n,
    input wire [15:0] code,
    input wire status,
    output reg control,
    output reg [3:0] num
);

    reg go_on;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            num <= 4'b0000;
            control <= 1'b0;
            go_on <= 0;
        end else begin
      
            if(code == 16'd0) 
                go_on <= 1'b1;
            
            if (status) begin
                control <= 1'b0; // reset control по default
                if(go_on == 1'b1) begin
                    case (code)
                        16'hF07C: begin num <= 4'd0; control <= 1'b1; end // 0
                        16'hF069: begin num <= 4'd1; control <= 1'b1; end // 1
                        16'hF072: begin num <= 4'd2; control <= 1'b1; end // 2
                        16'hF07A: begin num <= 4'd3; control <= 1'b1; end // 3
                        16'hF06B: begin num <= 4'd4; control <= 1'b1; end // 4
                        16'hF073: begin num <= 4'd5; control <= 1'b1; end // 5
                        16'hF074: begin num <= 4'd6; control <= 1'b1; end // 6
                        16'hF06C: begin num <= 4'd7; control <= 1'b1; end // 7
                        16'hF075: begin num <= 4'd8; control <= 1'b1; end // 8
                        16'hF07D: begin num <= 4'd9; control <= 1'b1; end // 9
                        default: control <= 1'b0;
                    endcase
                end
            end else begin
                go_on <= 1'b0;
                control <= 1'b0; // ако status 0, control reset
            end
        end
    end

endmodule

// // scan_codes.v
// module scan_codes (
//     input wire clk,
//     input wire rst_n,
//     input wire [15:0] code,
//     input wire status,
//     output reg control,
//     output reg [3:0] num
// );

//     // PS/2 release codes (за цифре 0-9)
//     // Заједничко правило: отпуштање тастера има prefix 0xF0 + код тастера
//     // Користимо само основне шифре
//     always @(posedge clk or negedge rst_n) begin
//         if (!rst_n) begin
//             num <= 4'b0000;
//             control <= 1'b0;
//         end else begin
//             if (status) begin
//                 control <= 1'b0; // reset control по default
//                 case (code)
//                     16'hF07C: begin num <= 4'd0; control <= 1'b1; end // 0
//                     16'hF069: begin num <= 4'd1; control <= 1'b1; end // 1
//                     16'hF072: begin num <= 4'd2; control <= 1'b1; end // 2
//                     16'hF07A: begin num <= 4'd3; control <= 1'b1; end // 3
//                     16'hF06B: begin num <= 4'd4; control <= 1'b1; end // 4
//                     16'hF073: begin num <= 4'd5; control <= 1'b1; end // 5
//                     16'hF074: begin num <= 4'd6; control <= 1'b1; end // 6
//                     16'hF06C: begin num <= 4'd7; control <= 1'b1; end // 7
//                     16'hF075: begin num <= 4'd8; control <= 1'b1; end // 8
//                     16'hF07D: begin num <= 4'd9; control <= 1'b1; end // 9
//                     default: control <= 1'b0;
//                 endcase
//             end else begin
//                 control <= 1'b0; // ако status 0, control reset
//             end
//         end
//     end

// endmodule

// module scan_codes (
//     input wire clk,
//     input wire rst_n,
//     input wire [15:0] code,
//     input wire status,
//     output reg control,
//     output reg [3:0] num
// );

//     reg [3:0] prev_num;  

//     always @(posedge clk or negedge rst_n) begin
//         if (!rst_n) begin
//             num <= 4'b0000;
//             prev_num <= 4'b0000; 
//             control <= 1'b0;
//         end else begin
//             if (status) begin
                
//                 case (code)
//                     16'hF07C: begin num <= 4'd0; end 
//                     16'hF069: begin num <= 4'd1; end 
//                     16'hF072: begin num <= 4'd2; end 
//                     16'hF07A: begin num <= 4'd3; end 
//                     16'hF06B: begin num <= 4'd4; end 
//                     16'hF073: begin num <= 4'd5; end 
//                     16'hF074: begin num <= 4'd6; end 
//                     16'hF06C: begin num <= 4'd7; end 
//                     16'hF075: begin num <= 4'd8; end 
//                     16'hF07D: begin num <= 4'd9; end 
//                     default: begin num <= prev_num; end  
//                 endcase

//                 if (num != prev_num) begin
//                     control <= 1'b1;  
//                 end else begin
//                     control <= 1'b0; 
//                 end
//             end else begin
//                 prev_num <= num;  
//                 control <= 1'b0;  
//             end
//         end
//     end

// endmodule
