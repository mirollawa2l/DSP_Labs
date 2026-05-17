function Q1
    % Sample signals
    x1 = [1 2 3 4];
    x2 = sin(2*pi*(0:7)/8);
    x3 = [1 0 1 0 1 0 1 0];

    % Manual DFTs
    X1_manual = manual_dft(x1);
    X2_manual = manual_dft(x2);
    X3_manual = manual_dft(x3);

    % MATLAB FFTs
    X1_fft = fft(x1);
    X2_fft = fft(x2);
    X3_fft = fft(x3);

    % Display comparison
    disp('--- DFT vs FFT error comparison ---');
    disp(['x1 error: ', num2str(norm(X1_manual - X1_fft))]);
    disp(['x2 error: ', num2str(norm(X2_manual - X2_fft))]);
    disp(['x3 error: ', num2str(norm(X3_manual - X3_fft))]);
    
    subplot(3,2,1);
    stem(abs(X1_manual));
     subplot(3,2,3);
    stem(abs(X2_manual));
     subplot(3,2,5);
    stem(abs(X3_manual));
    
     subplot(3,2,2);
    stem(abs(X1_fft));
         subplot(3,2,4);
    stem(abs(X2_fft));
         subplot(3,2,6);
    stem(abs(X3_fft));
end

function X = manual_dft(x)
    N = length(x);
    X = zeros(1, N);
    for k = 0:N-1
        for n = 0:N-1
            X(k+1) = X(k+1) + x(n+1) * exp(-1i * 2 * pi * k * n / N);
        end
    end
end



