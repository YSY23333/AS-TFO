function [final_conv_img, final_enhance_img, final_en_img] = aswtpf_mfl_pyramid(img, gamma, levels, velocity, max_velocity)
    % 自适应速度三层金字塔融合的LF特征MFL图像去噪与增强
    % 参数：
    % img: 输入的MFL图像
    % gamma: 用于伽马变换的参数
    % levels: 金字塔层数（这里假设是3层）
    % velocity: 当前速度参数
    % max_velocity: 最大速度，用于动态调整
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

    % 动态调整卷积核大小和特征权重
    base_conv_k = 3;  % 基础卷积核大小
    alpha = 5;  % 卷积核大小动态调整幅度

    % 计算三层的动态权重
    w_high = (velocity / max_velocity)^2;  % 高分辨率层权重
    w_mid = 2 * (velocity / max_velocity) * (1 - velocity / max_velocity);  % 中分辨率层权重
    w_low = (1 - velocity / max_velocity)^2;  % 低分辨率层权重

    % 在每个金字塔层上逐层处理
    for i = levels:-1:1
        % 获取当前分辨率下的图像
        curr_img = img_pyramid{i};

        % 动态调整卷积核大小
        scale_factor = 2^(i-1);  % 金字塔较低层数使用较大卷积核
        conv_k = base_conv_k + alpha * (1 - velocity / max_velocity);  % 动态调整卷积核大小
        conv_k = conv_k * scale_factor;  % 根据层级倍增
        if mod(conv_k, 2) == 0
            conv_k = conv_k + 1;  % 如果是偶数，调整为奇数
        end

        % 创建卷积核
        mg1 = [-ones(conv_k, (conv_k-1)/2), zeros(conv_k, 1), ones(conv_k, (conv_k-1)/2)]; % 卷积核

        % 执行卷积操作
        oimg = double(curr_img);
        conv_img = conv2(oimg, mg1, 'same');
        conv_img(:,1:4) = repmat(conv_img(:,5), 1, 4);
        conv_img(:,end-3:end) = repmat(conv_img(:,end-4), 1, 4);
        conv_img = abs(conv_img);

        % 伽马变换增强
        enhance_img = conv_img .^ gamma;

        % 包络处理
        load runge  % 确保 `runge` 数据在工作目录中可用
        en_col = enhance_img';
        if length(runge) ~= size(en_col, 1)
            runge = interp1(linspace(1, length(runge), length(runge)), runge, linspace(1, length(runge), size(en_col, 1)));
        end
        en_col = [runge'; en_col; runge'];
        [up2, ~] = envelope(en_col, 1, 'peaks');
        en_img = up2(size(en_col, 2)+1:2*size(en_col, 2), :)';
        en_img(en_img < 0) = 0;

        % 在最低分辨率层保存最终结果
        if i == levels
            final_conv_img = conv_img;
            final_enhance_img = enhance_img;
            final_en_img = en_img;
        else
            % 对低分辨率结果进行上采样，并加权融合
            conv_img = imresize(conv_img, size(img_pyramid{i-1}));
            enhance_img = imresize(enhance_img, size(img_pyramid{i-1}));
            en_img = imresize(en_img, size(img_pyramid{i-1}));

            % 使用动态权重进行融合
            if i == 1
                % 高分辨率层
                final_conv_img = w_high * conv_img + (1 - w_high) * final_conv_img;
                final_enhance_img = w_high * enhance_img + (1 - w_high) * final_enhance_img;
                final_en_img = w_high * en_img + (1 - w_high) * final_en_img;
            elseif i == 2
                % 中分辨率层
                final_conv_img = w_mid * conv_img + (1 - w_mid) * final_conv_img;
                final_enhance_img = w_mid * enhance_img + (1 - w_mid) * final_enhance_img;
                final_en_img = w_mid * en_img + (1 - w_mid) * final_en_img;
            else
                % 低分辨率层
                final_conv_img = w_low * conv_img + (1 - w_low) * final_conv_img;
                final_enhance_img = w_low * enhance_img + (1 - w_low) * final_enhance_img;
                final_en_img = w_low * en_img + (1 - w_low) * final_en_img;
            end
        end
    end
end