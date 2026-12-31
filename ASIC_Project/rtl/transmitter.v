module hamming_transmitter (
    input clk,
    input rst_n,
    input Tx_start,
    input [10:0] Tx_data,
    output Tx_busy,
    output [14:0] Tx_link_out
);

    function [3:0] Hamming_parity_generator;
        input [10:0] data;
        begin
            Hamming_parity_generator[3] = data[0] ^ data[1] ^ data[2] ^ data[4] ^ data[6] ^ data[7] ^ data[10];
            Hamming_parity_generator[2] = data[2] ^ data[3] ^ data[4] ^ data[5] ^ data[7] ^ data[9] ^ data[10];
            Hamming_parity_generator[1] = data[1] ^ data[2] ^ data[3] ^ data[4] ^ data[6] ^ data[8] ^ data[9];
            Hamming_parity_generator[0] = data[0] ^ data[1] ^ data[2] ^ data[3] ^ data[5] ^ data[7] ^ data[8];
        end
    endfunction

    parameter IDLE = 2'b00, WORD_0 = 2'b01, WORD_1 = 2'b10;
    parameter HEADER_DATA = 11'h7EB;
    reg [1:0] cs, ns;

    // State transition logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            cs <= IDLE;
        else
            cs <= ns;
    end

    //Next state logic
    always @(*) begin
        case (cs)
            IDLE: ns = Tx_start ? WORD_0 : IDLE;
            WORD_0: ns = WORD_1;
            WORD_1: ns = Tx_start ? WORD_0 : IDLE;
            default: ns = IDLE;
        endcase
    end

    //output logic
    assign Tx_link_out = (cs == WORD_0) ? {HEADER_DATA, Hamming_parity_generator(HEADER_DATA)} : 
                         (cs == WORD_1) ? {Tx_data, Hamming_parity_generator(Tx_data)} : 15'b0;

    assign Tx_busy = (cs != IDLE);
    
endmodule