#!/bin/bash
echo -n "Nhập một số nguyên: "
read so

if [ $so -gt 0 ]; then
    echo "$so là số DƯƠNG"
elif [ $so -lt 0 ]; then
    echo "$so là số ÂM"
else
    echo "Số bằng KHÔNG"
fi
