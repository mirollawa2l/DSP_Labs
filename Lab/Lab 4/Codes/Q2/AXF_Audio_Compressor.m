function AXF_Audio_Compressor(Audio_File_Name)
    % AXF Audio Compressor
    % Reads an audio file and compresses it into the custom AXF format
    % Input: 
    %   Audio_File_Name - string, path to audio file (.wav, .mp3, etc.)
    % Output:
    %   Creates 'out.axf' file in current directory
    % Tasks to complete are marked with "TO-DO:"
    
    if ~exist(Audio_File_Name, 'file')
        error('Audio file not found: %s', Audio_File_Name);
    end
    
    %% 1. Read and Prepare Audio Data
    % Read audio file (mono channel)
    [input_data, Fs] = audioread(Audio_File_Name);
    input_data = input_data'; 
    
    % Resampling parameters
    Resample_Fs = 20000; % Target sampling frequency (20 kHz)
    Frame_Length = 10000; % Samples per frame
    
    %% TO-DO: Calculate these parameters 
    
    % Duration of input file
    Duration = length(input_data) / Fs;
    
    % Resample the audio to 20 kHz
    Resampled_data = resample(input_data, Resample_Fs, Fs);

    
    % Calculate number of frames needed
    Number_Of_Frames = ceil(length(Resampled_data) / Frame_Length);
    
    % Calculate required zero-padding
    Padding_Size = (Number_Of_Frames * Frame_Length) - length(Resampled_data);

    
    % Apply zero-padding to make complete frames
    Resampled_data_With_Padding = [Resampled_data, zeros(1, Padding_Size)];

        
    %% 2. Create Output File and Write Header
    file_ID = fopen('out.axf', 'wb');
    
    if file_ID == -1
        error('Could not create output file');
    end
    
    % Write header information
    fwrite(file_ID, Duration, 'double');    % Duration in seconds
    fwrite(file_ID, Number_Of_Frames, 'uint32'); % Number of frames
    fwrite(file_ID, Padding_Size, 'uint32'); % Zero padding amount
    
    %Display header information
    fprintf('Duration of original audio = %.2f sec.\n',Duration);
    fprintf('Number of audio Frames = %d frame\n',Number_Of_Frames);
    fprintf('Padding Size                     = %d sample\n\n',Padding_Size);
    
    % Visualization of Frames in frequency Domain
    figure('Name', 'Filtered Frames', 'Position', [100 100 1200 500]);
   
   %% 3. Process Each Frame
    for i = 1:Number_Of_Frames
        %% TO-DO: Calculate frame indices
        
        Start_Index = (i-1)*Frame_Length + 1;

        End_Index  = i*Frame_Length;
        
        % Extract current frame
        Frame = Resampled_data_With_Padding(Start_Index:End_Index);
        
        % Create frequency axis
        freq = linspace(-Resample_Fs/2, Resample_Fs/2, Frame_Length);
        
        %% TO-DO: Frequency domain processing 
        % Convert to frequency domain
        Frame_freq =fftshift(fft(Frame));
        
        % Apply bandpass filter (500-3500 Hz)
        Frame_freq((freq < 500) | (freq > 3500)) = 0;
        
        % Plot The filtered frame
        subplot(4,ceil(Number_Of_Frames/4),i)
        plot(freq,abs(Frame_freq));
        title(sprintf('Frequency Domain of Frame %d', i));
        xlabel('freq (Hz)')
        ylabel('Magnitude')
        
        %% 4. Process Each Frequency Coefficient
        for j = 1:Frame_Length
            %% TO-DO: Extract magnitude and phase
            Magnitude = abs(Frame_freq(j));
            Phase = angle(Frame_freq(j));          
            
            %% TO-DO: Quantization
            % Quantized Magnitude and Phase (6 bits before the binary point and 2 bits after the point)
            Quantized_Mag   = Magnitude;
            Quantized_Phase = Phase;           
                        
            %% 5. Threshold Check and Bitstream Writing
            if abs(Quantized_Mag) > 2.0
                fwrite(file_ID, 0, 'ubit1'); % Indication bit = 0
                fwrite(file_ID, Float_To_S8(Quantized_Mag), 'int8');
                fwrite(file_ID, Float_To_S8(Quantized_Phase), 'int8');
             else
                fwrite(file_ID, 1, 'ubit1'); % Indication bit = 1 (Only send the indication bit)
            end
        end
    end
    fclose(file_ID);
    disp('AXF compression complete!');
end


function code = Float_To_S8(number)
    % Convert float (6.2 format) to 8-bit signed integer (-128 to 127)
    
    scaled = round(number * 4); % Multiply by 2^2 (for 2 fractional bits)
    scaled = max(min(scaled, 127), -128); % Ensure the 8-bit range
    code = int8(scaled);
end