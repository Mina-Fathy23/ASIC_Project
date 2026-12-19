`timescale 1ns/1ps

module tb_hamming_project;

    reg clk;
    reg rst_n;
    reg tx_start;
    reg  [10:0] tx_data;
    wire tx_busy;
    wire [14:0] tx_link_out;
    reg  [14:0] rx_link_in;
    wire [10:0] rx_data;
    wire RX_error;
    wire Rx_valid;
    reg top_tx_start;
    reg  [10:0] top_tx_data;
    wire top_tx_busy;
    wire top_RX_error;
    wire top_Rx_valid;
    wire [10:0] top_Rx_data;
    integer errors;
    integer checks;
    integer i, j, k;
    reg [10:0] test_data;
    reg [14:0] test_word;
    reg [14:0] mask1, mask2;

    hamming_transmitter tx_dut (.clk(clk),.rst_n(rst_n),.Tx_start(tx_start),.Tx_data(tx_data),.Tx_busy(tx_busy),.Tx_link_out(tx_link_out));

    hamming_receiver rx_dut (.clk(clk),.rst_n(rst_n),.Rx_link_in(rx_link_in),.Rx_data(rx_data),.RX_error(RX_error),.Rx_valid(Rx_valid));

    hamming_transeiver top_dut (.clk(clk),.rst_n(rst_n),.Tx_start(top_tx_start),.Tx_data(top_tx_data),.Tx_busy(top_tx_busy),.RX_error(top_RX_error),.Rx_valid(top_Rx_valid),
        .Rx_data(top_Rx_data));

    always #5 clk = ~clk;



    function [3:0] golden_parity;
        input [10:0] d;
        begin
            golden_parity[3] =d[0] ^ d[1] ^ d[2] ^ d[4] ^ d[6] ^ d[7] ^ d[10];

            golden_parity[2] =d[2] ^ d[3] ^ d[4] ^ d[5] ^ d[7] ^ d[9] ^ d[10];

            golden_parity[1] =d[1] ^ d[2] ^ d[3] ^ d[4] ^ d[6] ^ d[8] ^ d[9];

            golden_parity[0] =d[0] ^ d[1] ^ d[2] ^ d[3] ^ d[5] ^ d[7] ^ d[8];
        end
    endfunction


    // Encode 11-bit data into 15-bit codeword

    function [14:0] encode_word;
        input [10:0] d;
        begin
            encode_word = {d, golden_parity(d)};
        end
    endfunction


    // Reset all modules

    task reset_dut;
        begin
            @(negedge clk);

            rst_n = 1'b0;
            tx_start = 1'b0;
            tx_data = 11'h000;
            rx_link_in = 15'h0000;
            top_tx_start = 1'b0;
            top_tx_data = 11'h000;

            repeat (2) @(posedge clk);
            #1;

            checks = checks + 3;

            if (tx_busy !== 1'b0) begin
                errors = errors + 1;
                $display("ERROR: TX busy is not zero after reset");
            end

            if (tx_link_out !== 15'h0000) begin
                errors = errors + 1;
                $display("ERROR: TX output is not zero after reset");
            end

            if (top_tx_busy !== 1'b0) begin
                errors = errors + 1;
                $display("ERROR: Top TX busy is not zero after reset");
            end

            rst_n = 1'b1;

            @(negedge clk);
        end
    endtask


    // Test one TX packet

    task tx_packet_test;
        input [10:0] d;

        reg [14:0] exp_header;
        reg [14:0] exp_payload;

        begin
            exp_header  = encode_word(11'h7EB);
            exp_payload = encode_word(d);

            @(negedge clk);

            tx_data = d;
            tx_start = 1'b1;

            // Header cycle
            @(posedge clk);
            #1;

            checks = checks + 2;

            if (tx_busy !== 1'b1) begin
                errors = errors + 1;
                $display("ERROR: TX busy not asserted during header");
            end

            if (tx_link_out !== exp_header) begin
                errors = errors + 1;
                $display("ERROR: Wrong TX header");
            end

            // Payload cycle
            @(posedge clk);
            #1;

            checks = checks + 2;

            if (tx_busy !== 1'b1) begin
                errors = errors + 1;
                $display("ERROR: TX busy not asserted during payload");
            end

            if (tx_link_out !== exp_payload) begin
                errors = errors + 1;
                $display("ERROR: Wrong TX payload or parity");
            end

            // End packet
            @(negedge clk);
            tx_start = 1'b0;

            @(posedge clk);
            #1;

            checks = checks + 2;

            if (tx_busy !== 1'b0) begin
                errors = errors + 1;
                $display("ERROR: TX busy did not return to zero");
            end

            if (tx_link_out !== 15'h0000) begin
                errors = errors + 1;
                $display("ERROR: TX output did not return to zero");
            end
        end
    endtask


    // Test one RX packet

    task rx_packet_test;

        input [14:0] header_word;
        input [14:0] payload_word;

        input [10:0] expected_data;

        input expect_header_ok;
        input expect_payload_ok;

        input [8*48-1:0] label_text;

        begin

            reset_dut;

            // Send header
            rx_link_in = header_word;

            @(posedge clk);
            #1;
$display("HEADER: time=%0t rst_n=%b Rx_link_in=%h Rx_data=%h RX_error=%b Rx_valid=%b",
         $time, rst_n, rx_link_in, rx_data, RX_error, Rx_valid);

            checks = checks + 2;

            if (expect_header_ok) begin

                if (Rx_valid !== 1'b1) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - header not valid", label_text);
                end

                if (RX_error !== 1'b0) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - wrong header error", label_text);
                end

            end
            else begin

                if (Rx_valid !== 1'b0) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - bad header accepted", label_text);
                end

                if (RX_error !== 1'b1) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - header error not detected", label_text);
                end

            end


            // Send payload
            @(negedge clk);
            rx_link_in = payload_word;

            @(posedge clk);
            #1;
$display("PAYLOAD: time=%0t rst_n=%b Rx_link_in=%h Rx_data=%h RX_error=%b Rx_valid=%b",
         $time, rst_n, rx_link_in, rx_data, RX_error, Rx_valid);
            if (expect_header_ok && expect_payload_ok) begin

                checks = checks + 3;

                if (Rx_valid !== 1'b1) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - payload not valid", label_text);
                end

                if (RX_error !== 1'b0) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - unexpected payload error", label_text);
                end

                if (rx_data !== expected_data) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - wrong received data", label_text);
                end

            end

            else if (expect_header_ok && !expect_payload_ok) begin

                checks = checks + 3;

                if (Rx_valid !== 1'b0) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - bad payload accepted", label_text);
                end

                if (RX_error !== 1'b1) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - payload error not detected", label_text);
                end

                if (rx_data !== 11'h000) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - invalid payload data", label_text);
                end

            end

            else begin

                checks = checks + 2;

                if (Rx_valid !== 1'b0) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - invalid packet accepted", label_text);
                end

                if (rx_data !== 11'h000) begin
                    errors = errors + 1;
                    $display("ERROR: %0s - data received after bad header", label_text);
                end

            end

            // Return to idle
            @(negedge clk);
            rx_link_in = 15'h0000;

            @(posedge clk);
            #1;

        end
    endtask


    // Main test sequence

    initial begin

        clk = 1'b0;
        rst_n = 1'b1;

        tx_start = 1'b0;
        tx_data = 11'h000;

        rx_link_in = 15'h0000;

        top_tx_start = 1'b0;
        top_tx_data = 11'h000;

        errors = 0;
        checks = 0;



        // 1. TX exhaustive test

        reset_dut;

        $display("\n 1 TX test - all 2048 data values");

        for (i = 0; i < 2048; i = i + 1) begin
            tx_packet_test(i[10:0]);
        end


        // 2. RX clean packets

        $display("\n 2 RX clean packets");

        rx_packet_test(
            encode_word(11'h7EB),
            encode_word(11'h000),
            11'h000, 1, 1, "zero payload"
        );

        rx_packet_test(
            encode_word(11'h7EB),
            encode_word(11'h7FF),
            11'h7FF, 1, 1, "all ones"
        );

        rx_packet_test(
            encode_word(11'h7EB),
            encode_word(11'h555),
            11'h555, 1, 1, "alternating 5"
        );

        rx_packet_test(
            encode_word(11'h7EB),
            encode_word(11'h2AA),
            11'h2AA, 1, 1, "alternating A"
        );

        rx_packet_test(
            encode_word(11'h7EB),
            encode_word(11'h7EB),
            11'h7EB, 1, 1, "payload equals header"
        );


        // 3. RX exhaustive clean payload test

        $display("\n 3 RX test - all 2048 data values");

        for (i = 0; i < 2048; i = i + 1) begin

            rx_packet_test(
                encode_word(11'h7EB),
                encode_word(i[10:0]),
                i[10:0],
                1, 1,
                "clean payload"
            );

        end


        // 4. Header single-bit errors

        $display("\n 4 Header single-bit errors");

        for (i = 0; i < 15; i = i + 1) begin

            mask1 = (15'h0001 << i);

            test_word = encode_word(11'h7EB) ^ mask1;

            rx_packet_test(
                test_word,
                encode_word(11'h123),
                11'h123,
                0, 1,
                "header single-bit error"
            );

        end


        // 5. Header double-bit errors

        $display("\n 5 Header double-bit errors");

        for (i = 0; i < 15; i = i + 1) begin

            for (j = i + 1; j < 15; j = j + 1) begin

                mask1 = (15'h0001 << i);
                mask2 = (15'h0001 << j);

                test_word = encode_word(11'h7EB) ^ mask1 ^ mask2;

                rx_packet_test(
                    test_word,
                    encode_word(11'h123),
                    11'h123,
                    0, 1,
                    "header double-bit error"
                );

            end
        end


        // 6. Payload single-bit errors

        $display("\n 6 Payload single-bit errors");

        for (k = 0; k < 5; k = k + 1) begin

            case (k)
                0: test_data = 11'h000;
                1: test_data = 11'h7FF;
                2: test_data = 11'h555;
                3: test_data = 11'h2AA;
                default: test_data = 11'h7EB;
            endcase

            for (i = 0; i < 15; i = i + 1) begin

                mask1 = (15'h0001 << i);

                test_word = encode_word(test_data) ^ mask1;

                rx_packet_test(
                    encode_word(11'h7EB),
                    test_word,
                    test_data,
                    1, 0,
                    "payload single-bit error"
                );

            end
        end


        // 7. Payload double-bit errors

        $display("\n 7 Payload double-bit errors");

        for (k = 0; k < 5; k = k + 1) begin

            case (k)
                0: test_data = 11'h000;
                1: test_data = 11'h7FF;
                2: test_data = 11'h555;
                3: test_data = 11'h2AA;
                default: test_data = 11'h7EB;
            endcase

            for (i = 0; i < 15; i = i + 1) begin

                for (j = i + 1; j < 15; j = j + 1) begin

                    mask1 = (15'h0001 << i);
                    mask2 = (15'h0001 << j);

                    test_word = encode_word(test_data) ^ mask1 ^ mask2;

                    rx_packet_test(
                        encode_word(11'h7EB),
                        test_word,
                        test_data,
                        1, 0,
                        "payload double-bit error"
                    );

                end
            end
        end


        // 8. RX idle and noise test

        $display("\n 8 RX idle and noise test");

        reset_dut;

        rx_link_in = 15'h0000;

        repeat (4) begin

            @(posedge clk);
            #1;

            checks = checks + 2;

            if (Rx_valid !== 1'b0) begin
                errors = errors + 1;
                $display("ERROR: RX valid during idle");
            end

            if (rx_data !== 11'h000) begin
                errors = errors + 1;
                $display("ERROR: RX data is not zero during idle");
            end

        end


        rx_link_in = 15'h1234;

        repeat (2) begin

            @(posedge clk);
            #1;

            checks = checks + 2;

            if (Rx_valid !== 1'b0) begin
                errors = errors + 1;
                $display("ERROR: RX accepted an invalid header");
            end

            if (rx_data !== 11'h000) begin
                errors = errors + 1;
                $display("ERROR: RX produced data for invalid header");
            end

        end


        // 9. Reset during TX

      // 9. Reset during transmission

$display("\n 9 Reset during transmission - GLS DEBUG");

reset_dut;

@(negedge clk);

tx_data  = 11'h456;
tx_start = 1'b1;

@(posedge clk);
#1;

$display("Before reset: busy=%b output=%h",
         tx_busy, tx_link_out);

@(negedge clk);

tx_start = 1'b0;
rst_n = 1'b0;

// Check asynchronous reset while clock is LOW
#2;

$display("After reset:");
$display("rst_n = %b", rst_n);
$display("clk = %b", clk);
$display("cs_1_ = %b", tx_dut.cs_1_);
$display("n2 = %b", tx_dut.n2);
$display("n34 = %b", tx_dut.n34);
$display("TX busy = %b", tx_busy);
$display("TX output = %h", tx_link_out);

checks = checks + 2;

if (tx_busy !== 1'b0) begin
    errors = errors + 1;
    $display("ERROR: TX busy not cleared by asynchronous reset");
end

if (tx_link_out !== 15'h0000) begin
    errors = errors + 1;
    $display("ERROR: TX output not cleared by asynchronous reset");
end

repeat (2) @(posedge clk);

@(negedge clk);
rst_n = 1'b1;


        // 10. Top-level test

        $display("\n 10 Top-level test");

        reset_dut;

        @(negedge clk);

        top_tx_data = 11'h246;
        top_tx_start = 1'b1;

        repeat (3) @(posedge clk);

        #1;

        checks = checks + 1;

        if ((top_tx_busy !== 1'b1) && (top_tx_busy !== 1'b0)) begin
            errors = errors + 1;
            $display("ERROR: Top TX busy has unknown value");
        end

        @(negedge clk);

        top_tx_start = 1'b0;

        repeat (3) @(posedge clk);

        #1;

        checks = checks + 1;

        if (^top_Rx_data === 1'bx) begin
            errors = errors + 1;
            $display("ERROR: Top RX data contains unknown values");
        end


        // Final result

        $display("Checks performed: %0d", checks);
        $display("Errors found: %0d", errors);


        $stop;

    end

endmodule