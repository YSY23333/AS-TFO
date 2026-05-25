function [conv_imgs, fused_conv_img_pca, enhance_img, en_img] = deno_mfl_multiscale_pca(img, gamma)
    % 基于LF特征的多尺度去噪方法，使用PCA融合多尺度特征图
    % 
    % 输入:
    % [1] img: 输入的分割后的MFL图像.
    % [2] gamma: Gamma变换参数.
    % 输出:
    % [1] conv_imgs: 多尺度卷积后的图像 (cell数组).
    % [2] fused_conv_img_pca: 通过PCA融合后的卷积图像.
    % [3] enhance_img: 经过Gamma变换的增强图像.
    % [4] en_img: 最终去噪图像（包络检测结果）.
    
    %% Step 1: 多尺度模板卷积
    scales = [11];  % 多尺度模板的尺寸（奇数大小的方阵）
    num_scales = length(scales);  % 模板数量
    [row, col] = size(img);  % 图像尺寸
    oimg = double(img);  % 将输入图像转换为double类型

    conv_imgs = cell(1, num_scales);  % 用来存储每个尺度下卷积后的图像

    % 对每个尺度生成对应的模板并进行卷积
    for i = 1:num_scales
        Lk = scales(i);  % 当前模板的尺寸
        % 创建当前尺寸的卷积核 (对称模板)
        mg1 = [-ones(Lk, (Lk-1)/2), zeros(Lk, 1), ones(Lk, (Lk-1)/2)];  
        % 对图像进行卷积
        conv_imgs{i} = conv2(oimg, mg1, 'same');  

        % 处理卷积后的边界效应
        conv_imgs{i}(:, 1:4) = repmat(conv_imgs{i}(:, 5), 1, 4);
        conv_imgs{i}(:, end-3:end) = repmat(conv_imgs{i}(:, end-4), 1, 4);
        conv_imgs{i} = abs(conv_imgs{i});
    end

    %% Step 2: 使用PCA融合多尺度特征图
    % 构建特征矩阵，将每个卷积后的特征图展平成一维向量
    feature_matrix = zeros(row * col, num_scales);

    for i = 1:num_scales
        % 将每个卷积特征图展平成一维向量
        feature_matrix(:, i) = conv_imgs{i}(:);
    end

    % 对特征矩阵进行PCA
    [coeff, score, ~, ~, ~] = pca(feature_matrix);

    % 提取第一个主成分对应的结果
    first_pc = score(:,1);  % 主成分得分的第一列（第一个主成分）

    % 将主成分得分还原为原始图像的尺寸
    fused_conv_img_pca = reshape(first_pc, row, col);

    %% Step 3: Gamma变换
    enhance_img = fused_conv_img_pca .^ gamma;  % 对融合后的图像进行Gamma变换

    %% Step 4: 包络检测
    load runge;  % 加载Runge现象的模板数据
    en_col = enhance_img';  % 转置图像矩阵以便列操作
    en_col = [runge'; en_col; runge'];  % 在上下两端添加runge模板

    % 包络检测，使用peaks模式
    [up2, ~] = envelope(en_col, 1, 'peaks');

    % 提取中间部分作为最终去噪图像
    en_img = up2(col+1:2*col, :);
    en_img(en_img < 0) = 0;  % 将负值置零
    en_img = en_img';  % 转置回原始图像方向

end