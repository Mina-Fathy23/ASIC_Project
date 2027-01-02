`timescale 1ns/1ps

// Reads the packets written by matlab/verify_rtl.m, sends them through the TX
// and RX, and logs the outputs. The comparison is done by verify_rtl.m.
module TB_matlab;

    reg clk, rst_n, Tx_start;
    reg  [10:0] Tx_data;
    wire Tx_busy, RX_error, Rx_valid;
    wire [14:0] Tx_link_out;
    wire [10:0] Rx_data;

    reg [10:0] data;
    reg [14:0] hdr_err, pay_err;    // a 1 flips that bit on the link
    reg [14:0] err;                 // error applied to the current word
    reg [14:0] hdr_word, pay_word;
    reg hdr_valid, hdr_error;
    integer fin, fout;

    hamming_transmitter tx (.clk(clk), .rst_n(rst_n), .Tx_start(Tx_start), .Tx_data(Tx_data),
                            .Tx_busy(Tx_busy), .Tx_link_out(Tx_link_out));

    // The link between TX and RX, with the errors added
    hamming_receiver rx (.clk(clk), .rst_n(rst_n), .Rx_link_in(Tx_link_out ^ err),
                         .Rx_data(Rx_data), .RX_error(RX_error), .Rx_valid(Rx_valid));

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst_n = 0; Tx_start = 0; Tx_data = 0; err = 0;
        fin  = $fopen("vectors/stimulus/packets.txt", "r");
        fout = $fopen("vectors/rtl_output/rtl_output.txt", "w");
        repeat (2) @(negedge clk);
        rst_n = 1;

        // One packet per line: data, header error, payload error
        while ($fscanf(fin, "%b %b %b", data, hdr_err, pay_err) == 3) begin
            // Start a packet and wait for the header
            @(negedge clk);
            Tx_data = data;
            Tx_start = 1;
            @(negedge clk);
            while (Tx_busy !== 1'b1) @(negedge clk);
            Tx_start = 0;
            hdr_word = Tx_link_out;
            err = hdr_err;

            // Payload is on the link, RX shows the header result
            @(negedge clk);
            pay_word  = Tx_link_out;
            hdr_valid = Rx_valid;
            hdr_error = RX_error;
            err = pay_err;

            // RX shows the payload result
            @(negedge clk);
            err = 0;
            $fdisplay(fout, "%b %b %b %b %b %b %b", hdr_word, pay_word,
                      hdr_valid, hdr_error, Rx_valid, RX_error, Rx_data);
        end

        $fclose(fin);
        $fclose(fout);
        $finish;
    end

    // Stop if the TX never answers
    initial begin
        #1000000;
        $display("TIMEOUT");
        $finish;
    end

endmodule
