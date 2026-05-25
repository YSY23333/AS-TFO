function [outimg,cnum,thres]=Get_MFL_thres(img,max_LF_num,R_LF)
% Using iteration method to find the threshold for binarizing filtered
% MFL images and do binarization.
% This code includes the functions to:
% 1. Calculate the threshold for a filtered MFL image, and binarize it
%
% Inputs:
% [1] img:         Input MFL images  .
% [2] max_LF_num: Maximum number of LF in one image (recommended value 2).
% [3] R_Lf: Num of contineous changing threshold for judging as a LF(recommended value 0.08).
% Outputs:
% [1] outimg: Binarized MFL image.
% [2] cnum: Number of connecting area for each threshold.
% [3] thres: Binarization threshold.
if ~isa(img,'double')%if input image is not in type 'double' ,transfer it to 'double' 
    img=double(img); 
end
    N=250;
    step=1/N;    
    R_LF=round(N*R_LF);
%     pv=sort(img(:),'descend');%get the maximum and minimum grayscale value of input image
%     pmax=pv(1);
%     pmin=pv(end);       
    cnum=zeros(1,N);%initialize the matrix for storing num of connecting area
    thres_rg=linspace(0,1,N);%set the range of threshold iteration
    
    for i=1:N%get the num of connecting area for each threshold
        img2=img>thres_rg(i);
        cimg=bwlabel(img2);
        cnum(i)=max(cimg(:));
    end    
%     %通过统计cnum中连通区域数的频次来确定最大检测数量
%     aa=tabulate(cnum(:));
%     a=find(aa(:,2)>=R_LF);
%     max_LF_num=max(aa(max(a),1));
    
    thres=max(thres_rg);%default threshold is set as maximum grayscale value (output all black),阈值默认设为最大灰度值（图像全黑）
    
    for i=1:max_LF_num% find the threshold corresponding to output image with maximum num of connecting area but less than dmax
        g=find(cnum==i);
        %找到对应的最大的RF个连续变化阈值
        %算法改进
        w=find(diff(g)==1);
        
        if length(g)>R_LF&&length(w)>=R_LF-1%有至少R个连续变化的阈值对应该数量的连通区域
            thres=thres_rg(g(w(ceil(length(w)/2))+1));%设定阈值为保持该数量连通区域的中位数,且必须处在连续变化阈值中（使缺陷部分最大化）
        end
    end
    outimg=img>thres;

end
