%% Combine_VMD_Datasets.m
%  Reads all 8 VMD Excel files, auto-detects fault window,
%  adds FaultLabel column, combines into one file:
%  VMD_Combined_Dataset.xlsx
% -------------------------------------------------------

parentFolder = 'C:\Users\KIIT0001\Downloads\Microgrid_Fault_Results\Microgrid_Fault_Results';
outputFile   = fullfile(parentFolder, 'VMD_Combined_Dataset.xlsx');

% --- Fault file definitions ---
faults = {
    '01_LG_AG',     'VMD_LG_AG.xlsx',     'LG-AG FAULT';
    '02_LG_BG',     'VMD_LG_BG.xlsx',     'LG-BG FAULT';
    '03_LG_CG',     'VMD_LG_CG.xlsx',     'LG-CG FAULT';
    '04_LLG_ABG',   'VMD_LLG_ABG.xlsx',   'LLG-ABG FAULT';
    '05_LLG_BCG',   'VMD_LLG_BCG.xlsx',   'LLG-BCG FAULT';
    '06_LLG_CAG',   'VMD_LLG_CAG.xlsx',   'LLG-CAG FAULT';
    '07_LLLG_ABCG', 'VMD_LLLG_ABCG.xlsx', 'LLLG-ABCG FAULT';
    '08_LLL_ABC',   'VMD_LLL_ABC.xlsx',   'LLL-ABC FAULT';
};

fault_duration_s = 0.05;   % 50 ms fault window (matches professor's reference)

allData = cell(8, 1);

for i = 1:8
    filePath = fullfile(parentFolder, faults{i,1}, faults{i,2});
    fprintf('[%d/8] Loading %s ...\n', i, faults{i,2});
    T = readtable(filePath);

    % --- Auto-detect fault onset ---
    % Largest absolute change in P13p = fault transient
    dP = abs(diff(T.P13p_kW));
    [~, peak_idx] = max(dP);
    t_start = T.Time_s(peak_idx);
    t_end   = t_start + fault_duration_s;

    % --- Assign FaultLabel ---
    labels = repmat({'NO FAULT'}, height(T), 1);
    faultMask = (T.Time_s >= t_start) & (T.Time_s <= t_end);
    labels(faultMask) = {faults{i,3}};
    T.FaultLabel = labels;

    allData{i} = T;
    fprintf('   Fault detected: t = %.4f s to %.4f s  |  %d fault rows\n', ...
            t_start, t_end, sum(faultMask));
end

% --- Combine all 8 ---
fprintf('\nCombining all 8 datasets ...\n');
Combined = vertcat(allData{:});
fprintf('Total: %d rows x %d columns\n', height(Combined), width(Combined));

% --- Save ---
fprintf('Writing VMD_Combined_Dataset.xlsx  (this may take 1–2 min) ...\n');
writetable(Combined, outputFile);
fprintf('\n==============================\n');
fprintf('Done!  VMD_Combined_Dataset.xlsx saved.\n');
fprintf('==============================\n');

% --- Label distribution summary ---
fprintf('\nFaultLabel distribution:\n');
uniq = unique(Combined.FaultLabel);
for k = 1:numel(uniq)
    cnt = sum(strcmp(Combined.FaultLabel, uniq{k}));
    fprintf('  %-25s : %5d rows\n', uniq{k}, cnt);
end