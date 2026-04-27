function gmmModels = train_gmm(XTrain, YTrain)

    % Train one GMM model for each emotion class
    classes = categories(YTrain);
    numClasses = length(classes);

    gmmModels = struct();

    for i = 1:numClasses
        className = classes{i};

        % Select only the training samples from this emotion class
        classData = XTrain(YTrain == className, :);

        % Diagonal covariance is more stable for a small dataset like JAFFE
        gmm = fitgmdist(classData, 1, ...
            'CovarianceType', 'diagonal', ...
            'RegularizationValue', 0.01, ...
            'Options', statset('MaxIter', 500));

        gmmModels(i).className = className;
        gmmModels(i).model = gmm;
    end

end