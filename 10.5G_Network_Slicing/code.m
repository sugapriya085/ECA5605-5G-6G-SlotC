clc;
clear;
close all;

%% ==========================================
% 5G Network Slicing Analysis
%% ==========================================

% Network Slice Types
sliceNames = {'eMBB','URLLC','mMTC','Private','IoT'};

% Objective 1: Number of Network Slices
count = [1 1 1 1 1];

% Objective 2: Slice Utilization (%)
utilization = [85 70 60 75 50];

% Objective 3: End-to-End Latency (ms)
latency = [25 5 40 15 60];

%% ==========================================
% Display Results
%% ==========================================

disp('5G Network Slicing Analysis');
disp('--------------------------------');

disp('Network Slice Types:');
disp(sliceNames);

disp('Number of Network Slices:');
disp(count);

disp('Slice Utilization (%):');
disp(utilization);

disp('End-to-End Latency (ms):');
disp(latency);

%% ==========================================
% Plot Graphs
%% ==========================================

figure;

%------------------------------------------
% Graph 1 : Number of Network Slices
%------------------------------------------
subplot(3,1,1)
bar(count)
grid on
set(gca,'XTick',1:5)
set(gca,'XTickLabel',sliceNames)
xlabel('Network Slice Type')
ylabel('Number of Network Slices')
title('Number of Configured 5G Network Slices')

%------------------------------------------
% Graph 2 : Slice Utilization
%------------------------------------------
subplot(3,1,2)
bar(utilization)
grid on
set(gca,'XTick',1:5)
set(gca,'XTickLabel',sliceNames)
xlabel('Network Slice Type')
ylabel('Slice Utilization (%)')
title('Slice Utilization in 5G Network Slicing')
ylim([0 100])

%------------------------------------------
% Graph 3 : End-to-End Latency
%------------------------------------------
subplot(3,1,3)
plot(1:5,latency,'-o','LineWidth',2,'MarkerSize',8)
grid on
xticks(1:5)
xticklabels(sliceNames)
xlabel('Network Slice Type')
ylabel('End-to-End Latency (ms)')
title('5G Network Slicing: End-to-End Latency')
ylim([0 70])