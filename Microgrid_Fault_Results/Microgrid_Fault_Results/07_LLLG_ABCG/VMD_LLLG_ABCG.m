clear all; close all; clc
load -ascii LLLG_ABCG_08.out
time = LLLG_ABCG_08(:,1);
Pr   = LLLG_ABCG_08(:,5) * 1000000;
[imf, res] = vmd(Pr, 'NumIMFs', 8);
tiledlayout('flow')
for i = 1:8
    nexttile; plot(time, imf(:,i))
    ylabel(['IMF' num2str(i)]); xlabel('Time (s)')
    title(['LLLG-ABCG  IMF' num2str(i)]); grid on
end
IMF_T = array2table([time, Pr, imf], ...
    'VariableNames', {'Time_s','P13p_kW','IMF1','IMF2','IMF3','IMF4','IMF5','IMF6','IMF7','IMF8'});
writetable(IMF_T, 'VMD_LLLG_ABCG.xlsx');
exportgraphics(gcf, 'VMD_LLLG_ABCG_IMFs.png', 'Resolution', 150);
fprintf('Done — VMD_LLLG_ABCG.xlsx and VMD_LLLG_ABCG_IMFs.png saved.\n');