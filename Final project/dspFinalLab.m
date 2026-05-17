%%====================== Part 1: Load Audio File =========================
% Open a file selection dialog to pick a .wav audio file
[filename, pathname] = uigetfile({'*.wav', 'WAV Audio Files (*.wav)'}, 'Select a WAV file');
if isequal(filename, 0)
    disp('User canceled'); % User pressed Cancel
    return;
end

% Combine path and file name to get the full file path
fullFilePath = fullfile(pathname, filename);

% Read the audio file into MATLAB
[signal, Fs] = audioread(fullFilePath);

% Convert stereo to mono by averaging left and right channels
signal = mean(signal, 2);

%% ====================== Part 2: User Inputs (GUI) =============================
% Choose band mode using GUI menu
d = dialog('Position',[300 300 250 150],'Name','Equalizer Mode');
uicontrol('Parent',d,'Style','text','Position',[20 80 210 40],...
    'String','Choose Mode:');
uicontrol('Parent',d,'Position',[30 60 70 25],'String','Standard',...
    'Callback','uiresume(gcf); assignin(''base'',''mode'',1);');
uicontrol('Parent',d,'Position',[150 60 70 25],'String','Custom',...
    'Callback','uiresume(gcf); assignin(''base'',''mode'',2);');
uiwait(d);
close(d);

% Filter type
filter_type = menu('Choose Filter Type','FIR','IIR');

% Sample rate input using inputdlg
fs_input = inputdlg('Enter desired output sample rate (Hz):', 'Sampling Frequency');
Fs_required = str2double(fs_input{1});

if Fs ~= Fs_required
    signal = resample(signal, Fs_required, Fs);
end
Fs = Fs_required;
nyq = Fs / 2;

% Define bands
if mode == 1
    bands = [0 200 500 800 1200 3000 6000 12000 16000 20000];
else
    band_input = inputdlg('Enter band edges separated by space (e.g. 0 500 1000 ... 20000):', 'Custom Bands');
    bands = str2num(band_input{1}); %#ok<ST2NM>
    if length(bands) < 2 || bands(1) ~= 0 || bands(end) ~= 20000
        error('Custom bands must start at 0 and end at 20000');
    end
end

valid_idx = bands <= nyq;
if ~valid_idx(end)
    warning('Some band edges exceed Nyquist and will be ignored.');
end
bands = bands(valid_idx);

if length(bands) < 2
    error('No valid bands remain after applying Nyquist limit.');
end

n_bands = length(bands) - 1;
gains_dB = zeros(1, n_bands);

for i = 1:n_bands
    f_start = bands(i);
    f_end = bands(i+1);
    prompt = {sprintf('Gain (dB) for Band %d [%d %d Hz]:', i, f_start, f_end)};
    answer = inputdlg(prompt, 'Band Gain');
    gains_dB(i) = str2double(answer{1});
end
gains = 10.^(gains_dB / 20);

% Filter order and type
if filter_type == 1
    choice = questdlg('FIR Order?', 'FIR Order', 'Manual', 'Default (100)', 'Default (100)');
    if strcmp(choice, 'Manual')
        order_input = inputdlg('Enter FIR order:', 'FIR Order');
        filter_order = str2double(order_input{1});
    else
        filter_order = 100;
    end

    win_choice = menu('Choose FIR Window', 'Hamming', 'Hanning', 'Blackman');
    switch win_choice
        case 1, win = hamming(filter_order + 1);
        case 2, win = hanning(filter_order + 1);
        case 3, win = blackman(filter_order + 1);
        otherwise, error('Invalid window');
    end
else
    choice = questdlg('IIR Order?', 'IIR Order', 'Manual', 'Default (2)', 'Default (2)');
    if strcmp(choice, 'Manual')
        order_input = inputdlg('Enter IIR order:', 'IIR Order');
        filter_order = str2double(order_input{1});
    else
        filter_order = 2;
    end
    iir_type = menu('Choose IIR Filter Type', 'Butterworth', 'Chebysheb I', 'Chebysheb II');
end
%% ====================== Part 3: Filter Design =============================
filtered_bands = zeros(length(signal), n_bands);

% Create a single figure for all band plots
figure('Name', 'All Band Analyses', 'NumberTitle', 'off');

for i = 1:n_bands
    f1 = bands(i)/nyq;
    f2 = bands(i+1)/nyq;
    if f1 <= 0, f1 = 0.0001; end
    if f2 >= 1, f2 = 0.9999; end

    if filter_type == 1
        b = fir1(filter_order, [f1 f2], 'bandpass', win);
        a = 1;
    else
        Rp = 3; Rs = 40;
        switch iir_type
            case 1, [b, a] = butter(filter_order, [f1 f2]);
            case 2, [b, a] = cheby1(filter_order, Rp, [f1 f2]);
            case 3, [b, a] = cheby2(filter_order, Rs, [f1 f2]);
        end
    end

    filtered = filter(b, a, signal);
    filtered_bands(:,i) = gains(i) * filtered;

    % Frequency and time responses
    [H, W] = freqz(b, a, 1024, Fs);

    % Row offset
    row = i - 1;

    % 1. Magnitude Response
    subplot(n_bands, 5, row * 5 + 1);
    plot(W, 20*log10(abs(H)));
    title(sprintf('Band %d [%d-%d Hz]\nMagnitude', i, bands(i), bands(i+1)));
    xlabel('Hz'); ylabel('dB');
    grid on;

    % 2. Phase Response
    subplot(n_bands, 5, row * 5 + 2);
    plot(W, unwrap(angle(H)));
    title('Phase');
    xlabel('Hz'); ylabel('Radians');
    grid on;

    % 3. Impulse Response
    subplot(n_bands, 5, row * 5 + 3);
    impz(b, a);
    title('Impulse');

    % 4. Step Response
    subplot(n_bands, 5, row * 5 + 4);
    stepz(b, a);
    title('Step');

    % 5. Z-plane
    subplot(n_bands, 5, row * 5 + 5);
    zplane(b, a);
    title('Z-plane');
end

%% ====================== Part 4: Output =============================
composite_signal = sum(filtered_bands, 2);
figure('Name', 'Original and Output Signals', 'NumberTitle', 'off');
subplot(2,2,3);
plot(composite_signal);
title('Composite Signal - Time');
xlabel('Sample');
ylabel('Amplitude');

nfft = 2^nextpow2(length(composite_signal));
freq = Fs*(0:(nfft/2)-1)/nfft;
comp_fft = abs(fft(composite_signal, nfft));

subplot(2,2,4);
plot(freq, comp_fft(1:nfft/2));
title('Composite Signal - Freq');
xlabel('Hz');
ylabel('Magnitude');

subplot(2,2,1);
plot(signal);
title('Original - Time');
xlabel('Sample');
ylabel('Amplitude');
sig_fft = abs(fft(signal, nfft));
subplot(2,2,2); 
plot(freq, sig_fft(1:nfft/2));
title('Original - Freq');
xlabel('Hz');
ylabel('Magnitude');

composite_signal = composite_signal / max(abs(composite_signal));
sound(composite_signal, Fs);
audiowrite('equalized_output.wav', composite_signal, Fs);
disp('Output saved as equalized_output.wav');
