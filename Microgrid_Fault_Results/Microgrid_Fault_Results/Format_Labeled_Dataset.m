%% Format_Labeled_Dataset.m
parentFolder = 'C:\Users\KIIT0001\Downloads\Microgrid_Fault_Results\Microgrid_Fault_Results';

cases = {
    'LG-AG FAULT';
    'LG-BG FAULT';
    'LG-CG FAULT';
    'LLG-ABG FAULT';
    'LLG-BCG FAULT';
    'LLG-CAG FAULT';
    'LLLG-ABCG FAULT';
    'LLL-ABC FAULT';
    'NO FAULT';
};

rows_per_fault = 20001;
dt = 0.00025;
fault_row_start = round(2.500 / dt) + 1;
fault_row_end   = round(2.700 / dt) + 1;

formatA_path = fullfile(parentFolder, 'Format_A_ALL_FAULTS.xlsx');
fprintf('Reading Format_A_ALL_FAULTS.xlsx ...\n');
T = readtable(formatA_path);
fprintf('Loaded: %d rows x %d columns\n', height(T), width(T));

totalRows = height(T);
nBlocks   = round(totalRows / rows_per_fault);
fprintf('Detected %d fault blocks\n', nBlocks);

fault_event = repmat({'NO FAULT'}, totalRows, 1);

for ci = 1:min(size(cases,1), nBlocks)
    faultEventStr = cases{ci};
    block_start = (ci-1)*rows_per_fault + 1;
    block_end   = min(ci*rows_per_fault, totalRows);
    fault_event(block_start:block_end) = {'NO FAULT'};
    if ~strcmp(faultEventStr, 'NO FAULT')
        g_on  = min(block_start + fault_row_start - 1, block_end);
        g_off = min(block_start + fault_row_end   - 1, block_end);
        fault_event(g_on:g_off) = {faultEventStr};
        fprintf('[%d] %s labeled rows %d to %d\n', ci, faultEventStr, g_on, g_off);
    else
        fprintf('[%d] NO FAULT block\n', ci);
    end
end

T.FAULT_EVENT = fault_event;
outPath = fullfile(parentFolder, 'Format_Labeled_Dataset.xlsx');
fprintf('Writing Excel file...\n');
writetable(T, outPath);
fprintf('SUCCESS! Format_Labeled_Dataset.xlsx saved.\n');
fprintf('Total rows: %d\n', totalRows);