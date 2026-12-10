%% Professor_Format_CORRECTED.m
% 3-Period fault labeling with HARDCODED time boundaries
% Based on graph-verified PSCAD simulation: fault ON = 2.500s, OFF = 2.700s

parentFolder = 'C:\Users\KIIT0001\OneDrive\Desktop\Microgrid_Fault_Results';

% cases: {folder, csvName, faultLabel, ML_classCode}
cases = {
    '01_LG_AG',    'LG_AG',    'LG-AG',     1;
    '02_LG_BG',    'LG_BG',    'LG-BG',     2;
    '03_LG_CG',    'LG_CG',    'LG-CG',     3;
    '04_LLG_ABG',  'LLG_ABG',  'LLG-ABG',   4;
    '05_LLG_BCG',  'LLG_BCG',  'LLG-BCG',   5;
    '06_LLG_CAG',  'LLG_CAG',  'LLG-CAG',   6;
    '07_LLLG_ABCG','LLLG_ABCG','LLLG-ABCG', 7;
    '08_LLL_ABC',  'LLL_ABC',  'LLL-ABC',   8
};

% Fault timing (seconds) — HARDCODED from graph verification
t_fault_on  = 2.500;
t_fault_off = 2.700;

allData = table();

for c = 1:size(cases,1)
    fprintf('Processing %s ...\n', cases{c,3});
    
    % Load CSV
    csvPath = fullfile(parentFolder, cases{c,1}, [cases{c,2} '.csv']);
    T = readtable(csvPath);
    
    % Extract time and 6 sequence power/voltage signals
    time  = T.time;
    P13p  = T.P13p;
    P13n  = T.P13n;
    P13z  = T.P13z;
    E13p  = T.E13p;
    E13n  = T.E13n;
    E13z  = T.E13z;
    
    n = height(T);
    
    % Build fault label column (string)
    faultLabel = repmat({'No Fault'}, n, 1);
    faultLabel(time >= t_fault_on & time < t_fault_off) = {cases{c,3}};
    
    % Build ML class code column (numeric: 0=No Fault, 1-8=fault type)
    classCode = zeros(n, 1);
    classCode(time >= t_fault_on & time < t_fault_off) = cases{c,4};
    
    % Build chunk table
    chunk = table(time, P13z, P13p, P13n, E13z, E13p, E13n, faultLabel, classCode, ...
        'VariableNames', { ...
            'Time_s', ...
            'P13z_ZeroSeqPower_kW', ...
            'P13p_PosSeqPower_kW', ...
            'P13n_NegSeqPower_kW', ...
            'E13z_ZeroSeqVolt_kV', ...
            'E13p_PosSeqVolt_kV', ...
            'E13n_NegSeqVolt_kV', ...
            'FaultLabel', ...
            'ClassCode_ML'});
    
    % Count check
    n_prefault  = sum(time < t_fault_on);
    n_fault     = sum(time >= t_fault_on & time < t_fault_off);
    n_postfault = sum(time >= t_fault_off);
    fprintf('  Pre-fault: %d rows | Fault: %d rows | Post-fault: %d rows | Total: %d\n', ...
        n_prefault, n_fault, n_postfault, n);
    
    allData = [allData; chunk]; %#ok<AGROW>
end

% Save to Excel
outputFile = fullfile(parentFolder, 'Professor_Format_CORRECTED.xlsx');
writetable(allData, outputFile, 'Sheet', 'AllFaults');
fprintf('\nDone! Saved to: %s\n', outputFile);
fprintf('Total rows: %d\n', height(allData));