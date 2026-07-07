%Author: Stefanos Manos 03869

clear; close all; clc;

L_list = [16, 32, 64, 128, 256];

for k = 1:length(L_list)
    figure(1);
    sgtitle('Windowed x[n] for Rectangular Windows of different sizes');

    L = L_list(k);
    
    %B1
    n = (-L/2) : (L/2 - 1);
    
    % Model dirac signal
    delta = zeros(size(n));
    delta(n == 0) = 1;
    
    % Model sinc signals
    term1 = sin(3*pi*n/4) ./ (pi*n);
    term1(n == 0) = 3/4;
    term2 = sin(pi*n/2) ./ (pi*n);
    term2(n == 0) = 1/2;
    term3 = sin(7*pi*n/16) ./ (pi*n);
    term3(n == 0) = 7/16;
    term4 = sin(5*pi*n/16) ./ (pi*n);
    term4(n == 0) = 5/16;
    term5 = sin(pi*n/4) ./ (pi*n);
    term5(n == 0) = 1/4;
    term6 = sin(3*pi*n/16) ./ (pi*n);
    term6(n == 0) = 3/16;
    term7 = sin(pi*n/8) ./ (pi*n);
    term7(n == 0) = 1/8;

    % Sum up all terms
    x = delta - term1 + term2 - term3 + term4 - term5 + term6 - term7;

    % Calculate window
    w = rectwin(L)';

    % Apply windowing
    x_windowed = x .* w;

    % Plot windowed signal
    subplot(3, 2, k);
    stem(n, x_windowed);
    xlabel('n');
    ylabel('x[n] * w[n]');
    title(['Windowed Signal (L = ' num2str(L) ')']);

    %B2
    % Calculate FFT of windowed signal, with DFT size N = L(window size)
    Hx_n = fft(x_windowed, L);
    
    % Keep half of the (theoretically) periodic signal
    Hx_n = Hx_n(1 : L/2 + 1);

    % Normalise frequency axis
    w_axis = (0 : L/2) * (2/L); 

    figure(2);
    sgtitle('Windowed Signal FFT Magnitudes');
   
    subplot(3, 2, k);
    stem(w_axis, abs(Hx_n), 'DisplayName', 'N = L');
    title(['FFT of Windowed Signal with L = ' num2str(L)]);
    ylabel('H[k]');
    xlabel('k');
    hold on;

    %Calculate FFT of windowed signal, with DFT size N = 8192(simulate DTFT)
    N = 8192;

    Hx_w = fft(x_windowed, N);

    % Keep half of the (theoretically) periodic signal
    Hx_w = Hx_w(1 : N/2 + 1);

    % Normalise frequency axis
    w_continuous = (0 : N/2) * (2/N);

    plot(w_continuous, abs(Hx_w), 'DisplayName', 'N = 8192');

    legend;
    
    hold off;
end

%B4
%Re-calculate FFTs, using Hamming windows
L_list = [128, 256];

for k = 1:length(L_list)
    figure(3);
    sgtitle('Windowed x[n] for Hamming Windows of different sizes');

    L = L_list(k);
    
    n = (-L/2) : (L/2 - 1);
    
    % Model dirac signal
    delta = zeros(size(n));
    delta(n == 0) = 1;
    
    % Model sinc signals
    term1 = sin(3*pi*n/4) ./ (pi*n);
    term1(n == 0) = 3/4;
    term2 = sin(pi*n/2) ./ (pi*n);
    term2(n == 0) = 1/2;
    term3 = sin(7*pi*n/16) ./ (pi*n);
    term3(n == 0) = 7/16;
    term4 = sin(5*pi*n/16) ./ (pi*n);
    term4(n == 0) = 5/16;
    term5 = sin(pi*n/4) ./ (pi*n);
    term5(n == 0) = 1/4;
    term6 = sin(3*pi*n/16) ./ (pi*n);
    term6(n == 0) = 3/16;
    term7 = sin(pi*n/8) ./ (pi*n);
    term7(n == 0) = 1/8;

    % Sum up all terms
    x = delta - term1 + term2 - term3 + term4 - term5 + term6 - term7;

    % Calculate window, which is already centered
    w = hamming(L)';

    % Apply windowing
    x_windowed = x .* w;

    % N = L
    Hx_n = fft(x_windowed, L);
    
    % Keep half of the (theoretically) periodic signal
    Hx_n = Hx_n(1 : L/2 + 1);

    % Normalise frequency axis
    w_axis = (0 : L/2) * (2/L); 

    subplot(2, 1, k);
    stem(w_axis, abs(Hx_n), 'DisplayName', 'N = L');
    title(['FFT of Windowed Signal with L = ' num2str(L)]);
    ylabel('H[k]');
    xlabel('k');
    hold on;
    
    %Calculate FFT of windowed signal, with DFT size N = 8192(simulate DTFT)
    N = 8192;

    Hx_w = fft(x_windowed, N);

    % Keep half of the (theoretically) periodic signal
    Hx_w = Hx_w(1 : N/2 + 1);

    % Normalise frequency axis
    w_continuous = (0 : N/2) * (2/N);


    plot(w_continuous, abs(Hx_w), 'DisplayName', 'N = 8192');

    legend;
    
    hold off;
end