%% Format_Labeled_Dataset.m
%  Takes Format_A_ALL_FAULTS.xlsx and adds a FAULT_EVENT label column.
%  This matches the professor's reference structure:
%    TIME | signal columns | FAULT_EVENT
%
%  No MRA, no ICEEMDAN — just adds the label to the existing raw data.
%  Output: Format_Labeled_Dataset.xlsx
% -------------------------------------------------------------------------

parentFolder = 'C:\Users\KIIT0001\Downloads\Microgrid_Fault_Results\Microgrid_Fault_Results';

% ---- Fault order: must match the stacking order in Format_A_ALL_FAULTS --
cases = {
    'LG-AG FAULT';
    'LG-BG FAULT';
    'LG-CG FAULT';
    'LLG-ABG FAULT';
    'LLG-BCG FAULT';
    'LLG-CAG FAULT';
    'LLLG-ABCG FAULT';
    'LLL-ABC FAULT';
    'NO FAULT';      % the last block (No Fault simulation)
};

rows_per_fault = 20001;

% ---- Fault window row indices (local within each 20001-row block) --------
dt          = 0.00025;    % 0.25 ms
t_fault_on  = 2.500;
t_fault_off = 2.700;

row_of = @(t) round(t / dt) + 1;
fault_row_start = row_of(t_fault_on);    % 10001
fault_row_end   = row_of(t_fault_off);  % 10801

% ---- Read Format A -------------------------------------------------------
formatA_path = fullfile(parentFolder, 'Format_A_ALL_FAULTS.xlsx');
fprintf('Reading Format_A_ALL_FAULTS.xlsx ...\n');
T = readtable(formatA_path);
fprintf('  Loaded: %d rows x %d columns\n', height(T), width(T));

totalRows = height(T);
nBlocks   = round(totalRows / rows_per_fault);
fprintf('  Detected %d fault blocks\n\n', nBlocks);

% ---- Build FAULT_EVENT column for every row -----------------------------
fault_event = repmat({'NO FAULT'}, totalRows, 1);

for ci = 1:min(size(cases,1), nBlocks)
    faultEventStr = cases{ci};

    block_start = (ci-1) * rows_per_fault + 1;
    block_end   = min(ci * rows_per_fault, totalRows);

    % Default: whole block is NO FAULT
    fault_event(block_start : block_end) = {'NO FAULT'};

    % If this is an actual fault case (not the No Fault block), label
    % the fault-active window rows with the fault name
    if ~strcmp(faultEventStr, 'NO FAULT')
        fault_on_global  = block_start + fault_row_start - 1;
        fault_off_global = block_start + fault_row_end   - 1;
        fault_off_global = min(fault_off_global, block_end);

        fault_event(fault_on_global : fault_off_global) = {faultEventStr};

        fprintf('[%d] %-20s → fault rows %d to %d labeled\n', ...
                ci, faultEventStr, fault_on_global, fault_off_global);
    else
        fprintf('[%d] %-20s → entire block stays NO FAULT\n', ci, faultEventStr);
    end
end

% ---- Add FAULT_EVENT column to the table --------------------------------
T.FAULT_EVENT = fault_event;

% ---- Write output -------------------------------------------------------
outPath = fullfile(parentFolder, 'Format_Labeled_Dataset.xlsx');
fprintf('\nWriting Format_Labeled_Dataset.xlsx ...\n');
fprintf('(May take 2-3 minutes — %d rows)\n', totalRows);
writetable(T, outPath);

fprintf('\n=====================================\n');
fprintf('SUCCESS! Format_Labeled_Dataset.xlsx\n');
fprintf('  Total rows : %d\n', totalRows);
fprintf('  Columns    : %s + FAULT_EVENT\n', strjoin(T.Properties.VariableNames(1:end-1), ' | '));
fprintf('  Saved to   : %s\n', outPath);
fprintf('=====================================\n');

% ---- Sanity check -------------------------------------------------------
fprintf('\nLabel counts:\n');
u = unique(fault_event);
for i = 1:numel(u)
    fprintf('  %-22s : %d rows\n', u{i}, sum(strcmp(fault_event, u{i})));
end