`timescale 1ns / 1ps

module day1_input(
input clk, reset,
output reg [15:0] zero_counter
    );
    
reg [15:0] mem_block [0:9000];
reg [13:0] index;

reg [15:0] direction, rotation;
reg [7:0] current_pos = 50;

reg [15:0] zero_crossing = 0;
reg [15:0] distance = 0;

reg signed [15:0] new_pos;
    
initial
begin
    $readmemh("input_hex.data", mem_block);
    direction = 0;
    rotation = 0;
    new_pos = 0;
    zero_counter = 0;
end

always @(*)
begin
    zero_crossing = rotation / 100;
    distance = rotation % 100;
    new_pos = current_pos;
    
    if(direction == 15'h4c) //Moving Left
    begin
        new_pos = current_pos - distance;
        if(new_pos < 0)
        begin
            new_pos = 100 + new_pos;
            if(current_pos != 0)
                zero_crossing = zero_crossing + 1;
        end
    end
    else    //Moving Right
    begin
        new_pos = current_pos + distance;
        if(new_pos >= 100)
        begin
            new_pos = new_pos - 100;
            if(new_pos != 0)
                zero_crossing = zero_crossing + 1;
        end
    end
    
    if(new_pos == 0)
        zero_crossing= zero_crossing + 1;
end    


always @(posedge clk)
begin
    if(reset == 1)
        index <= 0;
    else
    begin
        direction <= mem_block[index];
        rotation <= mem_block[index + 1];
            
        zero_counter <= zero_counter + zero_crossing;
        current_pos <= new_pos;
        
        index <= index + 2;
    end
end
endmodule
