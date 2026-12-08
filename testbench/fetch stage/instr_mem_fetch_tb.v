`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 12:21:39 PM
// Design Name: 
// Module Name: instr_mem_fetch_tb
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


module instr_mem_fetch_tb();
        
        reg clk_tb = 1, rst_tb; 
        reg [31:0] addr_tb; 
        wire [31:0] data_tb;
        
        instr_mem_fetch INSTR_MEM_FETCH_TB (
                    .clk(clk_tb),
                    .reset(rst_tb),
                    .addr(addr_tb),
                    .data(data_tb)
                    );
        always 
            #5 clk_tb = ~clk_tb; 
        
        initial 
            begin 
                rst_tb = 1; 
                addr_tb = 32'h1; 
             #50
                rst_tb = 0; 
             #50
                addr_tb = 32'h12;
             #50 
                addr_tb = 32'h5; 
             #50 
                addr_tb = 32'h8; 
             #50 
                addr_tb = 32'h123;
             $finish;
            end         
                    
endmodule
