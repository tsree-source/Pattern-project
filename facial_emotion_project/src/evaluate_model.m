function evaluate_model(YTest, YPred, modelName)

    % Calculate classification accuracy
    accuracy = mean(YPred == YTest) * 100;

    fprintf('%s Accuracy: %.2f%%\n', modelName, accuracy);

    % Display and save the confusion matrix
    figure;
    confusionchart(YTest, YPred);
    title([modelName ' Confusion Matrix']);

    saveas(gcf, fullfile('outputs', 'figures', [modelName '_confusion_matrix.png']));

    % Save accuracy value in a text file
    resultFile = fullfile('outputs', 'results', [modelName '_accuracy.txt']);
    fid = fopen(resultFile, 'w');
    fprintf(fid, '%s Accuracy: %.2f%%\n', modelName, accuracy);
    fclose(fid);

end