clc; clear; close all;

if exist('edgeImages.mat', 'file') ~= 2
    error('edgeImages.mat non trovato.');
end
load('edgeImages.mat');

numClusters = 2;
segmentedImages = cell(size(edgeImages));

for i = 1:length(edgeImages)
    img = double(edgeImages{i});
    
    % >>> QUI inserisco la conversione a scala di grigi <<<
    if size(img, 3) == 3
        img = rgb2gray(uint8(img)); % img deve essere uint8 prima della conversione
        img = double(img); % poi torna in double per kmeans
    end
    
    [rows, cols] = size(img);
    imgVector = reshape(img, [], 1);
    [clusterIdx, ~] = kmeans(imgVector, numClusters, 'Replicates', 3);
    segmentedImages{i} = reshape(clusterIdx, rows, cols);

    if mod(i, 50) == 0
        figure, imshow(segmentedImages{i}, []), title(['Segmentazione K-Means - Img ', num2str(i)]);
    end
end

disp('Segmentazione completata.');
save('segmentedImages.mat', 'segmentedImages', '-v7.3');
disp('Salvataggio: segmentedImages.mat');
