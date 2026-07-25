clc;
clear;
close all;

%% Spectrum Analysis of Sub-1 GHz, Mid-band & mmWave
% Frequency Bands (MHz)
f = [900 3500 28000];

% Distance Range (km)
d = 0.1:0.1:5;

%% ---------------- Objective 1 ----------------
% Propagation Loss vs Distance

PL1 = 32.44 + 20*log10(f(1)) + 20*log10(d);
PL2 = 32.44 + 20*log10(f(2)) + 20*log10(d);
PL3 = 32.44 + 20*log10(f(3)) + 20*log10(d);

figure;

subplot(2,2,1)
plot(d,PL1,'b','LineWidth',2); hold on;
plot(d,PL2,'r','LineWidth',2);
plot(d,PL3,'k','LineWidth',2);
grid on;
xlabel('Distance (km)');
ylabel('Propagation Loss (dB)');
title('Objective 1: Propagation Loss vs Distance');
legend('Sub-1 GHz','Mid-band','mmWave','Location','northwest');

%% ---------------- Objective 2 ----------------
% Propagation Loss vs Frequency (Fixed Distance)

d_fixed = 2; % km

PL_fixed = 32.44 + 20*log10(f) + 20*log10(d_fixed);

subplot(2,2,2)
plot(f,PL_fixed,'-o','LineWidth',2);
grid on;
xlabel('Frequency (MHz)');
ylabel('Propagation Loss (dB)');
title('Objective 2: Propagation Loss vs Frequency');

%% ---------------- Objective 3 ----------------
% Band Comparison

subplot(2,2,3)
bar(PL_fixed);
grid on;
xlabel('Frequency Bands');
ylabel('Propagation Loss (dB)');
title('Objective 3: Band-wise Comparison');
xticklabels({'Sub-1 GHz','Mid-band','mmWave'});

%% Additional Comparison
% Propagation Loss at 1 km

d_compare = 1;

PL_compare = 32.44 + 20*log10(f) + 20*log10(d_compare);

subplot(2,2,4)
plot(1:3,PL_compare,'-s','LineWidth',2,'MarkerSize',8);
grid on;
xlabel('Band Index');
ylabel('Propagation Loss (dB)');
title('Comparison at 1 km');
xticks([1 2 3]);
xticklabels({'Sub-1 GHz','Mid-band','mmWave'});

%% Display Numerical Results

disp('------------------------------------------');
disp('Propagation Loss at 2 km');
disp('------------------------------------------');

fprintf('Sub-1 GHz (900 MHz) : %.2f dB\n',PL_fixed(1));
fprintf('Mid-band (3500 MHz) : %.2f dB\n',PL_fixed(2));
fprintf('mmWave (28000 MHz)  : %.2f dB\n',PL_fixed(3));

disp('------------------------------------------');