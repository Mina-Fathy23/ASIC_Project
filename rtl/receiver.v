module hamming_receiver (
    input clk,
    input rst_n,
    input [14:0] Rx_link_in,
    output reg[10:0] Rx_data,
    output reg RX_error,
    output reg Rx_valid
);

    function Hamming_parity_checker;
        input [14:0] rx_data;
         reg [3:0] parity ;
         reg [10:0] data ;
        begin
           data = rx_data[14:4];
            parity[3] = data[0] ^ data[1] ^ data[2] ^ data[4] ^ data[6] ^ data[7] ^ data[10];
            parity[2] = data[2] ^ data[3] ^ data[4] ^ data[5] ^ data[7] ^ data[9] ^ data[10];
            parity[1] = data[1] ^ data[2] ^ data[3] ^ data[4] ^ data[6] ^ data[8] ^ data[9];
            parity[0] = data[0] ^ data[1] ^ data[2] ^ data[3] ^ data[5] ^ data[7] ^ data[8];

            if(parity == rx_data[3:0])
                Hamming_parity_checker = 1'b1; // No error
            else
                Hamming_parity_checker = 1'b0; // Error detected
        end
    endfunction

    parameter IDLE = 2'b00, WORD_0 = 2'b01, WORD_1 = 2'b10;
    parameter HEADER_DATA = 11'h7EB;
    reg [1:0] cs, ns;
    reg [10:0] data_reg;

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
            IDLE: ns = ((Rx_link_in[14:4] == HEADER_DATA) &&
                      Hamming_parity_checker(Rx_link_in))
                     ? WORD_0 : IDLE;
            WORD_0: ns  = IDLE;
            default: ns = IDLE;
        endcase
    end

    //output logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            Rx_data  <= 11'b0;
            RX_error <= 1'b0;
            Rx_valid <= 1'b0;
        end
        else begin
            RX_error <= 1'b0;
            Rx_valid <= 1'b0;

            case (cs)
                IDLE: begin
                     if (Rx_link_in != 15'b0) begin
                    if ((Rx_link_in[14:4] == HEADER_DATA) &&
                        Hamming_parity_checker(Rx_link_in))
                            Rx_valid <= 1'b1;
                        else
                            RX_error <= 1'b1;
                    end
                end

                WORD_0: begin
                    if (Hamming_parity_checker(Rx_link_in)) begin
                        Rx_data <= Rx_link_in[14:4];
                        Rx_valid <= 1'b1;
                    end
                    else begin
                        RX_error <= 1'b1;
                         Rx_data <= 11'b0;
                    end
                end
            endcase
        end
    end

endmodule