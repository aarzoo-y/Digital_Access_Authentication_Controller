module authentication_controller(
    input clk,
    input reset,
    input [3:0] password,
    input enter,
    output access_granted,
    output access_denied,
    output locked
);

reg [2:0] current_state;
reg [1:0] attempts;
wire [2:0] next_state;
localparam IDLE   = 3'b000;
localparam CHECK  = 3'b001;
localparam GRANTED = 3'b010;
localparam DENIED = 3'b011;
localparam LOCKED = 3'b100;

fsm_controller controller(

    .clk(clk),
    .reset(reset),
    .enter(enter),
    .password(password),

    .access_granted(access_granted),
    .access_denied(access_denied),
    .locked(locked)

);
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        attempts <= 2'b00;
    end
    else begin
        current_state <= next_state;
    end
end

endmodule