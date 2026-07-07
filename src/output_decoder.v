module output_decoder(
    input [2:0] current_state,
    output reg access_granted,
    output reg access_denied,
    output reg locked
);

localparam IDLE     = 3'b000;
localparam CHECK    = 3'b001;
localparam GRANTED  = 3'b010;
localparam DENIED   = 3'b011;
localparam LOCKED   = 3'b100;


always @(*) begin

    access_granted = 0;
    access_denied = 0;
    locked = 0;

    case(current_state)

        GRANTED:
            access_granted = 1;

        DENIED:
            access_denied = 1;

        LOCKED:
            locked = 1;

        default:
            begin
                access_granted = 0;
                access_denied = 0;
                locked = 0;
            end

    endcase

end

endmodule