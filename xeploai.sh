#!/bin/bash
echo -n "Nhập điểm số (0-10): "
read diem

# Sử dụng bc để kiểm tra điểm số thực (nếu nhập số thập phân như 8.5)
if (( $(echo "$diem >= 9" | bc -l) )); then
    echo "Xếp loại: Xuất sắc"
elif (( $(echo "$diem >= 8" | bc -l) )); then
    echo "Xếp loại: Giỏi"
elif (( $(echo "$diem >= 7" | bc -l) )); then
    echo "Xếp loại: Khá"
elif (( $(echo "$diem >= 5" | bc -l) )); then
    echo "Xếp loại: Trung bình"
else
    echo "Xếp loại: Yếu"
fi
