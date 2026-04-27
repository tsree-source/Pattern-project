function predictedLabels = predict_gmm(gmmModels, XTest)

    numSamples = size(XTest, 1);
    numClasses = length(gmmModels);

    % Store probability scores for each test image and each class
    scores = zeros(numSamples, numClasses);

    for i = 1:numClasses
        scores(:, i) = pdf(gmmModels(i).model, XTest);
    end

    % Choose the class with the highest probability
    [~, maxIndex] = max(scores, [], 2);

    predictedLabels = strings(numSamples, 1);

    for i = 1:numSamples
        predictedLabels(i) = gmmModels(maxIndex(i)).className;
    end

    predictedLabels = categorical(predictedLabels);

end