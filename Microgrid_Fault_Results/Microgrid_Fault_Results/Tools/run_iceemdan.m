clc
clear
fs=4;
Ts=1/fs;
STA=1;

% 导入风电场数据
X = xlsread('30MW.xlsx');
X = X(32065:34944,end);  % 选取3月份数据，最后一列要是预测值
L=length(X);
t=(0:L-1)*Ts;

% ICEEMDAN分解参数
Nstd = 0.2;     % 噪声标准差
NR = 500;       % 实现次数
MaxIter = 5000; % 最大筛选迭代次数
SNRFlag = 1;    % SNR标志：1表示每阶段SNR递增，2表示所有阶段SNR相同

% 执行ICEEMDAN分解
[u, its] = iceemdan(X', Nstd, NR, MaxIter, SNRFlag);

% 将IMF分量保存为Excel文件
xlswrite('iceemdan_imf_data.xlsx', u');

figure(1);
imfn=u;
n=size(imfn,1);
subplot(n+1,1,1);
plot(t,X);
ylabel('原始信号','fontsize',12,'fontname','宋体');

for n1=1:n
    subplot(n+1,1,n1+1);
    plot(t,u(n1,:));
    ylabel(['IMF' int2str(n1)]);
end
xlabel('时间\itt/h','fontsize',12,'fontname','宋体');

K = size(u,1);
figure
for i = 1:K
    Hy(i,:)= abs(hilbert(u(i,:)));
    subplot(K,1,i);
    plot(t,u(i,:),'k',t,Hy(i,:),'r');
    xlabel('样点'); ylabel('幅值')
    grid; legend('信号','包络');
end
title('信号和包络');
set(gcf,'color','w');

% 画包络谱
figure('Name','包络谱','Color','white');
nfft=fix(L/2);
for i = 1:K
    Hy(i,:)= abs(hilbert(u(i,:)));
    p=abs(fft(Hy(i,:)));
    p = p/length(p)*2;
    p = p(1: fix(length(p)/2));
    subplot(K,1,i);
    plot((0:nfft-1)/nfft*fs/2,p)
    xlim([0.01 0.14])
    if i ==1
        title('包络谱'); xlabel('频率'); ylabel('幅值')
    else
        xlabel('频率'); ylabel('幅值')
    end
end
set(gcf,'color','w');

% 频谱图
figure('Name','频谱图','Color','white');
for i = 1:K
    p=abs(fft(u(i,:)));
    subplot(K,1,i);
    plot((0:L-1)*fs/L,p)
    xlim([0 fs/2])
    if i ==1
        title('频谱图'); xlabel('频率'); ylabel(['IMF' int2str(i)]);
    else
        xlabel('频率'); ylabel(['IMF' int2str(i)]);
    end
end
set(gcf,'color','w');

% 显示分解信息
fprintf('ICEEMDAN分解完成\n');
fprintf('分解得到 %d 个IMF分量\n', size(u,1));
fprintf('噪声标准差: %.2f\n', Nstd);
fprintf('实现次数: %d\n', NR);
fprintf('最大迭代次数: %d\n', MaxIter);
fprintf('SNR标志: %d\n', SNRFlag);
