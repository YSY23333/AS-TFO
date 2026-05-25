function [conv_img,enhance_img,en_img]=deno_mfl(img,gamma)
% ERPHM LAB Codes
% 2022-8-18 Created by Feiyang Pan and Zhiliang Liu
% If you have any problems, feel free to contact Zhiliang_Liu@uestc.edu.cn
%
% Using LF enhancement method to increase the SNR of MFL image
% This code includes the functions to:
% 1. Get the denoised MFL image with normal or distorted noise condition
%
% Inputs:
% [1] img: Input segmented MFL image  .
% [2] gamma: power law transformation parameter.
% Outputs:
% [1] conv_img: MFL image after template matching.
% [2] enhance_img: Result after power law transformation.
% [3] en_img: Result after taking envelope (denoised image).
%%基于LF特征的去噪方法
conv_k=5;%卷积核大小
Lk=conv_k;
mg1=[-ones(Lk,(Lk-1)/2),zeros(Lk,1),ones(Lk,(Lk-1)/2)];% 卷积核——必须是方阵且为奇数行/列
oimg=double(img);
conv_img=conv2(oimg,mg1,'same');
%去掉边界效应
conv_img(:,1:4)=repmat(conv_img(:,5),1,4);
conv_img(:,end-3:end)=repmat(conv_img(:,end-4),1,4);
conv_img=abs(conv_img);


enhance_img=conv_img;
enhance_img=enhance_img.^gamma;
%构造消弱龙格效应的模板
% m_itp=zeros(size(outimg));
% m_itp(100,:)=max(outimg(:));
load runge


[row,col]=size(enhance_img);
en_col=enhance_img';
% en_col=repmat(en_col,3,1);
en_col=[runge';en_col;runge'];

% 
% figure 
% plot(en_col(:,93))
[up2,~]=envelope(en_col,1,'peaks');
% figure 
% plot(up2(:,93))
en_img=up2(col+1:2*col,:);
en_img(en_img<0)=0;
en_img=en_img';
% en_img=abs(en_img');


end

