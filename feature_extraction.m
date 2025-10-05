clc; clear; close all;

if exist('segmentedImages.mat', 'file') ~= 2
    error('File segmentedImages.mat mancante. Esegui segmentation_kmeans.m');
end
load('segmentedImages.mat');

features = [];
labels = [];
numClusters = 3;
numImages = length(segmentedImages);
halfPoint = round(numImages / 2);
showEdgeMaps = true;

for i = 1:numImages
    img = double(segmentedImages{i});

    meanIntensity = mean(img(:));
    varIntensity = var(img(:));
    clusterPerc = histcounts(img, numClusters) / numel(img);

    sobelX = fspecial('sobel'); sobelY = sobelX';
    gradSobel = sqrt(imfilter(img, sobelX).^2 + imfilter(img, sobelY).^2);
    meanSobel = mean(gradSobel(:));
    sobelDensity = sum(gradSobel(:) > 0.1 * max(gradSobel(:))) / numel(gradSobel);

    prewittX = fspecial('prewitt'); prewittY = prewittX';
    gradPrewitt = sqrt(imfilter(img, prewittX).^2 + imfilter(img, prewittY).^2);
    meanPrewitt = mean(gradPrewitt(:));
    prewittDensity = sum(gradPrewitt(:) > 0.1 * max(gradPrewitt(:))) / numel(gradPrewitt);

    laplacianKernel = [-1 -1 -1; -1 8 -1; -1 -1 -1];
    laplacianImg = imfilter(img, laplacianKernel, 'replicate');
    meanLaplacian = mean(abs(laplacianImg(:)));
    laplacianDensity = sum(abs(laplacianImg(:)) > 0.1 * max(abs(laplacianImg(:)))) / numel(laplacianImg);

    w45 = [2 -1 -1; -1 2 -1; -1 -1 2];
    grad45 = abs(imfilter(img, w45, 'replicate'));
    meanDiag45 = mean(grad45(:));

    imgUint8 = uint8(img);
    cannyEdges = edge(imgUint8, 'Canny');
    cannyRatio = sum(cannyEdges(:)) / numel(cannyEdges);
    cannyEntropy = entropy(uint8(cannyEdges));

    if showEdgeMaps && i <= 3
        figure('Name', ['Edge Maps - Immagine ' num2str(i)]);
        subplot(2,3,1); imshow(uint8(img)); title('Originale');
        subplot(2,3,2); imshow(gradSobel, []); title('Sobel');
        subplot(2,3,3); imshow(gradPrewitt, []); title('Prewitt');
        subplot(2,3,4); imshow(abs(laplacianImg), []); title('Laplaciano');
        subplot(2,3,5); imshow(grad45, []); title('45° Mask');
        subplot(2,3,6); imshow(cannyEdges); title('Canny');
    end

    featureVector = [meanIntensity, varIntensity, clusterPerc, ...
                     meanSobel, sobelDensity, ...
                     meanPrewitt, prewittDensity, ...
                     meanLaplacian, laplacianDensity, ...
                     meanDiag45, cannyRatio, cannyEntropy];

    features = [features; featureVector];
    labels = [labels; (i <= halfPoint) + 1];
end

disp('Estrazione delle feature completata.');
save('features.mat', 'features', 'labels');
disp('?Salvato: features.mat');
