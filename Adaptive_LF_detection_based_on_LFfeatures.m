function [dataInter,deno_img_all,bina_img_all] = Adaptive_LF_detection_based_on_LFfeatures(raw_data,wid,smooth_span,gamma,alpha,max_LF_num,R_LF)%函数声明
% ERPHM LAB Codes
% Using iteration method to find the threshold for binarizing filtered
% MFL images and do binarization.
% This code includes the functions to:
% 1. inspection of LFs on multi-channel MFL data under normal and distorted
% noise conditino
% Inputs:
% [1] raw_data: Input raw MFL images  
% [2] wid: Width of image segmentati
% on.
% [3] smooth_span: Length of moving average filter .
% [4] gamma: Power law transformation parameter.
% [5] alpha: Regional proposal parameter for reference magnitude
% [6] max_LF_num: Maximum number of LF in one image (recommended value 2).
% [7] R_LF: Num of contineous changing threshold for judging as a LF(recommended value 0.08).
% Outputs:
% [1] dataInter: Preprocessed MFL image.
% [2] deno_img_all: Denoised image for the all raw data input.
% [3] bina_img_all: Binarized image for the all raw data input.
data2=raw_data';
N=ceil(size(data2,2)/wid);%某个数据条能裁出多少目标大小的图
dataDetrend = NDTdetrend(data2,smooth_span,'movmean'); %去趋势
dataInter = NDTinter(dataDetrend,200);%对去趋势后的数据进行插值
%初始化矩阵：
deno_img_all=zeros(size(dataInter));%两个大小和dataInter相同的零矩阵
bina_img_all=zeros(size(dataInter));
%Anti_noise process:
msum=0;%用于累加每个子图像去噪后的均值
for p=1:N %从1循环到n
    if p<N
        seg=1+wid*(p-1):wid*p;
    else
        seg=size(dataInter,2)-wid+1:size(dataInter,2);%
    end
    input = dataInter(:,seg);
    input = single(input);
    
    %[~,~,deno_img] = deno_mfl_pyramid(input,gamma,3);
    [~,~,deno_img] = aswtpf_mfl_pyramid(input,gamma,3,0.2,1,250);%调参在这一行
    msum = msum+mean(deno_img(:));
    % 确保 deno_img 和 deno_img_all 的大小一致
if ~isequal(size(deno_img), size(deno_img_all(:,seg)))
    deno_img = imresize(deno_img, size(deno_img_all(:,seg)));  % 调整 deno_img 的大小
end

% 执行赋值操作
deno_img_all(:,seg) = deno_img;
    save(['img_deno\',num2str(p),'.mat'],'deno_img')
    deno_img=rescale(deno_img,0,1);
    save(['img_deno\',num2str(p),'.jpg'],'deno_img')

end

%Adaptive binarization process
ref_mag = msum/N;%calculate the reference magnitude
for i = 1:N
    if i<N
        seg=1+wid*(i-1):wid*i;
    else
        seg=size(dataInter,2)-wid+1:size(dataInter,2);%
    end 
    
    img = load(['img_deno/',num2str(i),'.mat']);%
    deno_img = img.deno_img;    
    if ref_mag*alpha<max(deno_img(:))
        deno_img=rescale(deno_img,0,1);
        [bina_img,~,~] = Get_MFL_thres(deno_img,max_LF_num,R_LF);
    else
        bina_img=zeros(size(deno_img));
    end    
    
    bina_img_all(:,seg)=bina_img;
    
    save(['img_bina\',num2str(i),'.jpg'],'bina_img')    
end

end


function y = NDTinter(x,nY_extend)
% Interpolation for data by sphine method
% nY_extend: output data size

[sz1,sz2] = size(x);
y = zeros(nY_extend,sz2);

for t = 1:sz2
    y(:,t) = interp1(1:sz1,x(:,t),linspace(1,sz1,nY_extend),'spline')';
end

end

function dataout = NDTdetrend(data,span,method)
    % REF: ./Reference/MFLImage_edge,m
    % 去趋势项
    % span, method: 求趋势线的参数和方法

    trend = zeros(size(data));
    nY = size(data,1);
    for i = 1:nY
        trend(i,:) = smoothdata(data(i,:),method,span);
    end
    dataout = data - trend;

end
