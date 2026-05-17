clear all;
close all;
clc;

%Load Original Audio
[data,old_Fs] = audioread('file.wav');
%Compress to AXF format
AXF_Audio_Compressor('file.wav'); % you are required to complete this function
%Decompress from AXF Format
[filtered_signal,fs] = AXF_Audio_Reader('out.axf'); % you are required to complete this function 
%Time Vector Generation
time = length(data) / old_Fs;
t1 = linspace(0,time,length(data));
t2 = linspace(0,time,length(filtered_signal));
% Visualization - Original vs Reconstructed
figure('Name', 'Signal Comparison', 'Position', [100 100 1200 500]);
% Original Signal Plot
subplot(1,2,1);
plot(t1, data);
title('Original Signal', 'FontSize', 12);
xlabel('Time (sec.)', 'FontWeight', 'bold');
ylabel('Amplitude', 'FontWeight', 'bold');
% Reconstructed Signal Plot
subplot(1,2,2);
plot(t2, filtered_signal);
title('Reconstructed Signal', 'FontSize', 12);
xlabel('Time (sec.)', 'FontWeight', 'bold');
ylabel('Amplitude', 'FontWeight', 'bold');

audiowrite('out.wav', filtered_signal, fs);  % Save as WAV file
disp('Successfully saved reconstructed audio as out.wav');