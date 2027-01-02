% Part I: golden model of the Hamming (15,11) TX parity and RX error detection
% Runs in MATLAB (Communications Toolbox) or Octave (communications package)
clc; clear;

if exist('OCTAVE_VERSION', 'builtin')
    pkg load communications
end

% Save everything printed below to results/part1_output.txt
out_file = fullfile(fileparts(mfilename('fullpath')), 'results', 'part1_output.txt');
if exist(out_file, 'file'), delete(out_file); end
diary(out_file);

% Two known words: the header (7EB) and a sample payload (2A5), D10 first
m_hdr = [1 1 1 1 1 1 0 1 0 1 1];
m_pay = [0 1 0 1 0 1 0 0 1 0 1];

% TX: encode with the built-in function
M = [m_hdr; m_pay];
c_mat = encode(M, 15, 11, 'hamming');

disp('encode() codewords [parity data]:');
disp(c_mat);

% encode() puts the parity first, but our link uses {data, parity}
c = [c_mat(:, 5:15) c_mat(:, 1:4)];

disp('Our codewords [data parity]:');
disp(c);

c_hdr = c(1, :);
c_pay = c(2, :);

% Check the bit order: for all 2048 data values, encode() must give the same
% parity bits as the equations in the project PDF
D = dec2bin(0:2047, 11) - '0';
d = fliplr(D);                      % d(:, i+1) is data bit D(i)
P = [d(:,1)+d(:,2)+d(:,3)+d(:,5)+d(:,7)+d(:,8)+d(:,11), ...   % P(3)
     d(:,3)+d(:,4)+d(:,5)+d(:,6)+d(:,8)+d(:,10)+d(:,11), ...  % P(2)
     d(:,2)+d(:,3)+d(:,4)+d(:,5)+d(:,7)+d(:,9)+d(:,10), ...   % P(1)
     d(:,1)+d(:,2)+d(:,3)+d(:,4)+d(:,6)+d(:,8)+d(:,9)];       % P(0)
all_codes = encode(D, 15, 11, 'hamming');
if isequal(all_codes(:, 1:4), mod(P, 2)) && isequal(all_codes(:, 5:15), D)
    disp('Parity check: encode() matches the PDF equations for all 2048 values');
else
    diary off
    error('encode() does not match the parity equations in the PDF');
end

% RX: parity-check matrix, reordered the same way
H_mat = hammgen(4);
H = [H_mat(:, 5:15) H_mat(:, 1:4)];

% 8 received words. Each 1 in E flips one bit
C = [c_hdr; c_pay; c_hdr; c_pay; c_hdr; c_pay; c_hdr; c_pay];

E = zeros(8, 15);
E(3, 5) = 1;
E(4, 10) = 1;
E(5, [2 9]) = 1;
E(6, [6 13]) = 1;
E(8, 13) = 1;

% Syndrome S = 0000 means no error was detected
R = mod(C + E, 2);
S = mod(R * H', 2);
err = any(S, 2);

names = {'Clean header', 'Clean payload', 'Header 1-bit error', 'Payload 1-bit error', ...
         'Header 2-bit error', 'Payload 2-bit error', 'Payload = header', 'Payload parity error'};

for i = 1:8
    fprintf('%-22s  S = %d%d%d%d  word_err = %d\n', names{i}, S(i,:), err(i));
end

diary off
