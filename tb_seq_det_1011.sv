module tb_seq_det_1011;
    logic clk;
    logic rst;
    logic din;
    logic detected;

    seq_det_1011 dut (
        .clk(clk),
        .rst(rst),
        .din(din),
        .detected(detected)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task automatic send_bit(input logic b);
        @(negedge clk);
        din = b;
        @(posedge clk);
    endtask

    initial begin
        rst = 1'b1;
        din = 1'b0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst = 1'b0;

        send_bit(1'b1);
        send_bit(1'b0);
        send_bit(1'b1);
        send_bit(1'b1);
        send_bit(1'b0);
        send_bit(1'b1);
        send_bit(1'b1);
        send_bit(1'b0);

        repeat (3) @(posedge clk);
        $display("Simulation completed at time %0t", $time);
        $finish;
    end
endmodule
