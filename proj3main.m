function proj3main(dirstring, maxframenum, ...
    abs_diff_threshold, alpha_parameter, gamma_parameter)
I = imread(fullfile(dirstring, 'f0001.jpg'));

I = double(rgb2gray(I));

B_simple = I;
B_frame = I;
B_adaptive = I;
B_persistent = I;

H = zeros(size(I));

for t = 1:maxframenum
    filename = sprintf('f%04d.jpg', t);
    I = imread(fullfile(dirstring, filename));

    I = double(rgb2gray(I));

    D_simple = abs(I - B_simple);
    M_simple = D_simple > abs_diff_threshold;

    D_frame = abs(I - B_frame);
    M_frame = D_frame > abs_diff_threshold;

    D_adaptive = abs(I - B_adaptive);
    M_adaptive = D_adaptive > abs_diff_threshold;

    D_persistent = abs(I - B_persistent);
    M_persistent = D_persistent > abs_diff_threshold;

    H = max(0, H - gamma_parameter);
    H(M_persistent) = 255;

    B_frame = I;

    B_adaptive = alpha_parameter * I + ...
        (1 - alpha_parameter) * B_adaptive;

    B_persistent = I;

    output = [double(M_simple), double(M_frame);
        double(M_adaptive), H / 255];

    outputname = sprintf('out%04d.png', t);
    imwrite(output, fullfile(dirstring, outputname));

end
end