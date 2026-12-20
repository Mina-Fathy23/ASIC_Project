# MATLAB model and automatic RTL check

This folder has two things:

1. A model of our Hamming (15,11) code, used as the correct reference (Part I).
2. A script that checks our RTL against that model automatically (bonus, and the "verify RTL against Matlab" point in Part II).

> **Note:** the saved results and screenshots come from **GNU Octave 11.3.0**, not MATLAB. Octave has the same `encode` and `hammgen` functions. The project PDF asks for MATLAB, so if someone has it, please run both scripts again and replace the screenshots. The code was written to work in both, but it has not been tried in MATLAB yet.

## Files

| File | What it is |
|---|---|
| `matlab/part1.m` | The model, with 8 example words (clean and with errors) |
| `matlab/verify_rtl.m` | Checks the RTL against the model |
| `tb/TB_matlab.v` | Small testbench used by `verify_rtl.m` |
| `matlab/results/` | Saved output of both scripts |
| `matlab/*.png` | Screenshots of the code and the results |
| `vectors/` | Text files shared between the script and the testbench |

## How to run

You need:

- Octave (the normal Windows installer already includes the `communications` package), or MATLAB with the Communications Toolbox.
- Questasim or Icarus Verilog, only for `verify_rtl.m`.

Open Octave or MATLAB in the main `ASIC_Project` folder and type:

```matlab
run('matlab/part1.m')
run('matlab/verify_rtl.m')
```

If it says `No simulator found`, add your simulator folder first, then run again. For example:

```matlab
setenv('PATH', [getenv('PATH') ';C:\iverilog\bin'])
```

`verify_rtl.m` uses Questasim if it finds it, otherwise Icarus Verilog. So far it has only been run with Icarus Verilog.

## How `part1.m` works

1. **Encode.** `encode(msg, 15, 11, 'hamming')` adds 4 parity bits to the 11 data bits.
2. **Reorder.** `encode` puts the parity first, but our link uses `{data, parity}`, so we move the parity to the end.
3. **Check the order.** For all 2048 data values, the parity must match the 4 equations in the project PDF.
4. **Add errors.** We flip 1 or 2 bits in some words.
5. **Detect errors.** We calculate the syndrome `S` using the matrix from `hammgen(4)`. If `S = 0000` the word is fine, otherwise `word_err = 1`.

Example with the header `7EB`:

```
data              = 11111101011
encode() gives      1110 11111101011     (parity first)
we use              11111101011 1110     (data first)  = 15'h7EBE
```

## How the RTL check works

```
verify_rtl.m writes the packets and the expected outputs
        |
TB_matlab.v sends the packets through our TX and RX, and logs the outputs
        |
verify_rtl.m compares the log with the expected outputs -> PASS or FAIL
```

The testbench connects the TX to the RX and flips bits between them to create the errors.

**`vectors/stimulus/packets.txt`**: one packet per line. A `1` in an error column flips that bit.

```
data        header error    payload error
01010100101 000000000000001 000000000000000
```

**`vectors/expected/expected.txt`** and **`vectors/rtl_output/rtl_output.txt`**: same format, so they can be compared line by line. This is the expected line for the packet above:

```
TX header       TX payload      header  header  payload payload RX data
                                valid   error   valid   error
111111010111110 010101001011000 0       1       0       -       00000000000
```

(The real files have one space between columns.) The header was wrong, so the RX must raise the error and must not output the data. The `-` means "not compared", because the PDF does not say what `RX_error` should be for the word after a bad header.

## Results

| Test | Packets | Passed |
|---|---|---|
| Clean packets, all 2048 payloads (including payload = header) | 2048 | 2048 |
| 1-bit error in the header, every position | 15 | 15 |
| 2-bit errors in the header, every pair | 105 | 105 |
| 1-bit error in the payload, every position, for `2A5` and `7EB` | 30 | 30 |
| 2-bit errors in the payload, every pair, for `2A5` and `7EB` | 210 | 210 |
| **Total** | **2408** | **2408** |

We also broke copies of the RTL on purpose (wrong parity bit in the TX, RX ignoring the parity, RX accepting any header), and the script reported FAIL each time.

## Good to know

- **If you change the TX or RX, run `verify_rtl.m` again.**
- Keep the module names `hamming_transmitter` and `hamming_receiver` and their port names. If you change them, update `tb/TB_matlab.v` too.
- The testbench expects the RX outputs one clock after each word, like the current RTL.
- It tests the TX and RX directly, so changing the top-level ports does not affect it.
- If it fails, the script prints the first 5 wrong packets with the expected and actual lines. Compare them column by column to see which output is wrong.
