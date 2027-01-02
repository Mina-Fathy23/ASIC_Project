% Automated check of the RTL against the MATLAB/Octave golden model (bonus)
%   1. Write the test packets and the expected outputs
%   2. Run the RTL simulation (tb/TB_matlab.v)
%   3. Compare the RTL outputs with the expected outputs
clear;

if exist('OCTAVE_VERSION', 'builtin')
    pkg load communications
end

% All paths below start from the project root folder
cd(fileparts(fileparts(mfilename('fullpath'))));
stim_file   = 'vectors/stimulus/packets.txt';
exp_file    = 'vectors/expected/expected.txt';
rtl_file    = 'vectors/rtl_output/rtl_output.txt';
report_file = 'matlab/results/verification_report.txt';
if exist(report_file, 'file'), delete(report_file); end   % never keep an old result

%% 1. Build the test packets: data, header error, payload error
% Each row of err1 flips 1 bit, each row of err2 flips 2 bits
err1  = eye(15);
pairs = nchoosek(1:15, 2);
err2  = err1(pairs(:,1), :) + err1(pairs(:,2), :);

HEADER  = dec2bin(hex2dec('7EB'), 11) - '0';
PAYLOAD = dec2bin(hex2dec('2A5'), 11) - '0';

all_data = dec2bin(0:2047, 11) - '0';
pay_data = [repmat(PAYLOAD, 15, 1);  repmat(HEADER, 15, 1)];
pay_dat2 = [repmat(PAYLOAD, 105, 1); repmat(HEADER, 105, 1)];

data    = [all_data; repmat(PAYLOAD, 120, 1); pay_data; pay_dat2];
hdr_err = [zeros(2048, 15); err1; err2; zeros(240, 15)];
pay_err = [zeros(2168, 15); err1; err1; err2; err2];

names = {'Clean packets (all payloads)', 'Header 1-bit errors', 'Header 2-bit errors', ...
         'Payload 1-bit errors', 'Payload 2-bit errors'};
group = [ones(2048,1); 2*ones(15,1); 3*ones(105,1); 4*ones(30,1); 5*ones(210,1)];
N = size(data, 1);

% TX golden output: encode, then reorder to {data, parity}
tx_hdr = encode(repmat(HEADER, N, 1), 15, 11, 'hamming');
tx_hdr = tx_hdr(:, [5:15 1:4]);
tx_pay = encode(data, 15, 11, 'hamming');
tx_pay = tx_pay(:, [5:15 1:4]);

% RX golden output: add the errors, then compute the syndromes
H = hammgen(4);
H = H(:, [5:15 1:4]);
rx_hdr = mod(tx_hdr + hdr_err, 2);
rx_pay = mod(tx_pay + pay_err, 2);
hdr_ok = ~any(mod(rx_hdr * H', 2), 2) & all(rx_hdr(:, 1:11) == repmat(HEADER, N, 1), 2);
pay_ok = ~any(mod(rx_pay * H', 2), 2) & hdr_ok;
rx_data = rx_pay(:, 1:11) .* repmat(pay_ok, 1, 11);

% '-' means "not compared": the PDF does not define RX_error for the word
% that follows a rejected header
pay_error = repmat('0', N, 1);
pay_error(hdr_ok & ~pay_ok) = '1';
pay_error(~hdr_ok) = '-';

% Write both text files, one packet per line
sp = repmat(' ', N, 1);
stimulus = [char(data + '0') sp char(hdr_err + '0') sp char(pay_err + '0')];
expected = [char(tx_hdr + '0') sp char(tx_pay + '0') sp ...
            char(hdr_ok + '0') sp char(~hdr_ok + '0') sp ...
            char(pay_ok + '0') sp pay_error sp char(rx_data + '0')];

stim_lines = cellstr(stimulus);
exp_lines  = cellstr(expected);
fid = fopen(stim_file, 'w');  fprintf(fid, '%s\n', stim_lines{:});  fclose(fid);
fid = fopen(exp_file, 'w');   fprintf(fid, '%s\n', exp_lines{:});   fclose(fid);

%% 2. Run the RTL simulation (Questasim if installed, otherwise Icarus Verilog)
if exist(rtl_file, 'file'), delete(rtl_file); end     % never reuse an old log

src = 'rtl/transmitter.v rtl/receiver.v tb/TB_matlab.v';
[no_vsim, msg] = system('vsim -version 2>&1');
[no_iverilog, msg] = system('iverilog -V 2>&1');
if no_vsim == 0
    simulator = 'Questasim';
    if ~exist('sim/work', 'dir'), system('vlib sim/work'); end
    cmd = ['vlog -work sim/work ' src ' && vsim -c -lib sim/work TB_matlab -do "run -all; quit -f"'];
elseif no_iverilog == 0
    simulator = 'Icarus Verilog';
    cmd = ['iverilog -o sim/tb_matlab.vvp ' src ' && vvp sim/tb_matlab.vvp'];
else
    error('No simulator found. Add vsim or iverilog to the PATH.');
end
[status, log] = system([cmd ' 2>&1']);
if exist('sim/tb_matlab.vvp', 'file'), delete('sim/tb_matlab.vvp'); end
if status ~= 0 || ~exist(rtl_file, 'file')
    disp(log);
    error('The RTL simulation failed.');
end

%% 3. Compare line by line
rtl = strsplit(strtrim(strrep(fileread(rtl_file), char(13), '')), char(10));
if numel(rtl) ~= N
    error('Expected %d packets but the RTL log has %d.', N, numel(rtl));
end

pass = false(N, 1);
for i = 1:N
    care = expected(i, :) ~= '-';
    pass(i) = numel(rtl{i}) == numel(care) && all(rtl{i}(care) == expected(i, care));
end

% Print the results on the screen and save them in the report
if exist('OCTAVE_VERSION', 'builtin'), tool = 'Octave'; else, tool = 'MATLAB'; end
fid = fopen(report_file, 'w');
for f = [1 fid]
    fprintf(f, 'RTL check against the golden model (%s %s, %s)\n\n', tool, version, simulator);
    for g = 1:5
        fprintf(f, '%-30s %4d / %4d passed\n', names{g}, sum(pass(group == g)), sum(group == g));
    end
    fprintf(f, '%-30s %4d / %4d passed\n', 'TOTAL', sum(pass), N);
    for i = find(~pass, 5)'          % show the first few failures, if any
        fprintf(f, '\nPacket %d: %s\n  expected %s\n  RTL      %s\n', ...
                i, names{group(i)}, expected(i, :), rtl{i});
    end
    if all(pass), fprintf(f, '\nRESULT: PASS\n'); else, fprintf(f, '\nRESULT: FAIL\n'); end
end
fclose(fid);
if ~all(pass), error('%d packets do not match the golden model.', sum(~pass)); end
