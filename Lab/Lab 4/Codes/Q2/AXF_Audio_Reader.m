function [audioSignal , fs] =  AXF_Audio_Reader(AXF_File_Name)
    % AXF_AUDIO_READER Reconstructs audio signal from AXF compressed file
    % Input: 
    %   AXF_File_Name - String specifying path to .axf file
    % Output:
    %   audioSignal   - Reconstructed audio samples (mono)
    %   fs                   - Sampling frequency 
    % Example:
    %   [audio, fs] = AXF_Audio_Reader('out.axf');
    % Tasks to complete are marked with "TO-DO:"
    
   
    %% 1. Initialize Parameters and Validate Input
    fs = 20000;
    Frame_Length = 10000; % Samples per frame
    
    % File validation
    if ~exist(AXF_File_Name, 'file')
        error('AXF file not found: %s', AXF_File_Name);
    end
    
    %% 2. Open File and Read Header
    file_ID = fopen(AXF_File_Name, 'rb');
    
    if file_ID == -1
        error('Could not create output file');
    end
    
    % Read header information
     Duration = fread(file_ID, 1, 'double');  % Original duration (seconds)
     Number_Of_Frames = fread(file_ID, 1, 'uint32'); % Total frames
     Padding_Size = fread(file_ID, 1, 'uint32');   % Zero-padding samples
    
     %% 3. Initialize Signal Buffer
     Total_Length=Number_Of_Frames*Frame_Length;
     audioSignal = zeros(1, Number_Of_Frames * Frame_Length); 
         
    %% 4. Process Each Frame
    for i = 1:Number_Of_Frames
        % Initialize frequency domain frame
        Frame_freq = zeros(1,Frame_Length);
        
        % Reconstruct Frequency Coefficients
        for j=1:Frame_Length
            indicationBit = fread(file_ID, 1, 'ubit1');
            
            if indicationBit == 0 % data is not neglected
                % Read magnitude and phase coefficients
                    Mag_Code = fread(file_ID, 1, 'int8');
                    Phase_Code = fread(file_ID, 1, 'int8');
                
                %% TO-DO: Convert from 8-bit integer to 6.2 format float (e.g. 000010.10)
                Magnitude = double(Mag_Code)/4;
                Phase = double(Phase_Code)/4;
                
                % Reconstruct complex coefficient
                Frame_freq(j) = Magnitude * exp(1i * Phase);
            else
                % Coefficients below threshold are set to zero
                Frame_freq(j) = 0;
            end
        end
        %% TO-DO: Convert to Time Domain
        Frame = real(ifft(ifftshift(Frame_freq)));
        Start_Index = (i - 1) * Frame_Length + 1;
        End_Index = i * Frame_Length;
        % Store in output buffer                
        audioSignal(Start_Index:End_Index) = Frame;
    end
    %% TO-DO: Remove Zero-Padding
    audioSignal = audioSignal(1:end - Padding_Size);

    % Close file
    fclose(file_ID)
    sound(audioSignal,fs)
    
end