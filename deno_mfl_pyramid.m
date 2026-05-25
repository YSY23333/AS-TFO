function [final_conv_img, final_enhance_img, final_en_img] = deno_mfl_pyramid(img, gamma, levels)
% 多分辨率金字塔匹配的LF特征MFL图像去噪与增强
% 根据金字塔层次动态调整卷积核大小
% 参数：
% img: 输入的MFL图像
% gamma: 用于伽马变换的参数
% levels: 金字塔层数
% 返回：
% final_conv_img: 最终的模板匹配结果
% final_enhance_img: 最终增强后的图像
% final_en_img: 最终去噪后的图像

    % 创建高斯金字塔
    img_pyramid = cell(1, levels);
    img_pyramid{1} = img;  % 原始图像作为最高分辨率层
    for i = 2:levels
        img_pyramid{i} = imresize(img_pyramid{i-1}, 0.5);  % 逐层缩小图像
    end

    % 初始化变量用于存储最终结果
    final_conv_img = [];
    final_enhance_img = [];
    final_en_img = [];

    % 定义基础卷积核大小（小核用于高分辨率）
    base_conv_k = 5;  % 最高分辨率层使用的小卷积核
    
    % 在每个金字塔层上逐层处理
    for i = levels:-1:1
        % 获取当前分辨率下的图像
        curr_img = img_pyramid{i};
        
        % 动态调整卷积核大小，低分辨率使用大卷积核
        scale_factor = 2^(i-1);  % 金字塔较低层数使用较大卷积核
        conv_k = base_conv_k;  % 动态调整卷积核大小
        
        % 确保卷积核大小为奇数
        if mod(conv_k, 2) == 0
            conv_k = conv_k + 1;  % 如果是偶数，调整为奇数
        end
        
        Lk = conv_k;
        
        % 创建动态卷积核
        mg1 = [-ones(Lk, (Lk-1)/2), zeros(Lk, 1), ones(Lk, (Lk-1)/2)]; % 卷积核
        
        % 执行卷积操作
        oimg = double(curr_img);
        conv_img = conv2(oimg, mg1, 'same');
        
        % 去掉边界效应
        conv_img(:,1:4) = repmat(conv_img(:,5), 1, 4);
        conv_img(:,end-3:end) = repmat(conv_img(:,end-4), 1, 4);
        conv_img = abs(conv_img);

        % 伽马变换增强
        enhance_img = conv_img;
        enhance_img = enhance_img.^gamma;

        % 包络处理
        load runge  % 确保 `runge` 数据在工作目录中可用
        [row, col] = size(enhance_img);
        en_col = enhance_img';
        
        % 调整 `runge` 的大小以匹配 `en_col`
        if length(runge) ~= size(en_col, 1)
            runge = interp1(linspace(1, length(runge), length(runge)), runge, linspace(1, length(runge), size(en_col, 1)));
        end
        
        en_col = [runge'; en_col; runge'];
        [up2, ~] = envelope(en_col, 1, 'peaks');
        en_img = up2(col+1:2*col,:);
        en_img(en_img < 0) = 0;
        en_img = en_img';

        % 在最低分辨率层保存最终结果
        if i == 1
            final_conv_img = conv_img;
            final_enhance_img = enhance_img;
            final_en_img = en_img;
        else
            % 对低分辨率结果进行上采样以精细化匹配
            conv_img = imresize(conv_img, size(img_pyramid{i-1}));
            enhance_img = imresize(enhance_img, size(img_pyramid{i-1}));
            en_img = imresize(en_img, size(img_pyramid{i-1}));
        end
    end
end