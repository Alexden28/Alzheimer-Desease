clc; clear; close all;

% === Caricare le feature e le etichette ===
if exist('features.mat', 'file') ~= 2
    error('Il file features.mat non esiste. Assicurati di aver eseguito feature_extraction.m');
end
load('features.mat'); 

% === Suddivisione in Training (70%) e Test (30%) ===
trainRatio = 0.7;
cv = cvpartition(labels, 'HoldOut', 1 - trainRatio);
X_train = features(training(cv), :);
y_train = labels(training(cv));
X_test = features(test(cv), :);
y_test = labels(test(cv));

% === Addestramento Random Forest ===
numTrees = 50;
RFModel = TreeBagger(numTrees, X_train, y_train, ...
    'OOBPrediction', 'On', ...
    'Method', 'classification');

% === Predizione ===
y_pred = str2double(predict(RFModel, X_test));

% === Accuratezza ===
accuracy = sum(y_pred == y_test) / numel(y_test);
disp(['Accuratezza del modello: ', num2str(accuracy * 100, '%.2f'), '%']);

% === Matrice di Confusione ===
confMat = confusionmat(y_test, y_pred);
disp('Matrice di Confusione (righe = veri, colonne = predetti):');
disp(confMat);

% === Precision, Recall, F1-score ===
TP = diag(confMat);
FP = sum(confMat, 1)' - TP;
FN = sum(confMat, 2) - TP;

precision = TP ./ max((TP + FP), 1);  % evita divisione per 0
recall = TP ./ max((TP + FN), 1);
f1_score = 2 * (precision .* recall) ./ max((precision + recall), 1);

disp(['Precisione media: ', num2str(mean(precision) * 100, '%.2f'), '%']);
disp(['Recall media: ', num2str(mean(recall) * 100, '%.2f'), '%']);
disp(['F1-score media: ', num2str(mean(f1_score) * 100, '%.2f'), '%']);

% === Visualizzazione Matrice di Confusione ===
figure;
confusionchart(confMat, {'AD', 'CN'});
title('Matrice di Confusione - Random Forest (AD vs CN)');

% === Errore Out-of-Bag ===
figure;
plot(oobError(RFModel));
xlabel('Numero di Alberi');
ylabel('Errore OOB');
title('Out-of-Bag Error - Random Forest');
grid on;
