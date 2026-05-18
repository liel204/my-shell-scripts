#!/bin/bash
N=$1
if [ -z "$N" ] || [ $N -le 0 ]; then
    echo "Vui lòng truyền số N > 0. Ví dụ: $0 8"
    exit 1
fi

a=1
b=1

for (( i=1; i<=N; i++ )); do
    echo -n "$a "
    fn=$((a + b))
    a=$b
    b=$fn
done
echo "" # Xuống dòng khi kết thúc
