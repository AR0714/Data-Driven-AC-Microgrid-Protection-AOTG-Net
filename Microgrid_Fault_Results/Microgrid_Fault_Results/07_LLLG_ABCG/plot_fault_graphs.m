%% plot_fault_graphs.m  — corrected: sequence components from raw 3-phase signals
%  NO Signal Processing Toolbox required (uses custom FFT-based Hilbert)
clear; clc; close all;

baseName   = 'LLLG_ABCG';        % <-- CHANGE per fault folder
faultLabel = 'LLLG-ABCG Fault';  % <-- CHANGE (use hyphens, not underscores)

%% 1. Read .inf and .out files
infFiles = dir([baseName '*.inf']);
if isempty(infFiles)
    error('No .inf file found matching: %s*.inf', baseName);
end
infText = fileread(infFiles(1).name);
names   = regexp(infText,'Desc="([^"]*)"','tokens'); names=[names{:}];

outFiles = dir([baseName '_*.out']);
if isempty(outFiles)
    error('No .out files found matching: %s_*.out', baseName);
end
[~,ord] = sort({outFiles.name}); outFiles = outFiles(ord);
time=[]; data=[];
for k = 1:numel(outFiles)
    M = readmatrix(outFiles(k).name,'FileType','text');
    if isempty(time)
        time = M(:,1); data = M(:,2:end);
    else
        data = [data, M(:,2:end)];
    end
end
n     = min(numel(names), size(data,2));
names = names(1:n); data = data(:,1:n);
cn    = matlab.lang.makeUniqueStrings(matlab.lang.makeValidName(names));
T     = array2table([time data],'VariableNames',[{'time'} cn]);
writetable(T,[baseName '.csv']);
save([baseName '.mat'],'T');

%% 2. Compute CORRECT sequence components from raw 3-phase signals
%    (uses myHilbert — no Signal Processing Toolbox needed)
[i14p, i14n, i14z] = seqEnv(T.i14a, T.i14b, T.i14c);
[E13p, E13n, E13z] = seqEnv(T.E13a, T.E13b, T.E13c);
P13p = E13p .* i14p;
P13n = E13n .* i14n;
P13z = E13z .* i14z;

%% 3. Auto-detect fault window
xwin = autoWindow(T.time, i14p);

%% 4. Plot and save 5 figures
plotSeq(T.time, {P13p, P13n, P13z}, {'P13p','P13n','P13z'}, 'Power (kW)', ...
    ['Sequence components of power at fault point for ' faultLabel], xwin, baseName);

plotSeq(T.time, {i14p, i14n, i14z}, {'i14p','i14n','i14z'}, 'Current (kA)', ...
    ['Current sequence components at fault point for ' faultLabel], xwin, baseName);

plotSeq(T.time, {E13p, E13n, E13z}, {'E13p','E13n','E13z'}, 'Voltage (kV)', ...
    ['Voltage sequence components at fault point for ' faultLabel], xwin, baseName);

styledPlot(T, {'i14a','i14b','i14c'}, 'Current (kA)', ...
    ['Three-phase currents (i14) at fault point for ' faultLabel], xwin, baseName);

styledPlot(T, {'E13a','E13b','E13c'}, 'Voltage (kV)', ...
    ['Three-phase voltages (E13) at fault point for ' faultLabel], xwin, baseName);

fprintf('Done: 5 graphs saved for %s\n', baseName);

%% ===================== LOCAL FUNCTIONS =====================

function y = myHilbert(x)
%MYHILBERT  FFT-based analytic signal (replaces Signal Processing Toolbox hilbert)
    x = double(x(:));
    N = length(x);
    X = fft(x);
    h = zeros(N,1);
    h(1) = 1;
    if mod(N,2) == 0
        h(N/2+1) = 1;
        h(2:N/2) = 2;
    else
        h(2:(N+1)/2) = 2;
    end
    y = ifft(X .* h);
end

function [Sp, Sn, Sz] = seqEnv(Sa, Sb, Sc)
%SEQENV  Compute positive/negative/zero sequence envelopes via Fortescue
    a_op = exp(1j*2*pi/3);
    Sha  = myHilbert(Sa);
    Shb  = myHilbert(Sb);
    Shc  = myHilbert(Sc);
    S1   = (Sha + a_op    .* Shb + a_op^2 .* Shc) / 3;  % positive
    S2   = (Sha + a_op^2  .* Shb + a_op   .* Shc) / 3;  % negative
    S0   = (Sha + Shb + Shc) / 3;                         % zero
    Sp   = abs(S1);
    Sn   = abs(S2);
    Sz   = abs(S0);
end

function xwin = autoWindow(t, sig)
%AUTOWINDOW  Return [t_start t_end] centred on the largest transient
    thr  = mean(sig) + 2*std(sig);
    idx  = find(sig > thr);
    if isempty(idx)
        xwin = [t(1) t(end)];
        return
    end
    pad  = (t(end)-t(1)) * 0.10;
    xwin = [max(t(1), t(idx(1))-pad), min(t(end), t(idx(end))+pad)];
end

function plotSeq(t, sigs, lbls, ylab, ttl, xwin, base)
%PLOTSEQ  Three-trace sequence component figure
    colors = {'b','r','g'};
    fig = figure('Visible','off','Units','inches','Position',[0 0 10 5]);
    hold on; grid on; box on;
    for k = 1:3
        plot(t, sigs{k}, 'Color',colors{k}, 'LineWidth',1.4, ...
             'DisplayName',lbls{k});
    end
    legend('Location','best','FontSize',9);
    xlabel('Time (s)','FontSize',11);
    ylabel(ylab,'FontSize',11);
    title(ttl,'FontSize',12,'Interpreter','none');
    xlim(xwin);
    fname = fullfile(pwd, sprintf('%s_seq_%s', base, lbls{1}(1:min(4,end))));
    exportgraphics(fig, [fname '.png'], 'Resolution',300);
    savefig(fig, [fname '.fig']);
    close(fig);
    fprintf('  Saved: %s.png\n', fname);
end

function styledPlot(T, cols, ylab, ttl, xwin, base)
%STYLEDPLOT  Three-phase raw-signal figure
    colors = {'b','r','g'};
    lsys   = {'-','--',':'};
    fig = figure('Visible','off','Units','inches','Position',[0 0 10 5]);
    hold on; grid on; box on;
    for k = 1:numel(cols)
        if ismember(cols{k}, T.Properties.VariableNames)
            plot(T.time, T.(cols{k}), 'Color',colors{k}, ...
                 'LineStyle',lsys{k}, 'LineWidth',1.4, ...
                 'DisplayName',cols{k});
        else
            warning('Column not found: %s', cols{k});
        end
    end
    legend('Location','best','FontSize',9);
    xlabel('Time (s)','FontSize',11);
    ylabel(ylab,'FontSize',11);
    title(ttl,'FontSize',12,'Interpreter','none');
    xlim(xwin);
    fname = fullfile(pwd, sprintf('%s_3ph_%s', base, cols{1}(1:min(4,end))));
    exportgraphics(fig, [fname '.png'], 'Resolution',300);
    savefig(fig, [fname '.fig']);
    close(fig);
    fprintf('  Saved: %s.png\n', fname);
end