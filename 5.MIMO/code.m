clc;
clear;
close all;

%% ===========================
% MIMO BER, Reliability and Noise Analysis
%% ===========================

% SNR range
SNR_dB = 0:2:20;
SNR = 10.^(SNR_dB/10);

% MIMO parameters
Nt = 2;
Nr = 2;

BER = zeros(1,length(SNR));
Reliability = zeros(1,length(SNR));
NoisePower = zeros(1,length(SNR));

for i = 1:length(SNR)

    % Generate random bits
    bits = randi([0 1],10000,1);

    % BPSK Modulation
    symbols = 2*bits - 1;

    % MIMO Channel
    H = (randn(Nr,Nt) + 1j*randn(Nr,Nt))/sqrt(2);

    % AWGN Noise
    noise = (randn(Nr,10000) + 1j*randn(Nr,10000))/sqrt(2*SNR(i));

    % Transmission
    tx = H(1,1)*symbols' + noise(1,:);

    % Receiver
    rx = real(tx)>0;

    % BER
    BER(i)=sum(rx'~=bits)/length(bits);

    % Reliability
    Reliability(i)=1-exp(-SNR(i)/10);

    % Noise Power
    NoisePower(i)=1/SNR(i);

end

%% ===========================
% Throughput Analysis
%% ===========================

% Resource Block parameters
rb_bw = 180e3;          % 180 kHz per RB

% Users
users = 1:5;

% Allocated Resource Blocks
alloc_RB = [10 12 8 15 5];

% Modulation efficiency
mod_eff = [2 4 6 4 2];

% Throughput calculation (Mbps)
throughput = (alloc_RB .* rb_bw .* mod_eff)/1e6;

%% ===========================
% Display Results
%% ===========================

disp('BER Values')
disp(BER')

disp('Reliability')
disp(Reliability')

disp('Noise Power')
disp(NoisePower')

disp('User Throughput (Mbps)')
disp(throughput')

%% ===========================
% Graphs
%% ===========================

figure

%---------------- Graph 1 ----------------
subplot(3,2,1)
semilogy(SNR_dB,BER,'-o','LineWidth',2)
title('MIMO BER Performance vs SNR')
xlabel('SNR (dB)')
ylabel('Bit Error Rate (BER)')
grid on

%---------------- Graph 2 ----------------
subplot(3,2,2)
plot(SNR_dB,1-BER,'-s','LineWidth',2)
title('MIMO System Reliability vs SNR')
xlabel('SNR (dB)')
ylabel('Reliability (1-BER)')
grid on

%---------------- Graph 3 ----------------
subplot(3,2,3)
plot(SNR_dB,Reliability,'-o','LineWidth',2)
title('MIMO Reliability vs SNR')
xlabel('SNR (dB)')
ylabel('Reliability (0 to 1)')
grid on

%---------------- Graph 4 ----------------
subplot(3,2,4)
plot(SNR_dB,NoisePower,'-s','LineWidth',2)
title('Noise Power Variation with SNR')
xlabel('SNR (dB)')
ylabel('Noise Power')
grid on

%---------------- Graph 5 ----------------
subplot(3,2,5)
plot(users,throughput,'-o','LineWidth',2)
title('OFDMA User Throughput')
xlabel('User Index')
ylabel('Throughput (Mbps)')
grid on

%---------------- Graph 6 ----------------
subplot(3,2,6)
plot(alloc_RB,throughput,'-s','LineWidth',2)
title('Resource Blocks vs Throughput')
xlabel('Allocated Resource Blocks')
ylabel('Throughput (Mbps)')
grid on