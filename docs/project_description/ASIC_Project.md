## RTL-to-GDSII Implementation of an Error- Detecting Packet Transceiver

## 1. Project Objective:

It is required to design, verify, and implement a complete physical-layer 15-Bit Fixed-Frame Hamming (15,11) Transceiver from RTL to GDSII using the Synopsys ASIC design flow using the 45nm PDK.

The system encapsulates an 11-bit data into a framed packet, appends systematic Hamming (15,11) parity bits for single and double-bit error detection (no error correction is required), and decodes incoming frames on the receiver side.

## 2. Functional and Architectural Specifications:

## a) Systematic Hamming (15,11) Codeword Format

Every active transfer on the 15-bit physical link uses Systematic Form of the Hamming code. The 11 data bits are placed as the most significant bits and the 4 parity bits are added to the least significant bits:

## TX Parity Generation Equations:

- o P(3) = D(0) ⊕ D(1) ⊕ D(2) ⊕ D(4) ⊕ D(6) ⊕ D(7) ⊕ D(10)

- o P(2) = D(2) ⊕ D(3) ⊕ D(4) ⊕ D(5) ⊕ D(7) ⊕ D(9) ⊕ D(10)

- o P(1) = D(1) ⊕ D(2) ⊕ D(3) ⊕ D(4) ⊕ D(6) ⊕ D(8) ⊕ D(9)

- o P(0) = D(0) ⊕ D(1) ⊕ D(2) ⊕ D(3) ⊕ D(5) ⊕ D(7) ⊕ D(8)

## RX Error Detection (Syndrome Check):

- o The receiver recomputes parity from DATA[10:0] and XORs it with the received PARITY[3:0] to form a 4-bit syndrome (S[3:0]).

- o If (S[3:0] = 4'b0000), the word is valid (word_err = 0).

- o If (S[3:0] ≠ 4'b0000), an error is detected (word_err = 1).

## b) Fixed 2-Word Packet Framing

The physical link (tx_link_out[14:0] / rx_link_in[14:0]) operates as a continuous synchronous stream. When idle, the transmitter drives 15'h0000. When triggered by tx_start, it transmits 2 consecutive 15-bit words:


| Cycle | Field | Codeword[14:4] (Data) | Codeword[3:0] (Parity) | Description |
| --- | --- | --- | --- | --- |
| Idle | IDLE | 11'h000 | 4'h0 | No active frame |
| Word 0 | HDR | 11'h7EB | P(11'h7EB) | Start-of-Frame synchronization header |
| Word 1 |   | PAYLOAD tx_data[10:0] | P(tx_data) | Single 11-bit user payload byte. |

## 3. System Block Diagram and Module Hierarchy:

![System Block Diagram and Module Hierarchy](../figures/System_Block_Diagram_and_Module_Hierarchy.jpg)

*Figure 1 – Transceiver Block Diagram*

## a) Transmitter + Parity Generator:

- Implements the TX FSM.

- Reads Tx_data[10:0] when Tx_start is asserted, outputs the encoded header on cycle 1, and outputs the encoded payload on cycle 2 to Tx_link_out[14:0].

- After transmission the TX returns to TX_IDLE if Tx_start is de-asserted.

- Tx_busy is asserted whenever the TX is transmitting.

![Transmitter FSM Diagram](../figures/Tx_Fsm_diagram.jpg)

*Figure 2 - Transmitter FSM Diagram*

## b) Receiver + Header Decoder + Syndrome Checker:

- Implements the RX FSM.

- Monitors Rx_link_in[14:0], If the header is detected without errors in its parity bits, the RX is ready for data reception and Rx_valid is asserted. Otherwise, Rx_error is asserted if the header parity bits are not correct.

- After header detection, the RX captures Rx_data[10:0], checks data parity bits and asserts rx_error if an error is detected or rx_valid if no errors are detected.


- After receiving the data bits, the RX returns to monitoring the next packet.

![Receiver FSM Diagram](../figures/Rx_FSM_Diagram.png)

*Figure 3 - Receiver FSM Diagram*

## Project Milestones and Deliverables:

## Part I: Introduction (4 Marks)

- Perform a brief literature review about error detection and correction techniques and their applications in wireless and high-speed serial links.

- Model the TX parity generation and RX error detection in Matlab as a golden reference for your RTL simulation. Use Matlab built-in functions and simulate cases that have errors along with error free cases.

- Deliverables: 2 page literature review, Matlab code and simulation results.

- Hint: use MATLAB's encode(msg, 15, 11, 'hamming') function and note that it places parity bits in a different bit position than our {data[10:0], parity[3:0]} RTL specification. Before running automated vector comparisons, inspect a known codeword in MATLAB to verify the bit ordering and parity equations used by the reference model.

## Part II: RTL Coding (7 Marks)

- Write RTL code for the TX, RX, and transceiver top level shown in Figure 1.

- Propose a test strategy for the TX, RX, and top level. Your test cases should include at least the following cases:

- o Normal clean packet transmission,

- o 1 bit error in header,

- o 1 bit error in payload,

- o 2 bit errors in either header or payload,

- o payload data equals header without false triggering.

- Write testbenches implementing your proposed test strategy.

- Verify your RTL results against the Matlab simulation results.

- Deliverables: RTL code, FSM diagrams (if any), testbench code, simulation output logs and waveforms, ...

## Part III: Synthesis (6 Marks)

- Run Synthesis on the RTL code. Report the maximum clock frequency the system can operate at and the minimum power you could achieve.

- Run Gate Level simulation with annotated delays using your test strategy in Part I, Formal Verification, timing analysis at different corners.


- Deliverables: TCL scripts, timing reports, area and power reports, schematics, simulation waveforms, Formal Verification results, …

## Part IV: Placement and Routing (7 Marks)

- Run physical design on the synthesized netlist while trying to minimize area 
and maximize utilization.

- Run Post layout verification on the final layout (DRC, LVS, timing analysis at 
different corners, RC extraction, …) 

- Deliverables: TCL scripts, resulting layout, verification results (DRC, LVS, …), timing analysis results, RC extraction SPEF file, area, utilization, … 

## Bonus (2 Marks)

- Automated verification against Matlab results.

- A single TCL script or makefile to make all the steps of the project (creating directories, generating reports, cleaning created files, …)

## Project Submission Instructions:

- A single zipped file containing the complete deliverables of the project:

- o A single PDF containing the deliverables of each part (documentation, FSMs, testbenches, waveforms, synthesized schematics, placement and routing results, verifications, DRC, LVS results, timing reports, area, and power consumption numbers, a concise final table summarizing pre- layout and post-layout achieved PPA (Power, Performance, Area), …)

- o A directory called ASIC_Project containing all files for the development of the project (RTL codes, TCL scripts, …).

- Submission will be through LMS and the deadline is Jan. 1st, 2027.

- The maximum number of students is 4 students per group. Please add all group members names to the documentation.

- Failure not to follow the above deliverables and submission procedures would result in marks deduction.

- The final documentation should be well written from the language and organization points of view. It must be precise and concise (1 Mark on project documentation).

- Support the final documentation with neat diagrams and tables.

- Include a list of references in the final documentation. Please cite every resource you use.

- Do not copy testbenches and reports from your colleagues. Partially or fully copied testbenches or reports get zero credit for both students.
