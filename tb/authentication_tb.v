`timescale 1ns/1ps

module authentication_tb;


// Inputs
reg clk;
reg reset;
reg enter;
reg [3:0] password;


// Outputs
wire access_granted;
wire access_denied;
wire locked;



// Connect our design
authentication_controller dut(

    .clk(clk),
    .reset(reset),
    .enter(enter),
    .password(password),

    .access_granted(access_granted),
    .access_denied(access_denied),
    .locked(locked)

);



// Clock generation
always #5 clk = ~clk;



// Test sequence
initial
begin

    // Create waveform file
    $dumpfile("waveforms/authentication.vcd");
    $dumpvars(0, authentication_tb);


    // Initial values
    clk = 0;
    reset = 1;
    enter = 0;
    password = 4'b0000;


    // Reset system
    #10;
    reset = 0;


    // Correct password
    #10;
    password = 4'b1010;
    enter = 1;

    #10;
    enter = 0;


    // Wrong password attempt 1
    #20;
    password = 4'b1111;
    enter = 1;

    #10;
    enter = 0;


    // Wrong password attempt 2
    #20;
    password = 4'b1111;
    enter = 1;

    #10;
    enter = 0;


    // Wrong password attempt 3
    #20;
    password = 4'b1111;
    enter = 1;

    #10;
    enter = 0;


    // Finish simulation
    #50;
    $finish;


end


endmodule