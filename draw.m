conv_k=9;
Lk=conv_k;
mg1=[-ones(Lk,(Lk-1)/2),zeros(Lk,1),ones(Lk,(Lk-1)/2)];% 卷积核——必须是方阵且为奇数行/列
%%
%画出典型缺陷的图
img_dmg=imread('imgset-no/5.jpg');
subplot 132
imshow(img_dmg)
xlabel('Displacement/Sample','FontName','Times New Roman','FontSize',16)
ylabel('Channel','FontName','Times New Roman','FontSize',16)
hold on
plot(1:200,93*ones(1,200),'--','Color','b','LineWidth',1)
hold on
plot(161*ones(1,200),1:200,'--','Color','r','LineWidth',1)
%title('Typical broken wire','FontName','Times New Roman','FontSize',16)
subplot 131
plot(1:200,img_dmg(93,:),'Color','b')
% ylim([0 255])
xlabel('Sample index','FontName','Times New Roman','FontSize',16)
ylabel('Pixel value','FontName','Times New Roman','FontSize',16)
subplot 133
plot(1:200,img_dmg(:,161),'Color','r')
% ylim([0 255])
xlabel('Channel index','FontName','Times New Roman','FontSize',16)
ylabel('Pixel value','FontName','Times New Roman','FontSize',16)
%%
%画出典型的噪声失真
img_dmg=imread('imgset-no/105.jpg');%587
subplot 132
imshow(img_dmg)
xlabel('Displacement/Sample','FontName','Times New Roman','FontSize',14)
ylabel('Channel','FontName','Times New Roman','FontSize',14)
hold on
plot(1:200,70*ones(1,200),'--','Color','r','LineWidth',1)
hold on
plot(57*ones(1,200),1:200,'--','Color','r','LineWidth',1)%176
%title('Typical distorted noise','FontName','Times New Roman','FontSize',14)
subplot 131
plot(1:200,img_dmg(70,:))
% ylim([0 255])
xlabel('Sample index','FontName','Times New Roman','FontSize',14)
ylabel('Grayscale value','FontName','Times New Roman','FontSize',14)
%title('Distorted strand noise','FontName','Times New Roman','FontSize',14)
subplot 133
plot(1:200,img_dmg(:,57))
% ylim([0 255])
xlabel('Channel index','FontName','Times New Roman','FontSize',14)
ylabel('Grayscale value','FontName','Times New Roman','FontSize',14)
% title('Distorted shaking noise','FontName','Times New Roman','FontSize',14)
%%
%典型噪声图
img_str=imread('imgset-no/55.jpg');
img_sk=imread('imgset-no/3941.jpg');%555
%股波
subplot 221
imshow(img_str)
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('Channel','FontName','Times New Roman','FontSize',12)
hold on
plot(1:200,150*ones(1,200),'--','Color','r','LineWidth',1)
% title('Typical strand noise','FontName','Times New Roman','FontSize',14)
subplot 222
plot(1:200,img_str(150,:),'Color','b')
% ylim([0 255])
xlabel('Sample index','FontName','Times New Roman','FontSize',12)
ylabel('Pixel value','FontName','Times New Roman','FontSize',12)
%抖动
subplot 223
imshow(img_sk)
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('Channel','FontName','Times New Roman','FontSize',12)
hold on
plot(48*ones(1,200),1:200,'--','Color','r','LineWidth',1)%76
% title('Typical shaking noise','FontName','Times New Roman','FontSize',14)
subplot 224
plot(1:200,img_sk(:,48),'Color','r')
ylim([100 180])
xlabel('Channel index','FontName','Times New Roman','FontSize',12)
ylabel('Pixel value','FontName','Times New Roman','FontSize',12)
%%
%滤波器模板展示
img=imread('imgset-no\49.jpg');
subplot 221
imshow(img(100:140,80:130))
axis off

% colormap(parula)
colorbar


subplot 222
mesh(img(100:140,70:140))
axis on

% colormap(parula)
colorbar
subplot 223
imshow(mg1,[])
colorbar


subplot 224
mesh(mg1)

% xlim([-20,20])
% ylim([-20,20])
axis on
% colormap(gray)
colorbar

%%
%滤波器滤波效果展示
img=imread('imgset-no\136.jpg');%136

oimg=double(img);

mimg=oimg;
mmax=max(mimg(:));
mmin=min(mimg(:));
mm=(mmax+mmin)/2;
mimg=mimg-mm;

