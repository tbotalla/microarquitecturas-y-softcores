`timescale 1 ns / 1 ps

// Connects AXI slave registers to VHDL entity alu.
// slv_reg0[1:0] opcode, slv_reg1[3:0] A, slv_reg2[3:0] B
// slv_reg3 readback: [3:0] result, [4] carry, [5] overflow

module alu_ip_user_logic #(
    parameter integer LED_WIDTH = 4
) (
    input  wire [31:0] slv_reg0,
    input  wire [31:0] slv_reg1,
    input  wire [31:0] slv_reg2,
    output wire [31:0] slv_reg3_out,
    output wire [LED_WIDTH-1:0] LED
);

    wire [1:0] opcode_i = slv_reg0[1:0];
    wire [3:0] a_i       = slv_reg1[3:0];
    wire [3:0] b_i       = slv_reg2[3:0];
    // Keep these nets so Vivado can probe them with the System ILA
    (* mark_debug = "true" *) wire [3:0] result_o;
    (* mark_debug = "true" *) wire       carry_o;
    (* mark_debug = "true" *) wire       overflow_o;
    (* mark_debug = "true" *) wire [LED_WIDTH-1:0] dbg_led;

    alu alu_inst (
        .opcode_i   (opcode_i),
        .a_i        (a_i),
        .b_i        (b_i),
        .result_o   (result_o),
        .carry_o    (carry_o),
        .overflow_o (overflow_o)
    );

    assign LED = result_o[LED_WIDTH-1:0];
    assign dbg_led = LED;
    assign slv_reg3_out = {26'b0, overflow_o, carry_o, result_o};

endmodule