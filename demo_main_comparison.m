%A demonastration of LF enhancement + 2 stage adaptive threshold
%binarization threshold LF inspection method
% 2022-08-18 Created by Feiyang Pan and Zhiliang Liu
% If you have any problems, feel free to contact Zhiliang_Liu@uestc.edu.cn
close all;
da=load(['test-ghy\s1d1a90-1.mat']);%读取对应数据矩阵
%da=load(['downsampled_data.mat']);%读取对应数据矩阵
% da0=load(['data\3_112.mat']);%读取对应数据矩阵
% da1=load(['data\3_113_1.mat']);%读取对应数据矩阵
%raw_data=da.downsampled_data;
raw_data=da.data;
% raw_data0=da0.data;

% raw_data1=da1.data;

smooth_span=15;
gamma=2;
alpha=7;
max_LF_num=2;
wid=200;
R_LF=0.08;%0~1

[dataInter,deno_img_all,bina_img_all]=LF_detection_based_on_LFfeatures(raw_data,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
% [dataInter0,deno_img_all0,bina_img_all0]=LF_detection_based_on_LFfeatures(raw_data0,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
% [dataInter1,deno_img_all1,bina_img_all1]=LF_detection_based_on_LFfeatures(raw_data1,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
%%
L=size(dataInter,2);
disp_span=round(0.6*L):round(0.7*L);
figure()
subplot(3,1,1)
imshow(dataInter(:,disp_span),[])
% 保存第一个图像为 BMP 文件
image_to_save = dataInter(:, disp_span);          % 提取需要保存的图像
imwrite(mat2gray(image_to_save), 'fast_1.bmp', 'bmp');  % 将图像保存为 BMP
subplot(3,1,2)
imshow(deno_img_all(:,disp_span),[])
subplot(3,1,3)
imshow(bina_img_all(:,disp_span))

[dataInter,deno_img_all,bina_img_all]=LF_detection_based_on_LFfeatures_variant(raw_data,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
% [dataInter0,deno_img_all0,bina_img_all0]=LF_detection_based_on_LFfeatures(raw_data0,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
% [dataInter1,deno_img_all1,bina_img_all1]=LF_detection_based_on_LFfeatures(raw_data1,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
%%
L=size(dataInter,2);
disp_span=round(0.6*L):round(0.7*L);
figure()
subplot(3,1,1)
imshow(dataInter(:,disp_span),[])
subplot(3,1,2)
imshow(deno_img_all(:,disp_span),[])
subplot(3,1,3)
imshow(bina_img_all(:,disp_span))
%[dataInter,deno_img_all,bina_img_all]=Copy_2_of_LF_detection_based_on_LFfeatures(raw_data,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
% [dataInter0,deno_img_all0,bina_img_all0]=LF_detection_based_on_LFfeatures(raw_data0,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
[dataInter1,deno_img_all1,bina_img_all1]=LF_detection_based_on_LFfeatures(raw_data1,wid,smooth_span,gamma,alpha,max_LF_num,R_LF);%do_inspection
%%
L=size(dataInter,2);
disp_span=round(0.6*L):round(0.7*L);
figure()
subplot(3,1,1)
imshow(dataInter(:,disp_span),[])
subplot(3,1,2)
imshow(deno_img_all(:,disp_span),[])
subplot(3,1,3)
imshow(bina_img_all(:,disp_span))
% L=size(dataInter,2);
% disp_span=round(0.6*L):round(0.7*L);
% figure();
% subplot(3,1,1);
% imshow(dataInter0(:, disp_span), []);
% subplot(3,1,2);
% imshow(deno_img_all0(:, disp_span), []);
% subplot(3,1,3);
% imshow(bina_img_all0(:, disp_span), []);
% 
% L=size(dataInter,2);
% disp_span=round(0.6*L):round(0.7*L);
% figure();
% subplot(3,1,1);
% imshow(dataInter1(:, disp_span), []);
% subplot(3,1,2);
% imshow(deno_img_all1(:, disp_span), []);
% subplot(3,1,3);
% imshow(bina_img_all1(:, disp_span), []);
