clc;
clear;
close all;

%% ============================================
% 5G NR Numerology Analysis
%% ============================================

% Subcarrier Spacing (kHz)
scs = [15 30 60 120 240];

% Numerology Index
mu = 0:4;

% Slot Duration (ms)
slot = [1 0.5 0.25 0.125 0.0625];

% Number of OFDM Symbols
symbols = [14 14 14 14 14];

%% ============================================
% Display Values
%% ============================================

disp('5G NR Numerology Analysis');
disp('-------------------------------');

disp('Numerology Index (mu):');
disp(mu);

disp('Subcarrier Spacing (kHz):');
disp(scs);

disp('Slot Duration (ms):');
disp(slot);

disp('Number of OFDM Symbols:');
disp(symbols);

%% ============================================
% Plot Graphs
%% ============================================

figure;

%--------------------------------------------
% Graph 1 : Subcarrier Spacing
%--------------------------------------------
subplot(3,1,1)
bar(scs)
grid on
set(gca,'XTick',1:5)
set(gca,'XTickLabel',mu)
xlabel('Numerology Index (\mu)')
ylabel('Subcarrier Spacing (kHz)')
title('5G NR Subcarrier Spacing for Different Numerologies')

%--------------------------------------------
% Graph 2 : Slot Duration
%--------------------------------------------
subplot(3,1,2)
plot(scs,slot,'o-','LineWidth',2)
grid on
xlabel('Subcarrier Spacing (kHz)')
ylabel('Slot Duration (ms)')
title('5G NR Slot Duration for Different Subcarrier Spacing')

%--------------------------------------------
% Graph 3 : OFDM Symbols
%--------------------------------------------
subplot(3,1,3)
bar(scs,symbols)
grid on
xlabel('Subcarrier Spacing (kHz)')
ylabel('Number of OFDM Symbols')
title('OFDM Symbols per Slot for Different Subcarrier Spacing')
ylim([0 16])