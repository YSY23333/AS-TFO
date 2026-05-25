%展现不同程度的噪声失真的图
img_dmg=imread('imgset-no/615.jpg');%587
figure()
imshow(img_dmg)
% xlabel('Displacement/Sample','FontName','Times New Roman','FontSize',14)
% ylabel('Channel','FontName','Times New Roman','FontSize',14)
hold on
plot(1:200,142*ones(1,200),'--','Color','r','LineWidth',1)%
hold on
plot(92*ones(1,200),1:200,'--','Color','r','LineWidth',1)%176
%title('Typical distorted noise','FontName','Times New Roman','FontSize',14)
figure()
subplot 121
plot(1:200,img_dmg(142,:),'Color','b')
% ylim([0 255])
xlabel('Sample index','FontName','Times New Roman','FontSize',14)
ylabel('Grayscale value','FontName','Times New Roman','FontSize',14)
%title('Distorted strand noise','FontName','Times New Roman','FontSize',14)
subplot 122
plot(1:200,img_dmg(:,92),'Color','r')
% ylim([0 255])
xlabel('Channel index','FontName','Times New Roman','FontSize',14)
ylabel('Grayscale value','FontName','Times New Roman','FontSize',14)
% title('Distorted shaking noise','FontName','Times New Roman','FontSize',14)

set (gcf,'unit','normalized','position',[0.3,0.3,0.3,0.24] );
%%
%画出不同噪声情况下的LF
idx=[100,886,136];
loc=[148 179;149 109; 108 103];
k=20;
for i=1:3
     img1=load(['imgset-tmp/',num2str(idx(i)),'.mat']);%通过第一道阈值判断是否含有LF
     img=img1.input;
%         img=imread(['imgset-no/',num2str(idx(i)),'.jpg']);
    %     subplot (2,3,i)
    %     imshow(img)
    
    subplot (1,3,i)
    % imshow(img,[])
%      axis on
   % axis on
    mesh(flipud(img(loc(i,2)-k:loc(i,2)+k,loc(i,1)-k:loc(i,1)+k)))
    set(gca,'xGrid','on');
    set(gca,'yGrid','on');
     set(gca,'zGrid','on');
    %set(gca,'Xticklabel', [])
     set(gca,'xtick',0:20:2*k) % handles可以指定具体坐标轴的句柄
     %set(gca,'Yticklabel', [])
     set(gca,'ytick',0:20:2*k) % handles可以指定具体坐标轴的句柄
     set(gca,'FontName','Times New Roman','FontSize',14,'LineWidth',0.7);
     %set(gca,'Zticklabel', [])
    %      set(gca,'ztick',0:50:255) % handles可以指定具体坐标轴的句柄
    %view(Azimuth,Elevation)
    %      set(gca,'xtick',[])
    %      set(gca,'ytick',[])
%      set(gca,'ztick',[])
end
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
%%
%连通区域变化图
% subplot 211
jet2=jet(256);
jet2(1:20,:)=zeros(20,3);

img=imread('imgset-no\649.jpg');
[~,~,~,en_img]=deno_mfl(img);
en_img=rescale(en_img,0,1);
[~,cnum,~]=Get_MFL_thres(en_img,3,30);
%set(gcf,'unit','centimeters','position',[10 10 15 15]);
figure(1)
plot(linspace(0,1,250),cnum,'LineWidth',2,'Color','k')
% hold on
% fill(linspace(0,1,250),cnum,[220 220 220 ]/255)
% hold on
% x1=find(cnum==1);
% plot(x1-1,ones(1,length(x1)),'LineWidth',3,'Color','r')
% hold on
% x2=find(cnum==2);
% plot(x2-1,2*ones(1,length(x2)),'LineWidth',3,'Color','b')
xlabel('Binarization threshold','FontName','Times New Roman','FontSize',13)
ylabel('Number of connected area','FontName','Times New Roman','FontSize',13)
set(gca,'FontName','Times New Roman','FontSize',13,'LineWidth',0.7);
% legend('Noise displayed','1 LF','2 LF - Correct','FontName','Times New Roman','FontSize',15)
% grid on
% axis tight
% 
figure(2)
subplot(1,4,1)
imshow(en_img,[])
colormap(jet2)
subplot(1,4,2)
imshow(en_img>0.68)
subplot(1,4,3)
imshow(en_img>0.32)
subplot(1,4,4)
imshow(en_img>0.15)

