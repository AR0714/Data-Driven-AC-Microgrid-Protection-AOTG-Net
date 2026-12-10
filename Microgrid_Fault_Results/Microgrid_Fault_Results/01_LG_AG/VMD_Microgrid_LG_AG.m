clear all; close all; clc
load -ascii LG_AG_08.out
time = LG_AG_08(:,1);
Pr   = LG_AG_08(:,5) * 1000000;

[imf, res] = vmd(Pr, 'NumIMFs', 8);

tiledlayout('flow')
for i = 1:8
    nexttile
    plot(time, imf(:,i))
    ylabel(['IMF' num2str(i)])
    xlabel('Time (s)')
    title(['LG-AG  IMF' num2str(i)])
    grid on
end

% Save Excel + PNG  (these lines were missing from professor's original)
IMF_T = array2table([time, Pr, imf], ...
    'VariableNames', {'Time_s','P13p_kW','IMF1','IMF2','IMF3','IMF4','IMF5','IMF6','IMF7','IMF8'});
writetable(IMF_T, 'VMD_LG_AG.xlsx');
exportgraphics(gcf, 'VMD_LG_AG_IMFs.png', 'Resolution', 150);
fprintf('Done — VMD_LG_AG.xlsx and VMD_LG_AG_IMFs.png saved.\n');
