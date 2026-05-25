%A demonastration of LF enhancement + 2 stage adaptive threshold
%binarization threshold LF inspection method
% 2022-08-18 Created by Feiyang Pan and Zhiliang Liu
% If you have any problems, feel free to contact Zhiliang_Liu@uestc.edu.cn
%clear;
close all;
tic;
%profile on -memory;
da=load(['data\213_1.mat']);%读取对应数据矩阵
%da=load(['downsampled_data.mat']);%读取对应数据矩阵
% da0=load(['data\3_112.mat']);%读取对应数据矩阵
% da1=load(['data\3_113_1.mat']);%读取对应数据矩阵
%raw_data=da.downsampled_data;
raw_data=da.data;
raw_data0=da.data;


% raw_data1=da1.data;

smooth_span=15;
gamma=2;
alpha=7;
max_LF_num=2;
wid=200;
R_LF=0.08;%0~1



%[dataInter,deno_img_all,bina_img_all]=LF_detection_based_on_LFfeatures_variant(raw_data,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
 %[dataInter0,dataDetrend,deno_img_all0,bina_img_all0]=LF_detection_based_on_LFfeatures(raw_data0,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
[dataInter,dataDetrend,deno_img_all1]=Adaptive_LF_detection_based_on_LFfeatures(raw_data,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
%%\
%[dataInter,dataDetrend,deno_img_all1,bina_img_all1]=LF_detection_based_on_LFfeatures(raw_data,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
%%
time=toc;
%profile off;
%profile viewer;
fprintf('Total preprocessing time: %.4f seconds\n', time);
%% 绘制结果
f1=subplot(4,1,1);
plot(raw_data);axis tight
axis on;
%ylim([-0.08 0.08]);
 xlim([750 1050]);
% set(gca, 'Fontname', 'Times New Roman', 'Fontsize', 16,'linewidth',2.5,'XTick',(0:200:1200),'FontWeight','bold');
% set(gcf, 'position', [0 0 1000 180],'color','white');
xlabel('Samples','FontWeight','bold');
ylabel('Voltages (V)','FontWeight','bold');
f2=subplot(4,1,2);
plot(dataDetrend');axis tight
axis on;
%ylim([-0.08 0.08]);
 xlim([600 1000]);
% set(gca, 'Fontname', 'Times New Roman', 'Fontsize', 16,'linewidth',2.5,'XTick',(0:200:1200),'FontWeight','bold');
% set(gcf, 'position', [0 0 1000 180],'color','white');
xlabel('Samples','FontWeight','bold');
ylabel('Voltages (V)','FontWeight','bold');

f3=subplot(4,1,3);
imagesc(dataInter)
axis tight;
colormap(f3,'gray');
axis on;
ylim([0 200]);
 xlim([700 1000]);
% set(gca, 'Fontname', 'Times New Roman', 'Fontsize', 16,'linewidth',2.5,'XTick',(0:200:1200),'FontWeight','bold');
% set(gcf, 'position', [0 0 1000 180],'color','white');
xlabel('Samples','FontWeight','bold');
set(gca, 'YDir', 'normal');
ylabel('Channels','FontWeight','bold');

f4=subplot(4,1,4);
imagesc(deno_img_all1)
axis tight;
colormap(f4,'gray');
axis on;
%ylim([-0.08 0.08]);
 xlim([0 350]);
% set(gca, 'Fontname', 'Times New Roman', 'Fontsize', 16,'linewidth',2.5,'XTick',(0:200:1200),'FontWeight','bold');
% set(gcf, 'position', [0 0 1000 180],'color','white');
xlabel('Samples','FontWeight','bold');
set(gca, 'YDir', 'normal');
ylabel('Channels','FontWeight','bold');
start_col = 870;  % 起始列
end_col = 920;   % 结束列

% 提取指定列范围的数据
data_sub = dataInter(:, start_col:end_col);

% 创建 x 和 y 数据
x = 1:size(data_sub, 1);  % 假设 x 是行数
y = start_col:end_col;    % y 是列范围

% 创建网格
[X, Y] = meshgrid(y, x);

% 绘制三维曲面图
figure;
surf(X, Y, data_sub);
colormap('parula');  % 更改为 cool 映射，可以换成其他如 'jet', 'hot', 'parula' 等
xlabel('Axial (Time)');
ylabel('Circumstantial (Channel)');
zlabel('MFL signal');
title('MFL Spaial Characteristic');
