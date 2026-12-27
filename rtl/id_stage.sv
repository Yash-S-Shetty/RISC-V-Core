// Instruction Decode Stage
// 14 Jul 2026
// id_stage.sv

module id_stage(
    input logic i_clk,
    input logic i_reset_n, 
    input logic [31:0] i_pc,    // from IF
    input logic [31:0] i_instruction,   // from IF
    input logic [4:0] i_wb_addr,    // Writeback Address
    input logic [31:0] i_wb_data,   // Writeback Data
    input logic i_wr_en,    // Writeback Enable
    input logic [31:0] i_pc_plus_4,
    output logic [31:0] o_pc,   // For EX stage
    output logic [31:0] o_rs1_data, // From Regfile
    output logic [31:0] o_rs2_data, // From Regfile
    output logic [31:0] o_imm,  // From immediate genrator
    output logic [2:0] o_funct3, // funct3   
    output logic [3:0] o_alu_ctrl, // ALU operation selection
    output logic [2:0] o_imm_sel, // Immediate type select
    output logic o_alu_src, // 0 for rs2 and 1 for immediate
    output logic o_reg_wr, // Register-file write enable
    output logic o_mem_rd, // Data Memory Read
    output logic o_mem_wr, // Data Memory Write
    output logic [1:0] o_result_src, // 00 = ALU, 01=Mem 10=PC+4 11=PC+IMM
    output logic o_jump, // Jump
    output logic o_branch, // Branch
    output logic o_jalr, // JALR
    output logic [31:0] o_pc_plus_4,
    output logic [4:0] o_rs1_addr,
    output logic [4:0] o_rs2_addr,
    output logic [4:0] o_rd_addr
);


regfile regfile1(
    .i_clk(i_clk),
    .i_wr_en(i_wr_en),
    .i_rst_n(i_reset_n),
    .i_rs1_address(i_instruction[19:15]),
    .i_rs2_address(i_instruction[24:20]),
    .i_rd_address(i_wb_addr),
    .i_rd_wb(i_wb_data),
    .o_rs1_data(o_rs1_data),
    .o_rs2_data(o_rs2_data)
);

imm_gen imm_gen1(
    .i_inst(i_instruction),
    .i_imm_sel(o_imm_sel),
    .o_ext_imm(o_imm)
);

decoder decoder1(
    .i_opcode(i_instruction[6:0]), // 7-bit Opcode
    .i_funct3(i_instruction[14:12]), // funct3  
    .i_funct7_b5(i_instruction[30]), // Only the bit inst[30] 
    .o_alu_ctrl(o_alu_ctrl), // ALU operation selection
    .o_imm_sel(o_imm_sel), // Immediate type select
    .o_alu_src(o_alu_src), // 0 for rs2 and 1 for immediate
    .o_reg_wr(o_reg_wr), // Register-file write enable
    .o_mem_rd(o_mem_rd), // Data Memory Read
    .o_mem_wr(o_mem_wr), // Data Memory Write
    .o_result_src(o_result_src), // 00 = ALU, 01=Mem 10=PC+4 11=PC+IMM
    .o_jump(o_jump), // Jump
    .o_branch(o_branch), // Branch
    .o_jalr(o_jalr)
);

assign o_pc = i_pc;
assign o_funct3 = i_instruction[14:12];
assign o_pc_plus_4 = i_pc_plus_4;
assign o_rs1_addr = i_instruction[19:15];
assign o_rs2_addr = i_instruction[24:20];
assign o_rd_addr = i_instruction[11:7];

endmodule