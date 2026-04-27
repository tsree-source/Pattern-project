function [images, labels, fileNames] = load_jaffe_data(dataFolder)

    files = dir(fullfile(dataFolder, '*.tiff'));

    numImages = length(files);
    images = cell(numImages, 1);
    labels = strings(numImages, 1);
    fileNames = strings(numImages, 1);

    for i = 1:numImages
        fileName = files(i).name;
        filePath = fullfile(dataFolder, fileName);

        img = imread(filePath);

        if size(img, 3) == 3
            img = rgb2gray(img);
        end

        images{i} = img;
        fileNames(i) = fileName;

        parts = split(fileName, '.');
        emotionCodeFull = parts{2};   % Example: AN1, HA2, NE3
        emotionCode = emotionCodeFull(1:2);

        switch emotionCode
            case 'AN'
                labels(i) = "Angry";
            case 'DI'
                labels(i) = "Disgust";
            case 'FE'
                labels(i) = "Fear";
            case 'HA'
                labels(i) = "Happy";
            case 'NE'
                labels(i) = "Neutral";
            case 'SA'
                labels(i) = "Sad";
            case 'SU'
                labels(i) = "Surprise";
            otherwise
                labels(i) = "Unknown";
        end
    end

    labels = categorical(labels);

end