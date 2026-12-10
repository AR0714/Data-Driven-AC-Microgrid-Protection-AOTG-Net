%% ML_Classifier_Compare.m
%  Reads Format_C_SlidingWindow_v2.xlsx (ICEEMDAN features) and classifies
%  microgrid faults using three ML classifiers:
%    1. SVM  — multiclass ECOC with RBF kernel
%    2. KNN  — k=5, Euclidean distance
%    3. Random Forest — 100 bagged decision trees
%
%  Evaluation : 10-fold stratified cross-validation (rng=42)
%  Outputs    : Results_ML_Comparison.xlsx  (5 sheets)
%               SVM_ConfusionMatrix.png, KNN_ConfusionMatrix.png, RF_ConfusionMatrix.png
% -------------------------------------------------------------------------

parentFolder = 'C:\Users\KIIT0001\Downloads\Microgrid_Fault_Results\Microgrid_Fault_Results';
inputFile    = fullfile(parentFolder, 'Format_C_SlidingWindow_v2.xlsx');
outputFile   = fullfile(parentFolder, 'Results_ML_Comparison.xlsx');
figFolder    = parentFolder;

% =========================================================================
% STEP 1: Load dataset
% =========================================================================
fprintf('Loading %s ...\n', inputFile);
T = readtable(inputFile);
fprintf('  Loaded: %d rows x %d columns\n', height(T), width(T));

X = T{:, 3:end};
y = T.FaultLabel;
if isnumeric(y)
    y = cellstr(string(T.ClassCode_ML));
end

classNames = unique(y);
nClasses   = numel(classNames);
nSamples   = size(X, 1);
nFeatures  = size(X, 2);

fprintf('  Samples  : %d\n', nSamples);
fprintf('  Features : %d\n', nFeatures);
fprintf('  Classes  : %d\n', nClasses);

X(~isfinite(X)) = 0;

% =========================================================================
% STEP 2: Cross-validation setup
% =========================================================================
K = 10;
rng(42);
fprintf('\nUsing %d-fold stratified cross-validation\n', K);

% =========================================================================
% STEP 3: SVM
% =========================================================================
fprintf('\n[1/3] SVM (ECOC-RBF) ...\n');
t_svm = tic;
tSVM    = templateSVM('KernelFunction','rbf','BoxConstraint',1,'Standardize',true);
Mdl_SVM = fitcecoc(X, y, 'Learners', tSVM, 'Coding', 'onevsone');
cv_SVM  = crossval(Mdl_SVM, 'KFold', K);
pred_SVM = kfoldPredict(cv_SVM);
t_svm = toc(t_svm);
acc_SVM = mean(strcmp(pred_SVM, y)) * 100;
fprintf('  Accuracy : %.2f%%   Time: %.1f s\n', acc_SVM, t_svm);

% =========================================================================
% STEP 4: KNN
% =========================================================================
fprintf('[2/3] KNN (k=5) ...\n');
t_knn = tic;
Mdl_KNN = fitcknn(X, y, 'NumNeighbors', 5, 'Distance', 'euclidean', 'Standardize', true);
cv_KNN  = crossval(Mdl_KNN, 'KFold', K);
pred_KNN = kfoldPredict(cv_KNN);
t_knn = toc(t_knn);
acc_KNN = mean(strcmp(pred_KNN, y)) * 100;
fprintf('  Accuracy : %.2f%%   Time: %.1f s\n', acc_KNN, t_knn);

% =========================================================================
% STEP 5: Random Forest
% =========================================================================
fprintf('[3/3] Random Forest (100 trees) ...\n');
t_rf = tic;
tTree  = templateTree('MaxNumSplits', 20, 'Surrogate', 'off');
Mdl_RF = fitcensemble(X, y, 'Method', 'Bag', 'NumLearningCycles', 100, 'Learners', tTree);
cv_RF  = crossval(Mdl_RF, 'KFold', K);
pred_RF = kfoldPredict(cv_RF);
t_rf = toc(t_rf);
acc_RF = mean(strcmp(pred_RF, y)) * 100;
fprintf('  Accuracy : %.2f%%   Time: %.1f s\n', acc_RF, t_rf);

% =========================================================================
% STEP 6: Per-class metrics
% =========================================================================
fprintf('\nComputing per-class metrics...\n');
[p_svm, r_svm, f_svm] = compute_metrics(y, pred_SVM, classNames);
[p_knn, r_knn, f_knn] = compute_metrics(y, pred_KNN, classNames);
[p_rf,  r_rf,  f_rf ] = compute_metrics(y, pred_RF,  classNames);

macro_f1_svm = mean(f_svm) * 100;
macro_f1_knn = mean(f_knn) * 100;
macro_f1_rf  = mean(f_rf)  * 100;

% =========================================================================
% STEP 7: Confusion matrices
% =========================================================================
cm_svm = confusionmat(y, pred_SVM, 'Order', classNames);
cm_knn = confusionmat(y, pred_KNN, 'Order', classNames);
cm_rf  = confusionmat(y, pred_RF,  'Order', classNames);

