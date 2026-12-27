// Instruction Fetch Stage 
// if_stage
// 10 July 2026


module if_stage(
    input logic i_clk,                      // System clock 
    input logic i_reset_n,                  // Forces PC to 0
    input logic i_stall,                    // Stall signal from hazard unit; when high pc hold current value
    input logic i_redirect_valid,           // from EX stage; 1 = Override seq fetch for branch/jump
    input logic [31:0] i_redirect_target,   // The branch/jump address
    input  logic [31:0] i_imem_rdata,
    output logic [31:0] o_imem_addr,
    output logic [31:0] o_pc,               // PC Value from the mux
    output logic [31:0] o_instruction,       // Instruction from the Memory
    output logic [31:0] o_pc_plus_4         // PC+4 from the PC Adder
);

logic [31:0] pc_next; // From the MUX to Register 
logic [31:0] pc_plus_4; // From the Adder to MUX
logic pc_en;

pc_adder pc_adder_1(
    .i_pc(o_pc), // current PC value
    .o_pc_plus_4(pc_plus_4)
);

pc_reg pc_reg_1(
    .i_clk(i_clk),
    .i_reset_n(i_reset_n),
    .i_en(pc_en),
    .i_pc_next(pc_next),
    .o_pc(o_pc)
);

assign pc_next = i_redirect_valid ? i_redirect_target : pc_plus_4;
assign pc_en   = i_redirect_valid || !i_stall;
assign o_imem_addr  = o_pc;
assign o_instruction = i_imem_rdata;
assign o_pc_plus_4 = pc_plus_4;

endmodule