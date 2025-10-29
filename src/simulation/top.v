module top;

    reg [2:0] oc;
    reg [3:0]  a;
    reg [3:0]  b;
    wire [3:0] f;

    alu alu_inst (
        .oc(oc),
        .a(a),
        .b(b),
        .f(f)
    );
    
    reg clk;
    reg rst_n;
    reg cl;
    reg ld;
    reg [3:0] in;
    reg inc;
    reg dec;
    reg sr;
    reg ir;
    reg sl;
    reg il;
    wire [3:0] out;

    register reg_inst (
        .clk(clk),
        .rst_n(rst_n),
        .cl(cl),
        .ld(ld),
        .in(in),
        .inc(inc),
        .dec(dec),
        .sr(sr),
        .ir(ir),
        .sl(sl),
        .il(il),
        .out(out)
    );

    integer i;

    always
        #5 clk = ~clk;

    initial begin
        for(i = 11'h000; i <= 11'h7FF; i = i + 1) begin
            {oc, a, b} = i[10:0];
            #5;
            $display("TIME: %10d, oc: %b, a: %b, b: %b => f: %b", $time, oc, a, b, f);
        end
        $stop;

        rst_n = 1'b0; clk = 1'b0;
        #2 rst_n = 1'b1;
        repeat(1000) begin
            {cl, ld, in, inc, dec, sr, ir, sl, il} = $urandom & 12'hFFF;
            #10;
        end
        $finish;
    end 

    always @(out)  begin
        $display("TIME: %10d, cl: %b, ld: %b, in: %b, inc: %b, dec: %b, sr: %b, ir: %b, sl: %b, il: %b => out: %b", 
                    $time, cl, ld, in, inc, dec, sr, ir, sl, il, out);
    end

endmodule

