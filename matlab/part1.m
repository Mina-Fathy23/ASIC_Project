clc; clear;

m_hdr = [1 1 1 1 1 1 0 1 0 1 1];
m_pay = [0 1 0 1 0 1 0 0 1 0 1];

M = [m_hdr; m_pay];
c_mat = encode(M, 15, 11, 'hamming');

disp('MATLAB codewords [parity data]:');
disp(c_mat);

c = [c_mat(:, 5:15) c_mat(:, 1:4)];

disp('Our codewords [data parity]:');
disp(c);

c_hdr = c(1, :);
c_pay = c(2, :);

H_mat = hammgen(4);
H = [H_mat(:, 5:15) H_mat(:, 1:4)];

C = [c_hdr; c_pay; c_hdr; c_pay; c_hdr; c_pay; c_hdr; c_pay];

E = zeros(8, 15);
E(3, 5) = 1;
E(4, 10) = 1;
E(5, [2 9]) = 1;
E(6, [6 13]) = 1;
E(8, 13) = 1;

R = mod(C + E, 2);
S = mod(R * H', 2);
err = any(S, 2);

names = {'Clean header', 'Clean payload', 'Header 1-bit error', 'Payload 1-bit error', ...
         'Header 2-bit error', 'Payload 2-bit error', 'Payload = header', 'Payload parity error'};

for i = 1:8
    fprintf('%-22s  S = %d%d%d%d  word_err = %d\n', names{i}, S(i,:), err(i));
end