%%
%展现LF判断的4张图
%对应原序号:
shown=[5 44 36 957];
for i=1:length(shown)    
    img=imread(['imgset-no\',num2str(shown(i)),'.jpg']);
    [~,conv_img,~,en_img2]=deno_mfl(img);   
    subplot (1,4,i)
    mesh(flipud(conv_img))
    hold on
    plz=1500;
    [x1,y1,z1]=meshgrid(0:10:200,0:10:200,plz-1);
    mesh(x1,y1,z1)    
    set(gca,'ztick',0:2000:7e3) % handles可以指定具体坐标轴的句柄
    caxis([0,7e3])
    zlim([0,7e3])
    
    %     subplot (10,3,3*(i-1)+2)
    %     imshow(binimg2)
    %     subplot (10,3,3*(i-1)+3)
    %     imshow(img)

end
%%
%画case study
%制作画彩图的色条
jet2=jet(256);
jet2(1:20,:)=zeros(20,3);
%img=imread('imgset-no/1154.jpg');%1154，18
img=load('imgset-tmp/1154.mat');
img=img.input;
img=double(img);
%img=rescale(img,0,255);
[oimg,convimg,outimg,en_img]=deno_mfl(img);

figure(1)
set(gcf,'unit','centimeters','position',[10 10 5 5]);
imshow(flipud(img),[])
colorbar
axis on
set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
yticks([1 100 200]);
xticks([1 100 200]);
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('Channel','FontName','Times New Roman','FontSize',12)
set(gca,'YDir','normal'); %将坐标轴数值反向

figure(2)
set(gcf,'unit','centimeters','position',[10 10 15 10]);
subplot(2,3,2)
imshow(flipud(convimg),[])
colormap(jet2)
axis on
set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
yticks([1 100 200]);
xticks([1 100 200]);
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('Channel','FontName','Times New Roman','FontSize',12)
set(gca,'YDir','normal'); %将坐标轴数值反向

subplot(2,3,3)
imshow(flipud(outimg),[])
colormap(jet2)
axis on
set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
yticks([1 100 200]);
xticks([1 100 200]);
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('Channel','FontName','Times New Roman','FontSize',12)
set(gca,'YDir','normal'); %将坐标轴数值反向

subplot(2,3,4)
imshow(flipud(en_img),[])
colormap(jet2)
axis on
set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
yticks([1 100 200]);
xticks([1 100 200]);
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('Channel','FontName','Times New Roman','FontSize',12)
set(gca,'YDir','normal'); %将坐标轴数值反向

en_img=rescale(en_img,0,1);
[binimg,cnum,~]=Get_MFL_thres(en_img,2,20);

figure(3)
set(gcf,'unit','centimeters','position',[10 10 10 5]);
subplot(1,2,1)
plot(linspace(0,1,250),cnum,'Color','k','LineWidth',1)
grid on
set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
% yticks([0:0.2:1]);
% xticks([1 100 200]);
xlabel('Threshold','FontName','Times New Roman','FontSize',12)
ylabel('Num. connected components','FontName','Times New Roman','FontSize',12)
set(gca,'YDir','normal'); %将坐标轴数值反向

subplot(1,2,2)
imshow(flipud(binimg))
axis on
set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
yticks([1 100 200]);
xticks([1 100 200]);
xlabel('Sample','FontName','Times New Roman','FontSize',12)
ylabel('Channel','FontName','Times New Roman','FontSize',12)
set(gca,'YDir','normal'); %将坐标轴数值反向


%%
%2cases信噪比变化柱状图
osnr1=20*log10(64.2/49);
csnr1=20*log10(3873.6/2193.29);
gmsnr1=20*log10(1.51/0.481);
envsnr1=20*log10(80.4/25.3);

x=1:4;
snr=[osnr1,csnr1,gmsnr1,envsnr1];
h=bar(x,snr',0.3);       %画出两个直方图，宽度0.7，可调
set(gcf,'unit','centimeters','position',[10 10 15 5]);
h(1).FaceColor = [0 0 255]/255;
% h(2).FaceColor = [48 128 20]/255;
set(gca, 'YGrid', 'on');
set(gca,'XTickLabel',{'Input','TM','GC','ENV'},'FontSize',10,'FontName','Times New Roman'); %修改横坐标名称、字体
ylim([0,15]);      %y轴刻度
%修改x,y轴标签，中英文字体分开
ylabel('\fontname{Times New Roman}\fontsize{10}SNR');
xlabel('\fontname{Times New Roman}\fontsize{10}Denoising stage'); 
%修改图例，中英文字体分开
set(gca,'ytick',0:5:35) % handles可以指定具体坐标轴的句柄
% set(gca,'xtick',1:4);   %x轴刻度
% Y_1=roundn(snr,-2);   %调整y轴数字的精度，保留小数点后几位
% %在柱状图上标数字（百度找的，哈哈哈，出处忘了，sorry），距离可调
% for i = 1:length(x)
%     text(x(i),Y_1(i),num2str(Y_1(i)),'HorizontalAlignment','center','VerticalAlignment','bottom','FontSize',16,'FontName','Times New Roman');
% end
% hold on
% 
% plot(x,snr,'-*','LineWidth',2,'Color','r','MarkerSize',14)
legend('SNR for images with LFs','for images without LFs','FontName','Times New Roman', 'FontSize',10);

% snr_add=[diff(snr(1:3)),0.101];
% % Y_2=diff(Y_1);
% Y_2=roundn(Y_1,-2);
% for i = 1:length(x)-1
%     
%     text(0.5*(x(i)+x(i+1)),0.5*(Y_2(i)+Y_2(i+1)),num2str(roundn(snr_add(i),-2)),'HorizontalAlignment','center','VerticalAlignment','bottom','FontSize',14,'FontName','Times New Roman','Color','r');
%     
% end
%%
%缺陷取包络
jet2=jet(256);
jet2(1:20,:)=zeros(20,3);
% img=imread('imgset-no\5.jpg');
img=load('imgset-tmp\5.mat');
img=img.input;
[oimg,convimg,outimg,en_img]=deno_mfl(img);
% outimg=rescale(outimg,0,255);
% en_img=rescale(en_img,0,255);

loc=[163,92];
k=15;

% figure(1)
% set(gcf,'unit','centimeters','position',[10 10 5 5]);
% imshow(oimg,[])
% xlim([loc(1)-k,loc(1)+k])
% ylim([loc(2)-k,loc(2)+k])
% axis on
% set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
% nx=[loc(1)-k,loc(1),loc(1)+k];
% x=[1,15,30];
% set(gca,'xtick',nx, 'xticklabel',x)
% ny=[loc(2)-k,loc(2),loc(2)+k];
% y=[1,15,30];
% set(gca,'ytick',ny, 'yticklabel',y)
% xlabel('Sample','FontName','Times New Roman','FontSize',12)
% ylabel('Channel','FontName','Times New Roman','FontSize',12)
% set(gca,'YDir','normal'); %将坐标轴数值反向

% figure(2)
% set(gcf,'unit','centimeters','position',[10 10 10 5]);
% subplot 121
% imshow(outimg,[])
% colormap(jet2)
% xlim([loc(1)-k,loc(1)+k])
% ylim([loc(2)-k,loc(2)+k])
% axis on
% set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
% nx=[loc(1)-k,loc(1),loc(1)+k];
% x=[1,15,30];
% set(gca,'xtick',nx, 'xticklabel',x)
% ny=[loc(2)-k,loc(2),loc(2)+k];
% y=[1,15,30];
% set(gca,'ytick',ny, 'yticklabel',y)
% xlabel('Sample','FontName','Times New Roman','FontSize',12)
% ylabel('Channel','FontName','Times New Roman','FontSize',12)
% set(gca,'YDir','normal'); %将坐标轴数值反向

% subplot 122
% imshow(en_img,[])
% colormap(jet2)
% xlim([loc(1)-k,loc(1)+k])
% ylim([loc(2)-k,loc(2)+k])
% axis on
% set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
% nx=[loc(1)-k,loc(1),loc(1)+k];
% x=[1,15,30];
% set(gca,'xtick',nx, 'xticklabel',x)
% ny=[loc(2)-k,loc(2),loc(2)+k];
% y=[1,15,30];
% set(gca,'ytick',ny, 'yticklabel',y)
% xlabel('Sample','FontName','Times New Roman','FontSize',12)
% ylabel('Channel','FontName','Times New Roman','FontSize',12)
% set(gca,'YDir','normal'); %将坐标轴数值反向

figure()
set(gcf,'unit','centimeters','position',[10 10 24 8]);
subplot 131
mesh(oimg(loc(2)-k:loc(2)+k,loc(1)-k:loc(1)+k))
set(gca,'xGrid','on');
set(gca,'yGrid','on');
set(gca,'zGrid','on');
% set(gca,'Zticklabel',[])
axis on
set(gca,'FontName','Times New Roman','FontSize',14,'LineWidth',0.7);
nx=[1,15,30];
x=[1,15,30];
set(gca,'xtick',nx, 'xticklabel',[])
ny=[1,15,30];
y=[1,15,30];
set(gca,'ytick',ny, 'yticklabel',[])
% xlabel('Sample','FontName','Times New Roman','FontSize',14)
% ylabel('Channel','FontName','Times New Roman','FontSize',14)
set(gca,'YDir','normal'); %将坐标轴数值反向

subplot 132
mesh(outimg(loc(2)-k:loc(2)+k,loc(1)-k:loc(1)+k))
set(gca,'xGrid','on');
set(gca,'yGrid','on');
set(gca,'zGrid','on');
% set(gca,'Zticklabel', [])
axis on
set(gca,'FontName','Times New Roman','FontSize',14,'LineWidth',0.7);
nx=[1,15,30];
x=[1,15,30];
set(gca,'xtick',nx, 'xticklabel',[])
ny=[1,15,30];
y=[1,15,30];
set(gca,'ytick',ny, 'yticklabel',[])
% xlabel('Sample','FontName','Times New Roman','FontSize',14)
% ylabel('Channel','FontName','Times New Roman','FontSize',14)
set(gca,'YDir','normal'); %将坐标轴数值反向

subplot 133
mesh(en_img(loc(2)-k:loc(2)+k,loc(1)-k:loc(1)+k))
set(gca,'xGrid','on');
set(gca,'yGrid','on');
set(gca,'zGrid','on');
% set(gca,'Zticklabel', [])
axis on
set(gca,'FontName','Times New Roman','FontSize',14,'LineWidth',0.7);
nx=[1,15,30];
x=[1,15,30];
set(gca,'xtick',nx, 'xticklabel',[])
ny=[1,15,30];
y=[1,15,30];
set(gca,'ytick',ny, 'yticklabel',[])
% xlabel('Sample','FontName','Times New Roman','FontSize',14)
% ylabel('Channel','FontName','Times New Roman','FontSize',14)
set(gca,'YDir','normal'); %将坐标轴数值反向

%画模板匹配中的结果图
figure()
imshow(convimg,[])
colormap(jet2)


%%
%画性能对比图
figure()
cmpimg=[32 563 105];
jet2=jet(256);
jet2(1:20,:)=zeros(20,3);
%         jet2(1:107,:)=repmat(jet2(1,:),107,1);


for i=1:3
    img=imread(['imgset-no\',num2str(cmpimg(i)),'.jpg']);
    
    en_img1=imread(['imgset-t1\',num2str(cmpimg(i)),'.jpg']);
    [~,~,~,en_img2]=deno_mfl(img);
    %en_img2=imread(['imgset-tpfy2\',num2str(cmpimg(i)),'.jpg']);
    %en_img1=double(en_img1);
    
    %恒定阈值
    %binimg1_ct=en_img1>100;
    binimg1=en_img2>0.7e7;
    %Canny边缘检测
    binimg2=edge(en_img2,'Canny',[]);
    %mapped binary data
    binimg3=sum(binimg1,1);    
    %en_img1=en_img1/255;
    %[binimg1,~,~]=Get_MFL_thres(en_img1,3,20);
    en_img2=rescale(en_img2,0,1);
    [binimg4,~,~]=Get_MFL_thres(en_img2,3,20);
    
    %对比去噪图：
    figure(1)
    set(gcf,'unit','centimeters','position',[10 10 15 5]);
    subplot(1,3,i)
    imshow(flipud(img),[])
    axis on
    set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
    yticks([1 100 200]);
    xticks([1 100 200]);
    xlabel('Sample','FontName','Times New Roman','FontSize',12)
    ylabel('Channel','FontName','Times New Roman','FontSize',12)
    set(gca,'YDir','normal'); %将坐标轴数值反向    
    
    figure(2)
    set(gcf,'unit','centimeters','position',[10 10 15 10]);
    subplot(2,3,i)
    imshow(flipud(en_img1),[])
    colormap(jet2)
    axis on
    set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
    yticks([1 100 200]);
    xticks([1 100 200]);
    xlabel('Sample','FontName','Times New Roman','FontSize',12)
    ylabel('Channel','FontName','Times New Roman','FontSize',12)
    set(gca,'YDir','normal'); %将坐标轴数值反向
    
    subplot(2,3,i+3)
    imshow(flipud(en_img2),[])
    colormap(jet2);
    axis on
    set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
    yticks([1 100 200]);
    xticks([1 100 200]);
    xlabel('Sample','FontName','Times New Roman','FontSize',12)
    ylabel('Channel','FontName','Times New Roman','FontSize',12)
    set(gca,'YDir','normal'); %将坐标轴数值反向
   
    %对比二值化方法图：
    tmp=zeros(200,200);
 
    colormap()
    figure(3)
    set(gcf,'unit','centimeters','position',[10 10 15 20]);
    subplot(4,3,i)
    %c_binimg1 = cast(cat(3, binimg1, zeros(size(binimg1)), zeros(size(binimg1))), class(binimg1));
    imshow(flipud(binimg1))
    axis on
    set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
    yticks([1 100 200]);
    xticks([1 100 200]);
    xlabel('Sample','FontName','Times New Roman','FontSize',12)
    ylabel('Channel','FontName','Times New Roman','FontSize',12)
    set(gca,'YDir','normal'); %将坐标轴数值反向
    
    subplot(4,3,i+3)
    imshow(flipud(binimg2))
    axis on
    set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
    yticks([1 100 200]);
    xticks([1 100 200]);
    xlabel('Sample','FontName','Times New Roman','FontSize',12)
    ylabel('Channel','FontName','Times New Roman','FontSize',12)
    set(gca,'YDir','normal'); %将坐标轴数值反向
    
    subplot(4,3,i+6)
    plot(1:200,binimg3,'Color','k')
    set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
    xticks([1 100 200]);
    xlabel('Sample','FontName','Times New Roman','FontSize',12)
    ylabel('magnitude','FontName','Times New Roman','FontSize',12)
    
    subplot(4,3,i+9)
    imshow(flipud(binimg4))
    axis on
    set(gca,'FontName','Times New Roman','FontSize',10,'LineWidth',0.7);
    yticks([1 100 200]);
    xticks([1 100 200]);
    xlabel('Sample','FontName','Times New Roman','FontSize',12)
    ylabel('Channel','FontName','Times New Roman','FontSize',12)
    set(gca,'YDir','normal'); %将坐标轴数值反向
    
end
%%
 figure()
   set(gcf,'unit','centimeters','position',[10 10 15 10]);
colormap(jet2)
colorbar
 figure()
   set(gcf,'unit','centimeters','position',[10 10 15 5]);
colormap(gray)
colorbar
 figure()
   set(gcf,'unit','centimeters','position',[10 10 15 5]);
colormap(parula)
colorbar
%%
%画信噪比,需要从上图得到结果
figure()
snr=[20*log10(228/138),20*log10(1/0.385);
        20*log10(89/39),20*log10(1/0.245);        
        20*log10(155/120),20*log10(0.732/0.418)];%20*log10(74/36),20*log10(0.277/0.02);
set(gcf,'unit','centimeters','position',[10 10 15 5]);
y=2:2:6;

for i=1:3
    subplot( 1,3,i)
b=bar(snr(i,:),0.6);       %画出两个直方图，宽度0.7，可调
% set(b,'edgecolor','k');
b.FaceColor = 'flat';
b.CData(1,:) = [34 139 34 ]/255;
b.CData(2,:) = [0,0,1];
yticks([0 5 10 15]);
set(gca,'FontName','Times New Roman','FontSize',10);
set(gca,'yGrid','on');
xlim([0 3]);      %y轴刻度
ylim([0,15]);

    ylabel('SNR','FontName','Times New Roman','FontSize',12)
end 











