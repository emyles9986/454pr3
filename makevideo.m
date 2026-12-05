clear;
clc;
% Makes the output videos for the following 4 sequences 

% Initializing the paths for each of the sequences
dirstrings = ["DataSets/AShipDeck", "DataSets/AAnts", "DataSets/ADeerBackyard", "Datasets/AVirat"];

% Create 4 panel frames for each video 
for i = 1:length(dirstrings)
    % get frame number information for each sequence
    maxframenum = numel(dir(fullfile(dirstrings(i), 'f*.jpg')));

    % run 4 panel function for each frame in each video
    % lambda = 25, alpha = 0.05, gamma = 15
    proj3main(dirstrings(i), maxframenum, 25, 0.05, 15)

    % Create video for each sequence
    files = dir(fullfile(dirstrings(i), 'out*.png'));
    
    [~, idx] = sort({files.name});
    files = files(idx);

    videoName = extractAfter(dirstrings(i), "/") + ".mp4";
    
    v = VideoWriter(videoName, 'MPEG-4');
    
    v.FrameRate = 30;
    v.Quality = 100;
    
    open(v);
    
    for t = 1:length(files)
    
        I = imread(fullfile(dirstrings(i), files(t).name));
    
        writeVideo(v, I);
    
    end
    
    close(v);

end

disp('Video successfully created!');