convimg=conv2(mimg,mg1,'same');
outimg=convimg;
outimg(convimg<0)=-convimg(convimg<0);

subplot 321
imshow(mimg,[])
%title('Image after value displacement')

% hold on
% plot(1:200,80*ones(1,200),'--','LineWidth',1,'Color','r')
subplot 322
mesh(mimg')
% % plot(1:200,mimg(80,:))

subplot 323
imshow(outimg,[])
%title('Filter output')

% hold on
% plot(1:200,80*ones(1,200),'--','LineWidth',1,'Color','r')
subplot 324
mesh(outimg')
% plot(1:200,convimg(80,:))
% 
subplot 325
imshow(outimg,[])
%title('Absolute value of filter output')

% hold on
% plot(1:200,80*ones(1,200),'--','LineWidth',1,'Color','r')
subplot 326
mesh(outimg)
% plot(1:200,outimg(80,:))
%%
%伽马变换原理图
x=0:255;
gamma=[1 1.5 2 5 10];
outy=zeros(5,256);
figure;
subplot 121
for i=1:5
    g=gamma(i);
    y=x.^g;
    y=rescale(y,0,255);
    outy(i,:)=y;
    
    plot(x,y,'LineWidth',1)
    xlabel('Input intensity ','FontName','Times New Roman','FontSize',16)
    ylabel('Output intensity','FontName','Times New Roman','FontSize',16)
    hold on
    
end
title('Gamma expansion','FontName','Times New Roman','FontSize',16)
xlim([0,255])
ylim([0,255])
legend('\gamma=1','\gamma=1.5','\gamma=2','\gamma=5','\gamma=10','FontSize',16)

subplot 122
imagesc([x;outy])
text(10,1,'Input intensity','Color','r','FontSize',16)
for i=1:5
    text(10,i+1,['Output, \gamma=',num2str(gamma(i))],'Color','r','FontName','Times New Roman','FontSize',16)
    
end
colorbar
title('Colorbar of input and output','FontName','Times New Roman','FontSize',16)
axis off
%%
%伽马变换效果图
img=imread('imgset-no\136.jpg');%136
[oimg,convimg,outimg,en_img]=deno_mfl(img);
convimg=rescale(convimg,0,255);
gimg=convimg;
gimg=rescale(gimg,0,255);
gimg=uint8(gimg);
subplot 241
imshow(gimg)
%title('Image after Gamma correction \gamma=1.3')

subplot 245
%gimg=rescale(gimg,0,255);
mesh(gimg)
axis off

%gamma=1.5
gimg=convimg.^1.3;
gimg=rescale(gimg,0,255);
gimg=uint8(gimg);
subplot 242
imshow(gimg)
%title('Image after Gamma correction \gamma=1.3')

subplot 246
%gimg=rescale(gimg,0,255);
mesh(gimg)
axis off

%gamma=2
subplot 243
gimg=convimg.^1.7;
gimg=rescale(gimg,0,255);
gimg=uint8(gimg);
imshow(gimg)
%title('Image after Gamma correction \gamma=1.7')

subplot 247
%gimg=rescale(gimg,0,255);
mesh(gimg)
axis off

%gamma=3
subplot 244
gimg=convimg.^2;
gimg=rescale(gimg,0,255);
gimg=uint8(gimg);
imshow(gimg)
%title('Image after Gamma correction \gamma=2')

subplot 248
%gimg=rescale(gimg,0,255);
mesh(gimg)
axis off
%%
%缺陷取包络
img=imread('imgset-no\5.jpg');
[oimg,convimg,outimg,en_img]=deno_mfl(img);
outimg=rescale(outimg,0,255);
en_img=rescale(en_img,0,255);

smp_y=92;

subplot 231
imshow(oimg,[])
%title('Original LF pattern')
hold on
plot(1:200,smp_y*ones(1,200),'--','LineWidth',1,'Color','r')

subplot 232
imshow(outimg,[])
hold on
plot(1:200,smp_y*ones(1,200),'--','LineWidth',1,'Color','r')
%title('Denoised LF pattern')
subplot 233
imshow(en_img,[])
hold on
plot(1:200,smp_y*ones(1,200),'--','LineWidth',1,'Color','r')
%title('Enveloped LF pattern')

subplot 234
plot(oimg(92,144:190),'LineWidth',1)
legend('Original LF','FontName','Times New Roman','FontSize',12)
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('Grayscale value','FontName','Times New Roman','FontSize',12)

subplot 235
plot(outimg(92,144:190),'LineWidth',1)
legend('Response pattern','FontName','Times New Roman','FontSize',12)
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('Grayscale value','FontName','Times New Roman','FontSize',12)

subplot 236
plot(en_img(92,144:190),'LineWidth',1)
hold on
plot(outimg(92,144:190),'--','LineWidth',0.5,'Color',[0 0.4470 0.7410])

legend('Enveloped LF','Response pattern','FontName','Times New Roman','FontSize',12)
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('Grayscale value','FontName','Times New Roman','FontSize',12)

%%
%画阈值层级
img=imread('imgset-no\1154.jpg');
[oimg,convimg,outimg,en_img]=deno_mfl(img);

en_img=en_img*255;
subplot 221
imshow(en_img,[])
title('Enveloped Image','FontName','Times New Roman','FontSize',18)
subplot 222
mesh(flipud(en_img),'FaceAlpha',1)
hold on

plz=255;
[x1,y1,z1]=meshgrid(0:10:200,0:10:200,plz-1);
mesh(x1,y1,z1)

hold on
plz=38;
[x1,y1,z1]=meshgrid(0:10:200,0:10:200,plz-1);
mesh(x1,y1,z1)

hold on
plz=79;
[x1,y1,z1]=meshgrid(0:10:200,0:10:200,plz-1);
mesh(x1,y1,z1)
title('Threshold levels','FontName','Times New Roman','FontSize',18)

% img=imread('imgset-no\1154.jpg');
% [oimg,mimg,outimg,en_img]=deno_mfl(img);


subplot 223
imshow(en_img,[])
title('Enveloped Image','FontName','Times New Roman','FontSize',18)
subplot 224
mesh(flipud(en_img),'FaceAlpha',1)
hold on

plz=255;
[x1,y1,z1]=meshgrid(0:10:200,0:10:200,plz-1);
mesh(x1,y1,z1)

hold on
plz=98;
[x1,y1,z1]=meshgrid(0:10:200,0:10:200,plz-1);
mesh(x1,y1,z1)
title('Threshold levels','FontName','Times New Roman','FontSize',18)
%%
%画方法流程图
img=imread('imgset-no/1154.jpg');%1154
img=double(img);
%img=rescale(img,0,255);
[oimg,convimg,outimg,en_img]=deno_mfl(img);

subplot 521
imshow(oimg,[])

subplot 522
mesh(flipud(oimg))


convimg=rescale(convimg,0,255);
subplot 523
imshow(convimg,[])

subplot 524
mesh(flipud(convimg))


outimg=rescale(outimg,0,255);
subplot 525
imshow(outimg,[])

subplot 526
mesh(flipud(outimg))



subplot 527
imshow(en_img,[])

subplot (5,2,8)
mesh(flipud(en_img))



% imwrite(en_img,'tmp.jpg');
% en_img=imread('tmp.jpg');

en_img=rescale(en_img,0,1);

[binimg,~,~]=Get_MFL_thres(en_img,2,20);
subplot 529
imshow(binimg,[])
subplot (5,2,10)
mesh(flipud(binimg))

%%
%信噪比变化柱状图
osnr=20*log10(64.2/49);
csnr=20*log10(3873.6/2193.29);
gmsnr=20*log10(1.51/0.481);
envsnr=20*log10(80.4/25.3);

x=1:4;
snr=[osnr,csnr,gmsnr,envsnr];
h=bar(x,snr,0.5,'b');       %画出两个直方图，宽度0.7，可调
set(gca, 'YGrid', 'on');
set(gca,'XTickLabel',{'Input','Filtered','Enhanced','Enveloped'},'FontSize',14,'FontName','Times New Roman'); %修改横坐标名称、字体
ylim([0,12]);      %y轴刻度
%修改x,y轴标签，中英文字体分开
ylabel('\fontname{Times New Roman}\fontsize{14}SNR');
xlabel('\fontname{Times New Roman}\fontsize{14}Denoising stage'); 
%修改图例，中英文字体分开

set(gca,'xtick',1:4);   %x轴刻度
Y_1=roundn(snr,-2);   %调整y轴数字的精度，保留小数点后几位
%在柱状图上标数字（百度找的，哈哈哈，出处忘了，sorry），距离可调
for i = 1:length(x)
    text(x(i),Y_1(i),num2str(Y_1(i)),'HorizontalAlignment','center','VerticalAlignment','bottom','FontSize',14,'FontName','Times New Roman');
end
hold on

plot(x,snr,'-*','LineWidth',2,'Color','r','MarkerSize',14)
legend('SNR for denoising method in different stages','SNR increment','FontName','Times New Roman', 'FontSize',14);

snr_add=[diff(snr(1:3)),0.101];
% Y_2=diff(Y_1);
Y_2=roundn(Y_1,-2);
for i = 1:length(x)-1
    
    text(0.5*(x(i)+x(i+1)),0.5*(Y_2(i)+Y_2(i+1)),num2str(roundn(snr_add(i),-2)),'HorizontalAlignment','center','VerticalAlignment','bottom','FontSize',14,'FontName','Times New Roman','Color','r');
    
end


%%
%画连通区域随阈值变换的图
figure()
subplot 211
img=imread('imgset-no\1154.jpg');
[~,~,~,en_img]=deno_mfl(img);
[~,cnum,~]=Get_MFL_thres(en_img,3,20);

plot(0:255,cnum,'LineWidth',1,'Color','k')
hold on
x1=find(cnum==1);
plot(82:254,ones(1,length(82:254)),'LineWidth',2,'Color','b')
hold on
x2=find(cnum==2);
plot(38:81,2*ones(1,length(38:81)),'LineWidth',2,'Color','r')
xlabel('Binarization threshold','FontName','Times New Roman','FontSize',12)
ylabel('Number of connected area','FontName','Times New Roman','FontSize',12)
legend('Noise displayed','1 LF','2 LF - Correct','FontName','Times New Roman','FontSize',12)
axis tight

subplot 212
img=imread('imgset-no\32.jpg');
[~,~,~,en_img]=deno_mfl(img);
 [~,cnum,~]=Get_MFL_thres(en_img,3,15);

plot(0:255,cnum,'LineWidth',1,'Color','k')
hold on
plot(100:254,ones(1,length(100:254)),'LineWidth',2,'Color','r')
legend('False pattern','1 LF - Correct','FontName','Times New Roman','FontSize',12)
xlabel('Binarization threshold','FontName','Times New Roman','FontSize',12)
ylabel('Number of connected area','FontName','Times New Roman','FontSize',12)
axis tight

figure()
subplot 211
img=imread('imgset-no\1154.jpg');
[~,~,~,en_img]=deno_mfl(img);
imshow(en_img,[])
subplot 212
img=imread('imgset-no\32.jpg');
[~,~,~,en_img]=deno_mfl(img);
imshow(en_img,[])

%%
%画性能对比图
figure()
cmpimg=[305 126 136 105];

for i=1:4
    img=imread(['imgset-no\',num2str(cmpimg(i)),'.jpg']);
    
    %en_img1=imread(['imgset-t1\',num2str(cmpimg(i)),'.jpg']);
    [~,~,~,en_img2]=deno_mfl(img);
    %en_img2=imread(['imgset-tpfy2\',num2str(cmpimg(i)),'.jpg']);
    %en_img1=double(en_img1);
  
    %恒定阈值
    %binimg1_ct=en_img1>100;
    binimg1=en_img2*255>100;
    %Canny边缘检测
    binimg2=edge(en_img2,'Canny',[]);
    %mapped binary data
    binimg3=sum(binimg1,1);
    
    %en_img1=en_img1/255;
    %[binimg1,~,~]=Get_MFL_thres(en_img1,3,20);
    [binimg4,~,~]=Get_MFL_thres(en_img2,3,20);
%     subplot(4,2,2*(i-1)+1)
%     imshow(en_img1,[])
    subplot(4,4,4*(i-1)+1)
    imshow(binimg1)
    subplot(4,4,4*(i-1)+2)
    imshow(binimg2)
%     subplot(4,2,2*(i-1)+2)
%     imshow(en_img2,[])
    subplot(4,4,4*(i-1)+3)
    plot(1:200,binimg3,'Color','k')
    subplot(4,4,4*(i-1)+4)
    imshow(binimg4)
    
end
%画信噪比
% figure()
% snr=[20*log10(213/30),20*log10(255/4);
%     20*log10(131/40),20*log10(92.6/6);
%     20*log10(239/224),20*log10(255/86);
%     20*log10(154/123),20*log10(187.3/108)];
% 
% y=2:2:8;
% t=0:0:0;
% b=barh(y,flipud(snr),0.6);       %画出两个直方图，宽度0.7，可调
% set(b,'edgecolor','none');
% set(gca,'ytick',t); %这两句话可以去掉y轴的刻度和坐标值。
% set(gca,'xtick',t); 
% %set(gca,'YTickLabel',{'(4)','(3)','(2)','(1)'},'FontSize',10,'FontName','Times New Roman'); %修改横坐标名称、字体
% ylim([1.2,8.8]);      %y轴刻度
% xlim([0,40]);
% %修改x,y轴标签，中英文字体分开
% %xlabel('\fontname{Times New Roman}\fontsize{12}SNR');
% % ylabel('\fontname{Times New Roman}\fontsize{12}Denoising stage'); 
% %修改图例，中英文字体分开
% 
% % set(gca,'ytick',1:4);   %x轴刻度
%  snr_1=roundn(snr,-2);   %调整y轴数字的精度，保留小数点后几位
% % %在柱状图上标数字（百度找的，哈哈哈，出处忘了，sorry），距离可调
% for i = 1:length(y)
%     text(snr_1(i,1)+3,10-y(i)-0.2,num2str(snr_1(i,1)),'HorizontalAlignment','center','VerticalAlignment','bottom','FontSize',12,'FontName','Times New Roman','Color','r');
%     text(snr_1(i,2)+3,10-y(i)+0.2,num2str(snr_1(i,2)),'HorizontalAlignment','center','VerticalAlignment','bottom','FontSize',12,'FontName','Times New Roman','Color','r');
% end
% hold on
% 
% L=legend('State of the art','Proposed');
% set(L, 'edgecolor', [0.8,0.8,0.8]);
%%
%无失真单缺陷
testset(1,:)=[106 5 7 13 16 18 29 38 49 60];
%无失真双缺陷
testset(2,:)=[21 25 55 57 59 102 126 141 176 202];
%失真单缺陷
testset(3,:)=[40 115 123 136 138 147 170 174 293 296];
%失真双缺陷
testset(4,:)=[19 179 184 105  158 285 1832 2376 759 2381];%2364号存在bug
%无失真0缺陷
testset(5,:)=[1 3 8 9 10 11 12 14 20 22];
%有失真0缺陷
testset(6,:)=[17 290 352 437 656 724 734 773 927 957];
s=6;

for i=1:10
    
    img=imread(['imgset-no\',num2str(testset(s,i)),'.jpg']);
    
    en_img1=imread(['imgset-t1\',num2str(testset(s,i)),'.jpg']);
    [~,~,~,~,en_img2]=deno_mfl(img);
    %en_img2=imread(['imgset-tpfy2\',num2str(testset(s,i)),'.jpg']);
    en_img2=rescale(en_img2,0,255);
    
    binimg1=imbinarize(en_img1,0.3);
    
    [binimg4,cnum,thres]=Get_MFL_thres(en_img2,3,30);
    
    
    subplot (10,3,3*(i-1)+1)
    imshow(binimg1)
    subplot (10,3,3*(i-1)+2)
    imshow(binimg4)
    subplot (10,3,3*(i-1)+3)
    imshow(img)    
    

end
%%
%重画去趋势的图：
da=load(['raw_data\822.mat']);%读取对应数据矩阵
data=da.data;
data=data';
span=20;
method='movmean';

trend = zeros(size(data));
nY = size(data,1);
for i = 1:nY
    trend(i,:) = smoothdata(data(i,:),method,span);
end
dataout = data - trend;

L=[round(0.0001*length(dataout)),round(length(dataout))];
odata=data(:,L(1):L(2));
mdata=trend(:,L(1):L(2));
dtdata=dataout(:,L(1):L(2));

k=1:16;
subplot 311
plot(1:(L(2)-L(1))+1,odata(k,:),'LineWidth',1)
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('MFL Signal ','FontName','Times New Roman','FontSize',12)
subplot 312
plot(1:(L(2)-L(1))+1,mdata(k,:),'LineWidth',1)
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('MFL Signal ','FontName','Times New Roman','FontSize',12)
subplot 313
plot(1:(L(2)-L(1))+1,dtdata(k,:),'LineWidth',1)
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('MFL Signal ','FontName','Times New Roman','FontSize',12)
%%
%重画插值的图
%需要上面程序支持
data=dtdata(:,1:(L(2)-L(1))+1);
data=rescale(data,0,255);
nY_extend=200;
[nY,nX] = size(data);
dataitp= zeros(nY_extend,nX);

for t = 1:nX
    dataitp(:,t) = interp1(1:nY,data(:,t),linspace(1,nY,nY_extend),'spline')';
end


data=uint8(data);
dataitp=uint8(dataitp);

figure()
% subplot 211
% imshow(data)
% hold on
% plot(169*ones(1,16),1:16,'LineWidth',1,'Color','r')
% % xlabel('Sample','FontName','Times New Roman','FontSize',16)
% % ylabel('Channel','FontName','Times New Roman','FontSize',16)
% 
% subplot 212
imshow(dataitp)
hold on
plot(169*ones(1,200),1:200,'LineWidth',1,'Color','b')
% xlabel('Sample','FontName','Times New Roman','FontSize',16)
% ylabel('Channel ','FontName','Times New Roman','FontSize',16)


% figure()
% x1=1:nY;
% y1=data(:,169);
% x2=linspace(1,nY,nY_extend);
% y2=dataitp(:,169);
% plot(x1,y1,'*','MarkerSize',15,'Color','r')
% hold on
% plot(x2,y2,'-','LineWidth',1,'Color','b')
% hold on
% ylim([0,255])
% axis tight
% %legend('16 channel singal','Interpolated 200 channel signal','FontName','Times New Roman','FontSize',18)
% xlabel('Channel','FontName','Times New Roman','FontSize',18)
% ylabel('Signal amplitude','FontName','Times New Roman','FontSize',18)
%%
shown=25:30;
for i=1:length(shown)
    
    img=imread(['imgset-no\',num2str(shown(i)),'.jpg']);
    
    %     en_img1=imread(['imgset-t1\',num2str(shown(i)),'.jpg']);
    [~,conv_img,~,en_img2]=deno_mfl(img);
    %en_img2=imread(['imgset-tpfy2\',num2str(testset(s,i)),'.jpg']);
    %     en_img2=rescale(en_img2,0,255);
    %
    %     binimg1=imbinarize(en_img1,0.3);
    %
    %     [binimg2,cnum,thres]=Get_MFL_thres(en_img2,3,30);
    
    
    subplot (1,6,i)
    mesh(flipud(conv_img))
    hold on
    plz=1500;
    [x1,y1,z1]=meshgrid(0:10:200,0:10:200,plz-1);
    mesh(x1,y1,z1)
    
    caxis([0,7e3])
    zlim([0,7e3])
    %     subplot (10,3,3*(i-1)+2)
    %     imshow(binimg2)
    %     subplot (10,3,3*(i-1)+3)
    %     imshow(img)
    
    
end
%%
img=imread('imgset-no\1154.jpg');
[~,~,~,en_img]=deno_mfl(img);
[~,cnum,~]=Get_MFL_thres(en_img,3,20);

plot(0:255,cnum,'LineWidth',1,'Color','k')
% hold on
% x1=find(cnum==1);
% plot(82:254,ones(1,length(82:254)),'LineWidth',2,'Color','b')
 hold on
x2=find(cnum==2);
plot(38:81,2*ones(1,length(38:81)),'LineWidth',2,'Color','r')
xlabel('Binarization threshold','FontName','Times New Roman','FontSize',18)
ylabel('Number of connected area','FontName','Times New Roman','FontSize',18)
 legend('False range','2 LF','FontName','Times New Roman','FontSize',12)
axis tight
en_img=rescale(en_img,0,255);
figure()
mesh(flipud(en_img),'FaceAlpha',1)
hold on

plz=255;
[x1,y1,z1]=meshgrid(0:10:200,0:10:200,plz-1);
mesh(x1,y1,z1)

hold on
plz=40;
[x1,y1,z1]=meshgrid(0:10:200,0:10:200,plz-1);
mesh(x1,y1,z1)

hold on
plz=82;
[x1,y1,z1]=meshgrid(0:10:200,0:10:200,plz-1);
mesh(x1,y1,z1)
title('Threshold levels','FontName','Times New Roman','FontSize',18)
t=0:0:0;
set(gca,'xtick',t); %这两句话可以去掉x轴的刻度和坐标值。
set(gca,'ytick',t); %这两句话可以去掉x轴的刻度和坐标值。














