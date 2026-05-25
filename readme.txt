MFL/LF 检测与去噪代码说明

主要脚本：

demo_main.m
主运行脚本，用于演示 LF 增强和自适应阈值二值化检测流程。

demo_main_comparison.m
对比演示脚本，用于比较原检测流程和变体检测流程。


核心函数：

LF_detection_based_on_LFfeatures.m
基于 LF 特征的检测函数。

LF_detection_based_on_LFfeatures_variant.m
基于 LF 特征的检测函数变体。

deno_mfl.m
MFL 图像去噪增强函数。

deno_mfl_pyramid.m
基于多分辨率金字塔的 MFL 去噪增强函数。

deno_mfl_multiscale_pca.m
基于多尺度 PCA 的 MFL 去噪增强函数。

deno_mfl_adaptive.m
自适应 MFL 去噪增强相关函数。

Get_MFL_thres.m
自适应阈值二值化函数。

数据与结果目录：

data/
样本数据及数据说明。

raw_data/
原始数据。

test-ghy/
测试用 mat 数据。

test_img/
测试图像。

img_deno/
去噪结果图像及 mat 数据。

img_bina/
二值化结果图像。


