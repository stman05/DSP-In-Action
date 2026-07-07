%Author: Stefanos Manos 03869

clear; close all; clc;

%A1
figure(1);
sgtitle('Window Plotting');

% Set Window Sizes(through theoretical calculations)
M_Hann = 160;
M_Hamming = 160;
M_Blackman = 240;

% Calculate the window functions
hannWindow = hann(M_Hann);
hammingWindow = hamming(M_Hamming);
blackmanWindow = blackman(M_Blackman);

% Plot Hann window
subplot(3,1,1);
plot(hannWindow);
title(['Hann Window, M = ', num2str(M_Hann)]);
xlabel('n');
ylabel('w[n]');

% Plot Hamming Window
subplot(3,1,2);
plot(hammingWindow);
title(['Hamming Window, M = ', num2str(M_Hamming)]);
xlabel('n');
ylabel('w[n]');

% Plot Blackman window
subplot(3,1,3);
plot(blackmanWindow);
title(['Blackman Window, M = ', num2str(M_Blackman)]);
xlabel('n');
ylabel('w[n]');

%A2, A3
wc = 0.025;
w_pass = [0.4 - wc, 0.6 + wc];

% Filter using Hann Window
% [0,pi] is normalized to [0,1]
figure(2);
sgtitle('Filter with Hann Window Plotting(1/2)');

% Calculate FIR Filter
hann_Filter = fir1(M_Hann-1, w_pass, 'bandpass', hannWindow);

% Plot filter charasteristics
subplot(3, 1, 1);
impz(hann_Filter);
title('Impulse Response');

subplot(3, 1, 2);
stepz(hann_Filter);
title('Step Response');

subplot(3, 1, 3);
grpdelay(hann_Filter);

figure(3);
sgtitle('Filter with Hann Window Plotting(2/2)');

freqz(hann_Filter);

% Filter using Hamming Window
figure(4);
sgtitle('Filter with Hamming Window Plotting(1/2)');

hamming_Filter = fir1(M_Hamming-1, w_pass, 'bandpass', hammingWindow);

subplot(3, 1, 1);
impz(hamming_Filter);
title('Impulse Response');

subplot(3, 1, 2);
stepz(hamming_Filter);
title('Step Response');

subplot(3, 1, 3);
grpdelay(hamming_Filter);

figure(5);
sgtitle('Filter with Hamming Window Plotting(2/2)');

freqz(hamming_Filter);

% Filter using Blackman Window
figure(6);
sgtitle('Filter with Blackman Window Plotting(1/2)');

blackman_Filter = fir1(M_Blackman-1, w_pass, 'bandpass', blackmanWindow);

subplot(3, 1, 1);
impz(blackman_Filter);
title('Impulse Response');

subplot(3, 1, 2);
stepz(blackman_Filter);
title('Step Response');

subplot(3, 1, 3);
grpdelay(blackman_Filter);

figure(7);
sgtitle('Filter with Blackman Window Plotting(2/2)');

freqz(blackman_Filter);

%A4
figure(8); 
sgtitle('Filter Error Margins');

N_fft = 8192;

% calc_error(w, H_mag)
% w: Frequency values, for [0, pi]
% H_mag: Frequency reponse magnitude
calc_error = @(w, H_mag) (w <= 0.35*pi | w >= 0.65*pi) .* abs(H_mag) + (w >= 0.40*pi & w <= 0.60*pi) .* abs(1 - H_mag);


%Calcuate Error for Hann Windowed Filter
subplot(3, 1, 1);
[H_hann, w_hann] = freqz(hann_Filter, 1, N_fft);
E_hann = calc_error(w_hann, abs(H_hann));
plot(E_hann);
title('Hann Window');
delta_hann = max(E_hann);
delta_hann_dB = 20*log10(delta_hann);

%Calcuate Error for Hamming Windowed Filter
subplot(3, 1, 2);
[H_hamming, w_hamming] = freqz(hamming_Filter, 1, N_fft);
E_hamming = calc_error(w_hann, abs(H_hamming));
plot(E_hamming);
title('Hamming Window');
delta_hamming = max(E_hamming);
delta_hamming_dB = 20*log10(delta_hamming);

%Calcuate Error for Blackman Windowed Filter
subplot(3, 1, 3);
[H_blackman, w_blackman] = freqz(blackman_Filter, 1, N_fft);
E_blackman = calc_error(w_blackman, abs(H_blackman));
plot(E_blackman);
title('Blackman Window');
delta_blackman = max(E_blackman);
delta_blackman_dB = 20*log10(delta_blackman);

% Print Calculated Error Values
fprintf('\n--- Error Calculations ---\n');
fprintf('Hann:     δ = %.5f,  20log10(δ) = %.2f dB\n', delta_hann, delta_hann_dB);
fprintf('Hamming:  δ = %.5f,  20log10(δ) = %.2f dB\n', delta_hamming, delta_hamming_dB);
fprintf('Blackman: δ = %.5f,  20log10(δ) = %.2f dB\n', delta_blackman, delta_blackman_dB);