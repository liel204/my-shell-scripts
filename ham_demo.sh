#!/bin/bash

# Định nghĩa hàm tính giai thừa
giai_thua() {
    local n=$1
    local result=1
    for (( i=2; i<=n; i++ )); do
        result=$((result * i))
    done
    echo $result
}

# Định nghĩa hàm kiểm tra số nguyên tố (1: là SNT, 0: không phải SNT)
la_nguyen_to() {
    local n=$1
    if [ $n -le 1 ]; then
        echo 0
        return
    fi
    for (( i=2; i*i<=n; i++ )); do
        if [ $((n % i)) -eq 0 ]; then
            echo 0
            return
        fi
    done
    echo 1
}

# --- Chương trình chính ---
echo -n "Nhập số n: "
read n

# Gọi hàm tính giai thừa
echo "$n! = $(giai_thua $n)"

# Gọi hàm kiểm tra số nguyên tố và xử lý kết quả xuất ra màn hình
ket=$(la_nguyen_to $n)
if [ $ket -eq 1 ]; then
    echo "$n là số nguyên tố"
else
    echo "$n không phải số nguyên tố"
fi
