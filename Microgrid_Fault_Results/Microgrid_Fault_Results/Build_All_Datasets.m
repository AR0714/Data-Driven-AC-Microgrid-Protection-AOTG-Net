%% Build_All_Datasets.m
%  Reads all 8 fault .mat files and creates:
%
%  1. Format_Labeled_Dataset.xlsx  — professor's reference format
%       Columns: time | P13p | E13p | E13n | E13z | i14p | i14n | i14z | FAULT_EVENT
%       Rows:    8 faults × 20001 = 160008 rows (each fault-window labeled)
%
%  2. Format_C_SlidingWindow.xlsx  — ML training dataset
%       Columns: FaultLabel | ClassCode_ML | IMF1_Energy...IMF6_Entropy (32 cols)
%       Rows:    ~31 windows × 9 classes = ~279 rows
%
%  Run time: ~15-25 minutes (ICEEMDAN on sliding windows is the slow part)
% -------------------------------------------------------------------------

addpath('C:\Users\KIIT0001\Downloads\Microgrid_Fault_Results\Microgrid_Fault_Results\Tools');
parentFolder = 'C:\Users\KIIT0001\Downloads\Microgrid_Fault_Results\Microgrid_Fault_Results';

% ---- Fault definitions --------------------------------------------------
cases = {
%   folder name      mat file prefix   fault label    event string        class code
    '01_LG_AG',      'LG_AG',          'LG-AG',       'LG-AG FAULT',      1;
    '02_LG_BG',      'LG_BG',          'LG-BG',       'LG-BG FAULT',      2;
    '03_LG_CG',      'LG_CG',          'LG-CG',       'LG-CG FAULT',      3;
    '04_LLG_ABG',    'LLG_ABG',        'LLG-ABG',     'LLG-ABG FAULT',    4;
    '05_LLG_BCG',    'LLG_BCG',        'LLG-BCG',     'LLG-BCG FAULT',    5;
    '06_LLG_CAG',    'LLG_CAG',        'LLG-CAG',     'LLG-CAG FAULT',    6;
    '07_LLLG_ABCG',  'LLLG_ABCG',     'LLLG-ABCG',   'LLLG-ABCG FAULT',  7;
    '08_LLL_ABC',    'LLL_ABC',        'LLL-ABC',      'LLL-ABC FAULT',    8;
};

% ---- Simulation parameters ----------------------------------------------
dt          = 0.00025;
t_fault_on  = 2.500;
t_fault_off = 2.700;
t_prefault  = 2.300;   % for No Fault windows

row_of = @(t) round(t / dt) + 1;
fault_row_s = row_of(t_fault_on);    % 10001
fault_row_e = row_of(t_fault_off);   % 10801
pre_row_s   = row_of(t_prefault);    %  9201

% ---- Signals to extract (must match column names in .mat T table) -------
sig_cols = {'P13p','E13p','E13n','E13z','i14p','i14n','i14z'};

% ---- ICEEMDAN parameters ------------------------------------------------
nIMFs_keep = 6;
Nstd = 0.2; NR = 50; MaxIter = 200; SNRFlag = 1;

feat_names = {'Energy','Mean','Std','Kurtosis','Entropy'};
nFeats     = numel(feat_names);

% Sliding window
win_len  = 200;
win_step = 20;

% ---- Output storage for BOTH datasets -----------------------------------
% Dataset 1: Labeled time-series
lbl_time   = [];
lbl_sigs   = [];
lbl_events = {};

% Dataset 2: Sliding window features
sw_headers = {'FaultLabel','ClassCode_ML'};
for imf = 1:nIMFs_keep
    for f = 1:nFeats
        sw_headers{end+1} = sprintf('IMF%d_%s', imf, feat_names{f}); %#ok<SAGROW>
    end
end
sw_rows = {};

nCases = size(cases, 1);
fprintf('=== Processing %d fault cases ===\n\n', nCases);

for ci = 1:nCases
    folderName   = cases{ci,1};
    matPrefix    = cases{ci,2};
    faultLabel   = cases{ci,3};
    eventStr     = cases{ci,4};
    classCode    = cases{ci,5};

    matPath = fullfile(parentFolder, folderName, [matPrefix '.mat']);
    fprintf('[%d/%d] Loading %s ...\n', ci, nCases, [matPrefix '.mat']);

    data = load(matPath);
    T    = data.T;

    % ---- Extract time and signal columns --------------------------------
    t_vec = T.time;

    sig_data = zeros(height(T), numel(sig_cols));
    for sc = 1:numel(sig_cols)
        colName = sig_cols{sc};
        if any(strcmp(T.Properties.VariableNames, colName))
            sig_data(:, sc) = T.(colName);
        else
            warning('Column "%s" not found in %s — filled with zeros.', colName, matPrefix);
        end
    end

    % ---- Build FAULT_EVENT labels for this block ------------------------
    nRows       = height(T);
    evts        = repmat({'NO FAULT'}, nRows, 1);
    r_on  = min(fault_row_s, nRows);
    r_off = min(fault_row_e, nRows);
    evts(r_on : r_off) = {eventStr};

    fault_count = sum(strcmp(evts, eventStr));
    fprintf('   Rows: %d | Fault-labeled: %d (%s)\n', nRows, fault_count, eventStr);

    % ---- Append to labeled dataset --------------------------------------
    lbl_time   = [lbl_time;   t_vec];    %#ok<AGROW>
    lbl_sigs   = [lbl_sigs;   sig_data]; %#ok<AGROW>
    lbl_events = [lbl_events; evts];     %#ok<AGROW>

    % ---- Sliding window ICEEMDAN on P13p (fault window) ----------------
    p13p_full  = T.P13p;
    fault_sig  = p13p_full(r_on : r_off);
    starts     = 1 : win_step : (length(fault_sig) - win_len + 1);
    nWin       = length(starts);
    fprintf('   Sliding windows: %d\n', nWin);

    for wi = 1:nWin
        seg = fault_sig(starts(wi) : starts(wi)+win_len-1);
        seg = seg(:)';
        if any(~isfinite(seg)); continue; end
        try
            imfs = iceemdan(seg, Nstd, NR, MaxIter, SNRFlag);
        catch
            continue
        end
        nUse     = min(size(imfs,1), nIMFs_keep);
        feat_vec = zeros(1, nIMFs_keep*nFeats);
        for k = 1:nUse
            imf_k = imfs(k,:);
            e_k   = sum(imf_k.^2);
            vals  = [e_k, mean(imf_k), std(imf_k), kurtosis(imf_k), ...
                     -sum((imf_k.^2/(e_k+eps)).*log(imf_k.^2/(e_k+eps)+eps))];
            vals(~isfinite(vals)) = 0;
            feat_vec((k-1)*nFeats+1:k*nFeats) = vals;
        end
        sw_rows{end+1} = [{faultLabel},{classCode},num2cell(feat_vec)]; %#ok<SAGROW>
    end
    fprintf('   Sliding window rows so far: %d\n\n', length(sw_rows));
