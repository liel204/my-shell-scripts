#!/bin/bash
echo "        MENU TRÍCH XUẤT THÔNG TIN          "
echo "1. Xem các tài khoản Root & Hệ thống (Mặc định)"
echo "2. Xem danh sách người dùng thường (Có thư mục /home)"
echo "3. Đếm tổng số lượng tài khoản có trên hệ thống"
echo -n "Nhập lựa chọn của bạn (1-3): "
read luachon

case $luachon in
    1)
        echo "--- Danh sách tài khoản hệ thống (Lọc chuỗi 'root' hoặc 'bin') ---"
        cat /etc/passwd | grep -E "root|bin"
        ;;
    2)
        echo "--- Danh sách người dùng thường (Lọc chuỗi '/home') ---"
        cat /etc/passwd | grep "/home"
        ;;
    3)
        echo -n "Tổng số tài khoản (dòng) trong /etc/passwd là: "
        cat /etc/passwd | wc -l
        ;;
    *)
        echo "Lựa chọn không hợp lệ! Vui lòng chạy lại script và chọn từ 1 đến 3."
        ;;
esac
