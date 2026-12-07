`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/29/2026 10:27:15 AM
// Design Name: 
// Module Name: fetch_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module fetch_tb();
       
        reg clk_tb = 1, rst_tb, ex_mem_pc_src_tb;
        reg  [31:0] ex_mem_npc_tb;
        wire [31:0] if_id_instr_tb;
        wire [31:0] if_id_npc_tb;
        
        
        fetch FETCH_TB (
                .clk(clk_tb),
                .rst(rst_tb),
                .ex_mem_pc_src(ex_mem_pc_src_tb),
                .ex_mem_npc(ex_mem_npc_tb),
                .if_id_instr(if_id_instr_tb),
                .if_id_npc(if_id_npc_tb)
                        );
       
        always 
            #5 clk_tb = ~clk_tb; 
        
        initial 
            begin
                rst_tb           = 1'b1;
                ex_mem_pc_src_tb = 1'b0;
                ex_mem_npc_tb    = 32'hFFFFFFFF;
        
                #50;
                rst_tb = 1'b0;
                
                #50;
                ex_mem_npc_tb    = 32'h00000000;
                ex_mem_pc_src_tb = 1'b1;
        
                #50;
                ex_mem_pc_src_tb = 1'b0;
        
                #100;
                $finish;
            end
                 
endmodule
