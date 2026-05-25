function [final_conv_img, final_enhance_img, final_en_img] = aswtpf_mfl_pyramid(img, gamma, levels, velocity, max_velocity, f_s)
    % 参数：
    % img: 输入的MFL图像
    % gamma: 用于伽马变换的参数
    % levels: 金字塔层数
    % velocity: 当前速度参数
    % max_velocity: 最大速度，用于动态调整
    % f_s: 采样频率（例如250）
    
    % 创建高斯金字塔
    img_pyramid = cell(1, levels);
    img_pyramid{1} = img;
    
    figure;
    for i = 2:levels
        img_pyramid{i} = imresize(img_pyramid{i-1}, 0.5);  % 图像降采样
    end
    
    % 初始化最终结果
    final_conv_img = zeros(size(img_pyramid{levels}));
    final_enhance_img = zeros(size(img_pyramid{levels}));
    final_en_img = zeros(size(img_pyramid{levels}));
    
    % 展示每一层的下采样图像
    % for i = 1:levels
    %     subplot(1, levels, i);  % 创建多个子图以显示每层的图像
    %     imshow(img_pyramid{i}, []);  % 显示图像
    %     title(['Level ', num2str(i)]);  % 设置标题，标明当前层
    % end
    
    % 动态调整卷积核大小和特征权重
    base_conv_k = 5;  % 基础卷积核大小
    alpha = 5;  % 卷积核调整幅度
    freq_factor = f_s / 250;  % 采样频率归一化因子
    norm_velocity = velocity / max_velocity;
    % 计算三层的动态权重，结合速度和采样频率
    w_high = (norm_velocity)^2 * freq_factor;
    w_mid = 2 * (norm_velocity) * (1 - norm_velocity) * freq_factor;
    w_low = (1 - norm_velocity)^2 * freq_factor;
    
    % 逐层处理金字塔
    for i = levels:-1:1
        curr_img = img_pyramid{i};
        scale_factor = 2^(i-1); 
        
        % 动态调整卷积核，结合速度和采样频率
        conv_k = base_conv_k + alpha * (1 - (velocity / max_velocity));
         %conv_k = conv_k * scale_factor;  % 按层级倍增
        conv_k = ceil(conv_k);  % 确保整数
        if mod(conv_k, 2) == 0
            conv_k = conv_k + 1;  % 偶数调整为奇数
        end
        
        % 创建动态卷积核
        mg1 = [-ones(conv_k, floor((conv_k-1)/2)), zeros(conv_k, 1), ones(conv_k, floor((conv_k-1)/2))];
        
        % 执行卷积操作
        oimg = double(curr_img);
        conv_img = conv2(oimg, mg1, 'same');
        conv_img(:,1:4) = repmat(conv_img(:,5), 1, 4);
        conv_img(:,end-3:end) = repmat(conv_img(:,end-4), 1, 4);
        conv_img = abs(conv_img);
        
        % 伽马变换
        enhance_img = conv_img .^ gamma;
        
        % 包络处理
        load runge;
        en_col = enhance_img';
        if length(runge) ~= size(en_col, 1)
            runge = interp1(linspace(1, length(runge), length(runge)), runge, linspace(1, length(runge), size(en_col, 1)));
        end
        en_col = [runge'; en_col; runge'];
        [up2, ~] = envelope(en_col, 1, 'peaks');
        en_img = up2(size(en_col, 2)+1:2*size(en_col, 2), :)';
        en_img(en_img < 0) = 0;
        
        % 处理最低分辨率层的结果
        if i == levels
            final_conv_img = conv_img;
            final_enhance_img = enhance_img;
            final_en_img = en_img;
        else
            % 对低分辨率结果上采样和融合
            conv_img = imresize(conv_img, size(final_conv_img));
            enhance_img = imresize(enhance_img, size(final_enhance_img));
            en_img = imresize(en_img, size(final_en_img));
            
            % 动态权重融合
            if i == 1
                final_conv_img = w_high * conv_img + (1 - w_high) * final_conv_img;
                final_enhance_img = w_high * enhance_img + (1 - w_high) * final_enhance_img;
                final_en_img = w_high * en_img + (1 - w_high) * final_en_img;
            elseif i == 2
                final_conv_img = w_mid * conv_img + (1 - w_mid) * final_conv_img;
                final_enhance_img = w_mid * enhance_img + (1 - w_mid) * final_enhance_img;
                final_en_img = w_mid * en_img + (1 - w_mid) * final_en_img;
            else
                final_conv_img = w_low * conv_img + (1 - w_low) * final_conv_img;
                final_enhance_img = w_low * enhance_img + (1 - w_low) * final_enhance_img;
                final_en_img = w_low * en_img + (1 - w_low) * final_en_img;
            end
        end
        % 在每层处理完后显示卷积匹配的结果
        % subplot(1, levels, i);  % 创建多个子图以显示每层的卷积结果
        % imshow(conv_img, []);  % 显示卷积后的图像
        % title(['Conv Result - Level ', num2str(i)]);  % 设置标题，标明当前层的卷积结
        
    end
end