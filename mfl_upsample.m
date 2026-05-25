% 读取 .mat 文件
data = load('test-ghy/s1d1a0-3.mat'); % 这里替换成你的.mat文件名

% 假设数据存储在名为 'sensor_data' 的变量中
% 数据是 16 列，每一列对应一个传感器的数据
sensor_data = data.data;

% 原始采样率
original_sampling_rate = 250;

% 目标采样率
target_sampling_rate = 500;

% 计算下采样的因子
downsample_factor = original_sampling_rate / target_sampling_rate;

% 对每列传感器数据进行下采样
downsampled_data = downsample(sensor_data, 5);

% 保存下采样后的数据为 .mat 文件
save('downsampled_data.mat', 'downsampled_data');