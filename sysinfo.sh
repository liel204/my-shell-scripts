#!/bin/bash
echo "=== THÔNG TIN HỆ THỐNG ==="
echo "Tên người dùng   : $LOGNAME"
echo "Thư mục hiện hành: $PWD"
echo "Shell đang dùng  : $SHELL"
echo "Ngày giờ hiện tại: $(date '+%d/%m/%Y %H:%M:%S')"
echo "--- Danh sách 5 tập tin/thư mục trong $HOME ---"
ls "$HOME" | head -5
