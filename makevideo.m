clear;
clc;

dirstring = 'DataSets/AShipDeck';

files = dir(fullfile(dirstring, 'out*.png'));

[~, idx] = sort({files.name});
files = files(idx);

v = VideoWriter('AShipDeck.mp4', 'MPEG-4');

v.FrameRate = 30;
v.Quality = 100;

open(v);

for t = 1:length(files)

    I = imread(fullfile(dirstring, files(t).name));

    writeVideo(v, I);

end

close(v);

disp('Video successfully created!');