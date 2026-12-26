#!/bin/bash

echo "CHUONG TRINH THONG KE SINH VIEN"

if [ ! -f "data/sinhvien.txt" ]; then
    echo "Khong tim thay tep data/sinhvien.txt"
    exit 1
fi

so_luong=$(wc -l < data/sinhvien.txt)

echo "Tong so sinh vien: $so_luong"
echo "Danh sach sinh vien:"
cat data/sinhvien.txt

echo "BAO CAO THONG KE SINH VIEN" > result/baocao.txt
echo "Tong so sinh vien: $so_luong" >> result/baocao.txt
echo "Danh sach sinh vien:" >> result/baocao.txt
cat data/sinhvien.txt >> result/baocao.txt

echo "Da ghi ket qua vao result/baocao.txt. Hoan thanh!"