end

% ---- Add No Fault sliding windows (from pre-fault of first case) --------
fprintf('[No Fault] Extracting sliding windows from LG-AG pre-fault region...\n');
data_nf   = load(fullfile(parentFolder, cases{1,1}, [cases{1,2} '.mat']));
p13p_nf   = data_nf.T.P13p;
nf_seg    = p13p_nf(pre_row_s : fault_row_s-1);
nf_starts = 1 : win_step : (length(nf_seg) - win_len + 1);

for wi = 1:length(nf_starts)
    seg = nf_seg(nf_starts(wi) : nf_starts(wi)+win_len-1);
    seg = seg(:)';
    if any(~isfinite(seg)); continue; end
    try
        imfs = iceemdan(seg, Nstd, NR, MaxIter, SNRFlag);
    catch; continue; end
    nUse = min(size(imfs,1), nIMFs_keep);
    feat_vec = zeros(1, nIMFs_keep*nFeats);
    for k = 1:nUse
        imf_k = imfs(k,:);
        e_k   = sum(imf_k.^2);
        vals  = [e_k, mean(imf_k), std(imf_k), kurtosis(imf_k), ...
                 -sum((imf_k.^2/(e_k+eps)).*log(imf_k.^2/(e_k+eps)+eps))];
        vals(~isfinite(vals)) = 0;
        feat_vec((k-1)*nFeats+1:k*nFeats) = vals;
    end
    sw_rows{end+1} = [{'No Fault'},{0},num2cell(feat_vec)]; %#ok<SAGROW>
end
fprintf('No Fault windows added. Total SW rows: %d\n\n', length(sw_rows));

% =========================================================================
% SAVE DATASET 1: Format_Labeled_Dataset.xlsx
% =========================================================================
fprintf('Saving Format_Labeled_Dataset.xlsx (%d rows)...\n', length(lbl_events));
fprintf('This may take 3-5 minutes for 160000 rows...\n');

colHeaders = [{'time'}, sig_cols, {'FAULT_EVENT'}];
numData    = [lbl_time, lbl_sigs];
outTable1  = array2table(numData, 'VariableNames', [{'time'}, sig_cols]);
outTable1.FAULT_EVENT = lbl_events;

outPath1 = fullfile(parentFolder, 'Format_Labeled_Dataset.xlsx');
writetable(outTable1, outPath1);

fprintf('SAVED: Format_Labeled_Dataset.xlsx\n\n');

% =========================================================================
% SAVE DATASET 2: Format_C_SlidingWindow.xlsx
% =========================================================================
fprintf('Saving Format_C_SlidingWindow.xlsx (%d rows)...\n', length(sw_rows));

nSW = length(sw_rows);
swMatrix = cell(nSW, length(sw_headers));
for r = 1:nSW
    swMatrix(r,:) = sw_rows{r};
end
outTable2 = cell2table(swMatrix, 'VariableNames', sw_headers);
outPath2  = fullfile(parentFolder, 'Format_C_SlidingWindow.xlsx');
writetable(outTable2, outPath2);

fprintf('SAVED: Format_C_SlidingWindow.xlsx\n\n');

% =========================================================================
% SUMMARY
% =========================================================================
fprintf('==========================================\n');
fprintf('ALL DONE!\n');
fprintf('\nFormat_Labeled_Dataset.xlsx\n');
fprintf('  Rows   : %d (8 faults x 20001)\n', length(lbl_events));
fprintf('  Columns: time | P13p | E13p | E13n | E13z | i14p | i14n | i14z | FAULT_EVENT\n');

fprintf('\nFormat_C_SlidingWindow.xlsx\n');
fprintf('  Rows   : %d (sliding windows across all 9 classes)\n', nSW);
fprintf('  Columns: %d (FaultLabel | ClassCode_ML | 30 ICEEMDAN features)\n', length(sw_headers));

fprintf('\nLabel distribution in Labeled Dataset:\n');
uLabels = unique(lbl_events);
for u = 1:numel(uLabels)
    cnt = sum(strcmp(lbl_events, uLabels{u}));
    fprintf('  %-22s : %d rows\n', uLabels{u}, cnt);
end
fprintf('==========================================\n');
