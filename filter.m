f0 = 0.05;        % sinusoid frequency (normalized)
bw = 0.02;        % bandwidth
N  = 100;         % filter order

b = fir1(N, [f0-bw/2, f0+bw/2], 'bandpass', hamming(N+1));

[H, w] = freqz(b, 1, 1024);
plot(w/pi, 20*log10(abs(H)), 'LineWidth', 1.5);
grid on;
xlabel('Normalized Frequency (\times \pi rad/sample)');
ylabel('Magnitude (dB)');
title('FIR Band-Pass Filter Magnitude Response');
