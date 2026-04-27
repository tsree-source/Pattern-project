clc;
clear;
close all;

% Add the src folder so MATLAB can find the helper functions
addpath('src');

% Folder where the JAFFE images are stored
dataFolder = fullfile('data', 'jaffe');

% Load images and get emotion labels from filenames
fprintf('Loading JAFFE dataset...\n');
[images, labels, fileNames] = load_jaffe_data(dataFolder);

fprintf('Number of images loaded: %d\n', size(images, 1));
disp('Emotion classes found:');
disp(categories(labels));

% Resize, normalize, and convert images into row vectors
fprintf('Preprocessing images...\n');
[X, imageSize] = preprocess_images(images);

% Apply PCA to reduce the number of features
fprintf('Running PCA...\n');
numComponents = 10;   % keeping this small because JAFFE is a small dataset
[X_pca, coeff, score, explained] = run_pca(X, numComponents);

% Split the data into training and testing sets
fprintf('Splitting data into training and testing...\n');
cv = cvpartition(labels, 'HoldOut', 0.3);

XTrain = X_pca(training(cv), :);
YTrain = labels(training(cv));

XTest = X_pca(test(cv), :);
YTest = labels(test(cv));

% Train and test KNN classifier
fprintf('Training KNN classifier...\n');
knnModel = train_knn(XTrain, YTrain);

fprintf('Evaluating KNN...\n');
YPredKNN = predict(knnModel, XTest);
evaluate_model(YTest, YPredKNN, 'KNN');

% Train and test GMM classifier
fprintf('Training GMM classifier...\n');
gmmModels = train_gmm(XTrain, YTrain);

fprintf('Evaluating GMM...\n');
YPredGMM = predict_gmm(gmmModels, XTest);
evaluate_model(YTest, YPredGMM, 'GMM');

fprintf('Project pipeline completed.\n');