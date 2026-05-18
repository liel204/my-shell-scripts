#!/bin/bash

# Định nghĩa các hàm tính toán
tinh_cong() { echo "$(($1 + $2))"; }
tinh_tru()  { echo "$(($1 - $2))"; }
tinh_nhan() { echo "$(($1 * $2))"; }
tinh_chia() {
    if [ $2 -eq 0 ]; then
        echo "Lỗi: Không thể chia cho 0!"
    else
        echo "$(($1 / $2))"
    fi
}

echo "=== MÁY TÍNH MINI ==="
echo -n "Nhập số thứ nhất: "
read num1
echo -n "Nhập số thứ hai: "
read num2
echo "Chọn phép tính: (+ , - , * , /)"
echo -n "Phép tính của bạn: "
read phep_tinh

case $phep_tinh in
    "+") echo "Kết quả: $(tinh_cong $num1 $num2)" ;;
    "-") echo "Kết quả: $(tinh_tru $num1 $num2)" ;;
    "*") echo "Kết quả: $(tinh_nhan $num1 $num2)" ;;
    "/") echo "Kết quả: $(tinh_chia $num1 $num2)" ;;
    *) echo "Phép tính không hợp lệ!" ;;
esac
