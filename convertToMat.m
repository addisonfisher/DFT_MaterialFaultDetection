function convertToMat
    raw1 = imread('control.jpeg');
    
    %convert to grayscale
    if size(raw1, 3) == 3
        img = rgb2gray(raw1);
    else
        img = raw1;
    end
    
    %convert to double
    img = double(img);
    
    save('control.mat', 'img');

    %%

    raw2 = imread('test.jpeg');
    
    %convert to grayscale if necessary
    if size(raw2, 3) == 3
        img = rgb2gray(raw2);
    else
        img = raw2;
    end
    
    %convert to double
    img = double(img);

    save('test.mat', 'img');
end