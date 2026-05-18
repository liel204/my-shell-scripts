#!/bin/bash
bimAt=$((RANDOM % 10 + 1)) # số ngẫu nhiên từ 1-10 
dem=0
echo "Đoán số từ 1 đến 10 (tối đa 5 lần)" 

while [ $dem -lt 5 ]; do 
    echo -n "Lần $((dem+1)): " 
    read doan 
    dem=$((dem + 1)) 
    
    if [ $doan -eq $bimAt ]; then
        echo "Chúc mừng! Đúng rồi sau $dem lần!"
        break 
    elif [ $doan -lt $bimAt ]; then 
        echo "Nhỏ quá!"
    else
        echo "Lớn quá!"
    fi 
done

[ $dem -eq 5 ] && [ $doan -ne $bimAt ] && echo "Hết lượt! Số bí mật là: $bimAt" 
