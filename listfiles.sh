#!/bin/bash
dir_path=$1

if [ -z "$dir_path" ] || [ ! -d "$dir_path" ]; then
    echo "Đường dẫn không hợp lệ hoặc trống!"
    exit 1
fi

count_file=0
count_dir=0

# Duyệt qua các thành phần trong thư mục đích
for item in "$dir_path"/*; do
    if [ -f "$item" ]; then
        count_file=$((count_file + 1))
    elif [ -d "$item" ]; then
        count_dir=$((count_dir + 1))
    fi
done

echo "Thư mục kiểm tra: $dir_path"
echo "Files: $count_file, Dirs: $count_dir"
