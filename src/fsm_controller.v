module fsm_controller(

    input clk,
    input reset,
    input enter,
    input [3:0] password,

    output reg access_granted,
    output reg access_denied,
    output reg locked

);


// Stored password
parameter STORED_PASSWORD = 4'b1010;


// Failed attempt counter
reg [1:0] attempts;


// State definitions
parameter IDLE    = 3'b000,
          CHECK   = 3'b001,
          GRANTED = 3'b010,
          DENIED  = 3'b011,
          LOCKED  = 3'b100;


// State registers
reg [2:0] current_state;
reg [2:0] next_state;
// State register
always @(posedge clk or posedge reset)
begin

    if (reset)
        current_state <= IDLE;

    else
        current_state <= next_state;

end
// Next-state logic
always @(*)
begin

    case(current_state)

        IDLE:
        begin
            if (enter)
                next_state = CHECK;
            else
                next_state = IDLE;
        end


        CHECK:
        begin
            if (password == STORED_PASSWORD)
                next_state = GRANTED;
            else
                next_state = DENIED;
        end


        GRANTED:
        begin
            next_state = IDLE;
        end


        DENIED:
        begin
            if (attempts >= 2)
                next_state = LOCKED;
            else
                next_state = IDLE;
        end


        LOCKED:
        begin
            next_state = LOCKED;
        end


        default:
        begin
            next_state = IDLE;
        end


    endcase

end
// Output logic and attempt counter
always @(posedge clk or posedge reset)
begin

    if (reset)
    begin
        access_granted <= 0;
        access_denied  <= 0;
        locked         <= 0;
        attempts       <= 0;
    end


    else
    begin

        case(current_state)

            IDLE:
            begin
                access_granted <= 0;
                access_denied  <= 0;
            end


            CHECK:
            begin
                // Waiting for state transition
            end


            GRANTED:
            begin
                access_granted <= 1;
                access_denied  <= 0;
                attempts       <= 0;
            end


            DENIED:
            begin
                access_granted <= 0;
                access_denied  <= 1;

                attempts <= attempts + 1;

                if (attempts >= 2)
                    locked <= 1;
            end


            LOCKED:
            begin
                access_granted <= 0;
                access_denied  <= 1;
                locked         <= 1;
            end


        endcase

    end

end
endmodule