clf_names = {'SVM', 'KNN', 'Random Forest'};
clf_tags  = {'SVM', 'KNN', 'RF'};
cm_list   = {cm_svm, cm_knn, cm_rf};
acc_arr   = [acc_SVM, acc_KNN, acc_RF];   % <-- FIX: pre-built array

for ci = 1:3
    fig = figure('Name', [clf_names{ci} ' Confusion Matrix'], ...
                 'Position', [100 100 900 700], 'Visible', 'off');
    try
        cc = confusionchart(cm_list{ci}, classNames);
        cc.Title = sprintf('%s - 10-fold CV (Acc = %.2f%%)', clf_names{ci}, acc_arr(ci));
        cc.RowSummary    = 'row-normalized';
        cc.ColumnSummary = 'column-normalized';
    catch
        heatmap(classNames, classNames, cm_list{ci}, ...
                'Title',  sprintf('%s Confusion Matrix (Acc=%.2f%%)', clf_names{ci}, acc_arr(ci)), ...
                'XLabel', 'Predicted', 'YLabel', 'True');
    end
    pngName = fullfile(figFolder, [clf_tags{ci} '_ConfusionMatrix.png']);
    exportgraphics(fig, pngName, 'Resolution', 150);
    close(fig);
    fprintf('  Saved: %s\n', pngName);
end

% =========================================================================
% STEP 8: Save Excel
% =========================================================================
fprintf('\nSaving Results_ML_Comparison.xlsx ...\n');

SummaryT = table( ...
    {'SVM (ECOC-RBF)'; 'KNN (k=5)'; 'Random Forest (100 trees)'}, ...
    [acc_SVM; acc_KNN; acc_RF], ...
    [macro_f1_svm; macro_f1_knn; macro_f1_rf], ...
    [t_svm; t_knn; t_rf], ...
    'VariableNames', {'Classifier','Accuracy_pct','MacroF1_pct','TrainTime_s'});
writetable(SummaryT, outputFile, 'Sheet', 'Summary');

clf_data    = {p_svm, r_svm, f_svm; p_knn, r_knn, f_knn; p_rf, r_rf, f_rf};
sheet_names = {'SVM_PerClass', 'KNN_PerClass', 'RF_PerClass'};
for ci = 1:3
    MetricT = table(classNames, ...
                    clf_data{ci,1}'*100, clf_data{ci,2}'*100, clf_data{ci,3}'*100, ...
                    'VariableNames', {'Class','Precision_pct','Recall_pct','F1_pct'});
    writetable(MetricT, outputFile, 'Sheet', sheet_names{ci});
end

nC = nClasses;
header_svm  = [{'SVM True\Pred'}, classNames'];
header_knn  = [{'KNN True\Pred'}, classNames'];
header_rf   = [{'RF  True\Pred'}, classNames'];
block_svm   = [header_svm; classNames, num2cell(cm_svm)];
block_knn   = [header_knn; classNames, num2cell(cm_knn)];
block_rf    = [header_rf;  classNames, num2cell(cm_rf)];
gap         = repmat({''}, nC+1, 1);
combined    = [block_svm, gap, block_knn, gap, block_rf];
writetable(cell2table(combined), outputFile, 'Sheet', 'ConfusionMatrices', 'WriteVariableNames', false);

% =========================================================================
% FINAL SUMMARY
% =========================================================================
fprintf('\n==========================================\n');
fprintf('RESULTS SUMMARY  (10-fold Stratified CV)\n');
fprintf('==========================================\n');
fprintf('  %-26s | Accuracy | Macro-F1\n', 'Classifier');
fprintf('  %s\n', repmat('-',1,52));
fprintf('  %-26s | %6.2f%%  | %6.2f%%\n', 'SVM (ECOC-RBF)',            acc_SVM, macro_f1_svm);
fprintf('  %-26s | %6.2f%%  | %6.2f%%\n', 'KNN (k=5)',                 acc_KNN, macro_f1_knn);
fprintf('  %-26s | %6.2f%%  | %6.2f%%\n', 'Random Forest (100 trees)', acc_RF,  macro_f1_rf);
fprintf('==========================================\n');

% =========================================================================
% LOCAL FUNCTION
% =========================================================================
function [prec, rec, f1] = compute_metrics(y_true, y_pred, classNames)
    n    = numel(classNames);
    prec = zeros(1, n);
    rec  = zeros(1, n);
    f1   = zeros(1, n);
    for i = 1:n
        cls    = classNames{i};
        tp     = sum(strcmp(y_true, cls) &  strcmp(y_pred, cls));
        fp     = sum(~strcmp(y_true, cls) & strcmp(y_pred, cls));
        fn     = sum(strcmp(y_true, cls) & ~strcmp(y_pred, cls));
        prec(i) = tp / (tp + fp + eps);
        rec(i)  = tp / (tp + fn + eps);
        f1(i)   = 2 * prec(i) * rec(i) / (prec(i) + rec(i) + eps);
    end
end