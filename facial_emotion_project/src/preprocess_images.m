function [X, imageSize] = preprocess_images(images)

    % Use a fixed size so all images have the same number of pixels
    targetSize = [64 64];
    numImages = length(images);

    imageSize = targetSize;

    % Each image becomes one row with 64*64 pixel values
    X = zeros(numImages, targetSize(1) * targetSize(2));

    for i = 1:numImages
        img = images{i};

        % Convert image values to the range 0 to 1
        img = im2double(img);

        % Resize image to 64 by 64
        img = imresize(img, targetSize);

        % Improve contrast before feature extraction
        img = histeq(img);

        % Convert the image matrix into one row vector
        featureVector = img(:)';
        X(i, :) = featureVector;
    end

end