clc;
clear;
close all;

%% ==========================================
% Analog Beamforming Analysis
%% ==========================================

% Number of Antenna Elements
antennas = [2 4 8 16 32];

% Beamforming Gain (dB)
gain = 10*log10(antennas);

% Beam Width (Degrees)
beamwidth = [90 45 22.5 11.25 5.625];

% Main Lobe Direction (Degrees)
theta = [-60 -30 0 30 60];

% Constant Normalized Gain
main_gain = [1 1 1 1 1];

%% ==========================================
% Display Results
%% ==========================================

disp('Analog Beamforming Analysis');
disp('--------------------------------');

disp('Number of Antenna Elements:');
disp(antennas);

disp('Beamforming Gain (dB):');
disp(gain);

disp('Beam Width (Degrees):');
disp(beamwidth);

disp('Main Lobe Direction (Degrees):');
disp(theta);

%% ==========================================
% Plot Graphs
%% ==========================================

figure;

%------------------------------------------
% Graph 1 : Beamforming Gain
%------------------------------------------
subplot(2,2,1)
bar(antennas,gain)
grid on
xlabel('Number of Antenna Elements')
ylabel('Beamforming Gain (dB)')
title('Beamforming Gain for Different Antenna Array Sizes')

%------------------------------------------
% Graph 2 : Beam Width
%------------------------------------------
subplot(2,2,2)
plot(antennas,beamwidth,'o-','LineWidth',2)
grid on
xlabel('Number of Antenna Elements')
ylabel('Beam Width (Degrees)')
title('Beam Width for Different Antenna Array Sizes')

%------------------------------------------
% Graph 3 : Main Lobe Direction
%------------------------------------------
subplot(2,2,[3 4])
polarplot(deg2rad(theta),main_gain,'o-','LineWidth',2)
title('Main Lobe Direction in Analog Beamforming')