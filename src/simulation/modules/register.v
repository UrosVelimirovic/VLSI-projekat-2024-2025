module register(
    input wire clk,
    input wire rst_n,
    input wire cl,
    input wire ld,
    input wire [3:0] in,
    input wire inc,
    input wire dec,
    input wire sr,
    input wire ir,
    input wire sl,
    input wire il,
    output wire [3:0] out
);

    reg [3:0] out_reg, out_reg_next;
    assign out = out_reg;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            out_reg <= 4'b0000;
        end
        else begin
            out_reg <= out_reg_next;
        end
    end

    always @(*) begin
        out_reg_next = out_reg; 
        if (cl) begin
            out_reg_next = 4'b0000;
        end
        else if (ld) begin
            out_reg_next = in;
        end
        else if (inc) begin
            out_reg_next = out_reg + 1;
        end
        else if (dec) begin
            out_reg_next = out_reg - 1;
        end
        else if (sr) begin
            out_reg_next = {ir, out_reg[3:1]};
        end
        else if (sl) begin
            out_reg_next = {out_reg[2:0], il};
        end
    end
endmodule