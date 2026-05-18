#!/bin/bash
echo -n "Nhập họ và tên: "
read hoten

echo -n "Nhập năm sinh : "
read namsinh

namhientai=$(date +%Y)
tuoi=$((namhientai - namsinh))

echo ""
echo "=== KẾT QUẢ ==="
echo "Xin chào, $hoten!"
echo "Tuổi của bạn: $tuoi tuổi"
