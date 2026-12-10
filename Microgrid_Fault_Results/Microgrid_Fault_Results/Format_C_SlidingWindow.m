%% Format_C_SlidingWindow.m  (v3 — block-based, no label column needed)
%  Reads Format_A_ALL_FAULTS.xlsx which has NO label column.
%  Data is stacked: 20001 rows per fault, in the order defined in 'cases'.
%  Output: Format_C_SlidingWindow.xlsx  (~250–300 rows, 32 columns)
% -------------------------------------------------------------------------

addpath('C:\Users\KIIT0001\Downloads\Microgrid_Fault_Results\Microgrid_Fault_Results\Tools');

parentFolder = 'C:\Users\KIIT0001\Downloads\Microgrid_Fault_Results\Microgrid_Fault_Results';

% ---- Fault order must match the order data was stacked in Format A ------
%      (same order used when Format_A_ALL_FAULTS.xlsx was created)
cases = {
    'LG-AG',    1;
    'LG-BG',    2;
    'LG-CG',    3;
    'LLG-ABG',  4;
    'LLG-BCG',  5;
    'LLG-CAG',  6;
    'LLLG-ABCG',7;
    'LLL-ABC',  8;
    'No Fault', 0;
};

rows_per_fault = 20001;   % each fault block is exactly this many rows

% ---- Read Format A file -------------------------------------------------
formatA_path = fullfile(parentFolder, 'Format_A_ALL_FAULTS.xlsx');
fprintf('Reading Format_A_ALL_FAULTS.xlsx ...\n');
T = readtable(formatA_path);
fprintf('  Loaded: %d rows x %d columns\n', height(T), width(T));

totalRows  = height(T);
nBlocks    = round(totalRows / rows_per_fault);
fprintf('  Detected ~%d fault blocks (%d rows / %d rows-per-fault)\n', ...
        nBlocks, totalRows, rows_per_fault);

% ---- Find P13p column ---------------------------------------------------
colIdx = find(strcmpi(T.Properties.VariableNames, 'P13p'), 1);
if isempty(colIdx)
    colIdx = find(contains(T.Properties.VariableNames, 'P13p', 'IgnoreCase', true), 1);
end
if isempty(colIdx)
    fprintf('Available columns:\n');
    disp(T.Properties.VariableNames');
    error('P13p column not found. See column list above.');
end
fprintf('  P13p at column %d: "%s"\n', colIdx, T.Properties.VariableNames{colIdx});

signal_all = T{:, colIdx};   % extract full P13p signal

% ---- Simulation / window parameters ------------------------------------
dt          = 0.00025;    % 0.25 ms
t_fault_on  = 2.500;
t_fault_off = 2.700;
t_prefault  = 2.300;

row_of = @(t) round(t / dt) + 1;
fault_s   = row_of(t_fault_on);     % 10001
fault_e   = row_of(t_fault_off);    % 10801
pre_s     = row_of(t_prefault);     %  9201
pre_e     = fault_s - 1;            % 10000

win_len   = 200;
win_step  = 20;

% ---- ICEEMDAN parameters ------------------------------------------------
nIMFs_keep = 6;
Nstd = 0.2; NR = 50; MaxIter = 200; SNRFlag = 1;

% ---- Feature headers ----------------------------------------------------
feat_names = {'Energy','Mean','Std','Kurtosis','Entropy'};
nFeats     = numel(feat_names);
headers    = {'FaultLabel','ClassCode_ML'};
for imf = 1:nIMFs_keep
    for f = 1:nFeats
        headers{end+1} = sprintf('IMF%d_%s', imf, feat_names{f}); %#ok<SAGROW>
    end
end

% ---- Main loop: process each block --------------------------------------
all_rows = {};
nCases   = size(cases, 1);

for ci = 1:min(nCases, nBlocks)
    faultLabel = cases{ci, 1};
    classCode  = cases{ci, 2};

    % Global row indices for this block within the full stacked file
    block_start = (ci-1) * rows_per_fault + 1;
    block_end   = min(ci * rows_per_fault, totalRows);
    block_sig   = signal_all(block_start : block_end);

    fprintf('\n[%d/%d] %s  (global rows %d–%d)\n', ...
            ci, min(nCases,nBlocks), faultLabel, block_start, block_end);

    % Choose which local window to slide over
    if classCode == 0   % No Fault → use pre-fault region
        if length(block_sig) >= pre_e
            seg = block_sig(pre_s : pre_e);
        else
            seg = block_sig;
        end
        fprintf('  Using pre-fault region\n');
    else                % All fault types → fault-active window
        if length(block_sig) >= fault_e
            seg = block_sig(fault_s : fault_e);
        elseif length(block_sig) >= fault_s
            seg = block_sig(fault_s : end);
        else
            warning('  Block too short (%d rows) — skipping.', length(block_sig));
            continue
        end
        fprintf('  Using fault-active window\n');
    end

    nSeg     = length(seg);
    starts   = 1 : win_step : (nSeg - win_len + 1);
    nWindows = length(starts);
    fprintf('  %d samples → %d windows\n', nSeg, nWindows);

    for wi = 1:nWindows
        w = seg(starts(wi) : starts(wi) + win_len - 1);
        w = w(:)';
        if any(~isfinite(w)); continue; end

        try
            imfs = iceemdan(w, Nstd, NR, MaxIter, SNRFlag);
        catch ME
            if wi == 1
                fprintf('  ICEEMDAN error on window 1: %s\n', ME.message);
            end
            continue
        end

        nUse     = min(size(imfs,1), nIMFs_keep);
        feat_vec = zeros(1, nIMFs_keep * nFeats);

        for k = 1:nUse
            imf_k  = imfs(k,:);
            e_k    = sum(imf_k.^2);
            vals   = [e_k, mean(imf_k), std(imf_k), kurtosis(imf_k), ...
                      -sum((imf_k.^2/(e_k+eps)) .* log(imf_k.^2/(e_k+eps)+eps))];
            vals(~isfinite(vals)) = 0;
            feat_vec((k-1)*nFeats+1 : k*nFeats) = vals;
        end

        all_rows{end+1} = [{faultLabel},{classCode},num2cell(feat_vec)]; %#ok<SAGROW>
    end
    fprintf('  Done. Total rows so far: %d\n', length(all_rows));
end

% ---- Save ---------------------------------------------------------------
if isempty(all_rows)
    error('No data collected. Check that rows_per_fault (%d) matches your file structure.', rows_per_fault);
end

dataMatrix = cell(length(all_rows), length(headers));
for r = 1:length(all_rows)
    dataMatrix(r,:) = all_rows{r};
end

outTable = cell2table(dataMatrix, 'VariableNames', headers);
outPath  = fullfile(parentFolder, 'Format_C_SlidingWindow.xlsx');
writetable(outTable, outPath);

fprintf('\n=====================================\n');
fprintf('SUCCESS! Format_C_SlidingWindow.xlsx\n');
fprintf('  Total rows (samples): %d\n', length(all_rows));
fprintf('  Columns             : %d\n', length(headers));
fprintf('  Saved to: %s\n', outPath);
fprintf('=====================================\n');
