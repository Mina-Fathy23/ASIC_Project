module hamming_transeiver (
    input clk,
    input rst_n,
    input Tx_start,
    input [10:0] Tx_data,
    output Tx_busy,
    output RX_error,
    output Rx_valid,
    output [10:0] Rx_data
);


    wire [14:0] Tx_link_out;
    wire [14:0] Rx_link_in;

    hamming_transmitter transmitter (
        .clk(clk),
        .rst_n(rst_n),
        .Tx_start(Tx_start),
        .Tx_data(Tx_data),
        .Tx_busy(Tx_busy),
        .Tx_link_out(Tx_link_out)
    );

    hamming_receiver receiver (
        .clk(clk),
        .rst_n(rst_n),
        .Rx_link_in(Rx_link_in),
        .Rx_data(Rx_data),
        .RX_error(RX_error),
        .Rx_valid(Rx_valid)
    );

    // Connect the transmitter output to the receiver input
    assign Rx_link_in = Tx_link_out;
    
endmodule