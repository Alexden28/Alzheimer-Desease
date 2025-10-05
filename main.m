clc; clear; close all;

datasetPath = 'C:\Users\Utente\OneDrive - Politecnico di Bari\Documenti\MATLAB\ALZHEIMER';
subfolders = {'AD', 'CN'};

if exist('imagePaths.mat', 'file') == 2
    load('imagePaths.mat');
    disp('Percorsi immagini caricati da cache.');
else
    totalImgs = 0;
    imgCounts = zeros(length(subfolders),1);
    for i = 1:length(subfolders)
        imgCounts(i) = numel(dir(fullfile(datasetPath, subfolders{i}, '*.jpg')));
        totalImgs = totalImgs + imgCounts(i);
    end

    imageFiles = cell(totalImgs, 1);
    labels = zeros(totalImgs, 1);

    idx = 1;
    for i = 1:length(subfolders)
        subfolderPath = fullfile(datasetPath, subfolders{i});
        imgFiles = dir(fullfile(subfolderPath, '*.jpg'));

        for j = 1:length(imgFiles)
            imageFiles{idx} = fullfile(subfolderPath, imgFiles(j).name);
            labels(idx) = i; % 1 = AD, 2 = CN
            idx = idx + 1;
        end
    end

    save('imagePaths.mat', 'imageFiles', 'labels');
    disp('Percorsi immagini salvati in imagePaths.mat.');
end

disp(["Immagini totali: ", num2str(length(imageFiles))]);

if ~isempty(imageFiles)
    randomIndex = randi(length(imageFiles));
    img = imread(imageFiles{randomIndex});
    figure, imshow(img), title(['Esempio MRI - Classe: ', subfolders{labels(randomIndex)}]);
else
    disp('Nessuna immagine trovata.');
end
