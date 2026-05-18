#!/bin/bash
echo -n "Nhập số thứ tự ngày trong tuần (1-7): "
read ngay

case $ngay in
    1) echo "Thứ Hai" ;; 
    2) echo "Thứ Ba" ;; 
    3) echo "Thứ Tư" ;; 
    4) echo "Thứ Năm" ;; 
    5) echo "Thứ Sáu" ;; 
    6) echo "Thứ Bảy" ;; 
    7) echo "Chủ Nhật" ;;
    *) echo "Số không hợp lệ (1-7)" ;; 
esac
