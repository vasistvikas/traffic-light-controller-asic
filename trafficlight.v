`timescale 1ns/1ps

// Six-state, one-hot traffic-light controller.
// LED encoding: red=100, yellow=010, green=001.
module trafficlight (
    input wire clk,
    input wire rst,
    output reg [2:0] LED_NS,
    output reg [2:0] LED_WE
);
    parameter s0=6'b000001, s1=6'b000010, s2=6'b000100,
              s3=6'b001000, s4=6'b010000, s5=6'b100000;
    reg [5:0] state;
    reg [3:0] count;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= s0;
            count <= 4'd0;
        end else begin
            case (state)
                s0: if (count == 4'd14) begin count <= 0; state <= s1; end
                    else count <= count + 1'b1;
                s1: if (count == 4'd1) begin count <= 0; state <= s2; end
                    else count <= count + 1'b1;
                s2: if (count == 4'd2) begin count <= 0; state <= s3; end
                    else count <= count + 1'b1;
                s3: if (count == 4'd1) begin count <= 0; state <= s4; end
                    else count <= count + 1'b1;
                s4: if (count == 4'd1) begin count <= 0; state <= s5; end
                    else count <= count + 1'b1;
                s5: if (count == 4'd1) begin count <= 0; state <= s0; end
                    else count <= count + 1'b1;
                default: begin
                    // Recover from an invalid state through an all-red state.
                    state <= s5;
                    count <= 4'd0;
                end
            endcase
        end
    end

    always @(*) begin
        // Default all-red also prevents unintended latch inference.
        LED_NS = 3'b100;
        LED_WE = 3'b100;
        case (state)
            s0: LED_NS = 3'b001;
            s1: LED_NS = 3'b010;
            s2: begin end
            s3: LED_WE = 3'b001;
            s4: LED_WE = 3'b010;
            s5: begin end
            default: begin end
        endcase
    end
endmodule
