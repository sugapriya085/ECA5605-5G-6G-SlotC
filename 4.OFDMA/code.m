clc;
clear;
close all;

%----------------------------------------------------
% System Parameters
%----------------------------------------------------
bandwidth = 10e6;          % System Bandwidth = 10 MHz
rb_size = 180e3;           % Resource Block Size = 180 kHz
total_RB = floor(bandwidth/rb_size);

% Active Users
users = 1:5;

%----------------------------------------------------
% Objective 1: Resource Block Allocation
%----------------------------------------------------
% Example RB allocation
alloc_RB = [12 10 9 8 11];

%----------------------------------------------------
% Objective 2: Resource Block Utilization
%----------------------------------------------------
utilization = (alloc_RB/total_RB)*100;

%----------------------------------------------------
% Objective 3: User Throughput
%----------------------------------------------------
% Modulation Efficiency (bits/symbol)
% QPSK=2, 16-QAM=4, 64-QAM=6
mod_eff = [2 4 6 4 2];

% Throughput (Mbps)
throughput = (alloc_RB .* rb_size .* mod_eff)/1e6;

%----------------------------------------------------
% Display Results
%----------------------------------------------------
disp('-----------------------------------------');
disp('OFDMA Resource Block Allocation');
disp('-----------------------------------------');
fprintf('Total Resource Blocks = %d\n\n',total_RB);

disp('Allocated Resource Blocks');
disp(alloc_RB);

disp('Resource Block Utilization (%)');
disp(utilization');

disp('User Throughput (Mbps)');
disp(throughput');

%----------------------------------------------------
% Graphs
%----------------------------------------------------
figure;

% Graph 1: RB Allocation
subplot(2,2,1)
stem(users,alloc_RB,'filled','LineWidth',2)
title('RB Allocation per User')
xlabel('User Index')
ylabel('Allocated RBs')
grid on

% Graph 2: RB Utilization
subplot(2,2,2)
plot(users,utilization,'-o','LineWidth',2)
title('Resource Block Utilization')
xlabel('User Index')
ylabel('Utilization (%)')
grid on

% Graph 3: User Throughput
subplot(2,2,3)
plot(users,throughput,'-s','LineWidth',2)
title('User Throughput')
xlabel('User Index')
ylabel('Throughput (Mbps)')
grid on

% Graph 4: RB vs Throughput
subplot(2,2,4)
plot(alloc_RB,throughput,'-d','LineWidth',2)
title('RBs vs Throughput')
xlabel('Allocated Resource Blocks')
ylabel('Throughput (Mbps)')
grid on