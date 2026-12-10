clear all; close all; clc
load -ascii LLG_BCG_08.out
time = LLG_BCG_08(:,1);
Pr   = LLG_BCG_08(:,5) * 1000000;
[imf, res] = vmd(Pr, 'NumIMFs', 8);
tiledlayout('flow')
for i = 1:8
    nexttile; plot(time, imf(:,i))
    ylabel(['IMF' num2str(i)]); xlabel('Time (s)')
    title(['LLG-BCG  IMF' num2str(i)]); grid on
end
IMF_T = array2table([time, Pr, imf], ...
    'VariableNames', {'Time_s','P13p_kW','IMF1','IMF2','IMF3','IMF4','IMF5','IMF6','IMF7','IMF8'});
writetable(IMF_T, 'VMD_LLG_BCG.xlsx');
exportgraphics(gcf, 'VMD_LLG_BCG_IMFs.png', 'Resolution', 150);
fprintf('Done — VMD_LLG_BCG.xlsx and VMD_LLG_BCG_IMFs.png saved.\n');