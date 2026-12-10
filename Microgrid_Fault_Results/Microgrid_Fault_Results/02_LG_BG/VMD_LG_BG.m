clear all; close all; clc
load -ascii LG_BG_08.out
time = LG_BG_08(:,1);
Pr   = LG_BG_08(:,5) * 1000000;   % P13p (positive sequence power, W→ scale)

[imf, res] = vmd(Pr, 'NumIMFs', 8);

tiledlayout('flow')
for i = 1:8
    nexttile
    plot(time, imf(:,i))
    ylabel(['IMF' num2str(i)])
    xlabel('Time (s)')
    title(['LG-BG  IMF' num2str(i)])
    grid on
end

% Save to Excel
IMF_T = array2table([time, Pr, imf], ...
    'VariableNames', {'Time_s','P13p_kW','IMF1','IMF2','IMF3','IMF4','IMF5','IMF6','IMF7','IMF8'});
writetable(IMF_T, 'VMD_LG_BG.xlsx');
fprintf('Done — VMD_LG_BG.xlsx saved.\n');