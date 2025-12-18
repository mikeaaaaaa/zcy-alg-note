#!/bin/bash

# 激活环境
conda activate markitdown

# 遍历当前目录所有 pptx 文件
for file in *.pptx; do
    # 去掉后缀得到文件名
    basename="${file%.pptx}"

    echo "Converting: $file -> ${basename}.md"

    # 执行转换
    markitdown "$file" > "${basename}.md"
done

echo "All conversions completed."

rm *.pptx