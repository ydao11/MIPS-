`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 11:33:30 AM
// Design Name: 
// Module Name: adder_fetch_tb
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


module adder_fetch_tb();

    reg [31:0] pcin_tb; 
    reg rst_tb; 
    wire [31:0] pcout_tb; 
    
    
     adder_fetch ADDER_FETCH_TB (
            .rst(rst_tb),
            .pcin(pcin_tb),
            .pcout(pcout_tb)
            );
     
        initial 
            begin 
                rst_tb = 1;
                pcin_tb = 32'd0; 
             #100
                rst_tb = 0;
                pcin_tb = 32'd89; 
             #100
                pcin_tb = 32'd123;
             #100
                pcin_tb = 32'd574;
             #100
             $finish; 
            end      
            
endmodule
