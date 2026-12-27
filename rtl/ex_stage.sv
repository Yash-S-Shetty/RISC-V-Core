// Execute Stage
// 14 July 2026
// ex_stage.sv

module ex_stage(
    input logic [31:0] i_pc,   
    input logic [31:0] i_pc_plus_4,
    input logic [31:0] i_rs1_data, 
    input logic [31:0] i_rs2_data,
    input logic [31:0] i_imm,
    input logic [2:0] i_funct3, 
    input logic [3:0] i_alu_ctrl, 
    input logic i_alu_src, 
    input logic [4:0] i_rd_addr,
    input logic i_reg_wr, 
    input logic i_mem_rd, 
    input logic i_mem_wr, 
    input logic [1:0] i_result_src, 
    input logic i_jump, 
    input logic i_branch,
    input logic i_jalr, 
    output logic [31:0] o_alu_result, 
    output logic [31:0] o_branch_target,
    output logic [31:0] o_rs2_data,
    output logic [4:0] o_rd_addr,
    output logic o_reg_wr, 
    output logic o_mem_rd, 
    output logic o_mem_wr, 
    output logic [1:0] o_result_src, 
    output logic [31:0] o_pc_plus_4
);


logic [31:0] alu_in2;

assign alu_in2 = i_alu_src ? i_imm : i_rs2_data;

assign o_rs2_data   = i_rs2_data;
assign o_result_src = i_result_src;
assign o_reg_wr      = i_reg_wr;
assign o_mem_rd      = i_mem_rd;
assign o_mem_wr      = i_mem_wr;
assign o_rd_addr     = i_rd_addr;
assign o_pc_plus_4   = i_pc_plus_4;

alu alu1(
    .i_rs1(i_rs1_data),  
    .i_rs2(alu_in2),      
    .i_alu_ctrl(i_alu_ctrl), 
    .o_result(o_alu_result),   
    .o_zero()    
);

branch_adder branch_adder1(
    .i_pc(i_pc),
    .i_imm(i_imm),
    .o_branch_target(o_branch_target)
);

endmodule