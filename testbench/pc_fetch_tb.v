`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 11:37:30 AM
// Design Name: 
// Module Name: pc_fetch_tb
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


module pc_fetch_tb();

        reg clk_tb = 1, rst_tb;
        reg [31:0] pc_in_tb; 
        wire [31:0] pc_out_tb; 

        pc_fetch PC_FETCH_TB(
                    .clk(clk_tb),
                    .reset(rst_tb),
                    .pc_in(pc_in_tb),
                    .pc_out(pc_out_tb)
                    );
        always 
            #5 clk_tb = ~clk_tb;            
        
        
        initial 
            begin 
                rst_tb = 1; 
                pc_in_tb = 32'h64;
            #100
                rst_tb = 0; 
            #100
                pc_in_tb = 32'h32;
            #100
                pc_in_tb = 32'h1243;
            #500
            $finish;           
            end                 
                    
endmodule
