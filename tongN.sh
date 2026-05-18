#!/bin/bash
echo -n "Nhập N: "
read N
tong=0
for (( i=1; i<=N; i++ )); do 
    tong=$((tong + i)) 
done 
echo "Tổng 1..$N = $tong" 
