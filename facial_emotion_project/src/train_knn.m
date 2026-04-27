function knnModel = train_knn(XTrain, YTrain)

    % Use 3 nearest neighbors for the baseline KNN model
    k = 3;

    knnModel = fitcknn(XTrain, YTrain, ...
        'NumNeighbors', k, ...
        'Standardize', true);

end