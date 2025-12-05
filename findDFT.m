function findDFT
    control_raw = imread('control.jpeg');
    test_raw = imread('test.jpeg');
    
    %check if RGB and convert to grayscale
    if size(control_raw, 3) == 3
        control_img = im2double(rgb2gray(control_raw));
    else
        control_img = im2double(control_raw);
    end
    
    if size(test_raw, 3) == 3
        test_img = im2double(rgb2gray(test_raw));
    else
        test_img = im2double(test_raw);
    end

    [x, y] = size(test_img);
    disp(['Pixels: ', num2str(x * y)]); 

    %process control image
    dft_control = fftshift(fft2(control_img)); 
    mag_control = abs(dft_control);
    
    %create mask
    threshold = prctile(mag_control(:), 99.5); 
    mask = mag_control < threshold; %high pass filter
    
    %process test image
    dft_test = fftshift(fft2(test_img)); 
    filtered_dft = dft_test .* mask;
    
    %reconstruct
    reconstructed_img = abs(ifft2(ifftshift(filtered_dft))); 
    
    %visualization
    % figure();
    % subplot(1,3,1); imshow(test_img, []); title('Original Flawed Image');
    % subplot(1,3,2); imshow(mask, []); title('Filter Mask');
    % subplot(1,3,3); imshow(reconstructed_img, []); title('Detected Fault Location');

    figure; 
    imshow(test_img, []); 
    title('Original Flawed Image');
    
    figure; 
    imshow(mask, []); 
    title('Filter Mask (Frequency Domain)');
    
    figure; 
    imshow(reconstructed_img, []); 
    title('Detected Fault Location');
end