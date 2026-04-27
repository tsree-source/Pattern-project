function [X_pca, coeff, score, explained] = run_pca(X, numComponents)

    % Normalize the feature values before PCA
    X = normalize(X);

    % Apply PCA on the image feature matrix
    [coeff, score, ~, ~, explained] = pca(X);

    % Keep only the selected number of principal components
    X_pca = score(:, 1:numComponents);

    % Plot cumulative variance to see how much information PCA keeps
    figure;
    plot(cumsum(explained), 'LineWidth', 2);
    xlabel('Number of Principal Components');
    ylabel('Cumulative Explained Variance (%)');
    title('PCA Explained Variance');
    grid on;

    saveas(gcf, fullfile('outputs', 'figures', 'pca_explained_variance.png'));

end