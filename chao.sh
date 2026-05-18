#!/bin/bash
if [ $# -lt 2 ]; then
    echo "Cách dùng: $0 '<Họ_và_Tên>' <Năm_Sinh>"
    exit 1
fi
hoten=$1
namsinh=$2
namhientai=$(date +%Y)
tuoi=$((namhientai - namsinh))
echo "Xin chào $hoten, bạn $tuoi tuổi."
