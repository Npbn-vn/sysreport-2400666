#!/bin/bash
# Tác giả: Nguyễn Phạm Bảo Ngọc
# MSSV: 2400666
# Mô tả: Script thu thập thông tin hệ thống và kiểm tra dung lượng ổ đĩa

# 2. Kiểm tra tham số đầu vào
if [ -z "$1" ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

# 4. Khai báo hàm thu thập thông tin hệ thống
collect_system_info() {
    {
        echo "=========================================="
        echo "BAO CAO HE THONG"
        echo "Thoi diem tao bao cao: $(date)"
        echo "Ten may (Hostname): $(hostname)"
        echo "Phien ban Kernel: $(uname -r)"
        echo "=========================================="
        echo ""

        echo "--- 1. DUNG LUONG RAM ---"
        free -h
        echo ""

        echo "--- 2. DUNG LUONG O DIA (PHAN VUNG /) ---"
        df -h /
        echo ""

        echo "--- 3. THONG TIN TIEN TRINH ---"
        # Dem tong so tien trinh (tru dong tieu de)
        PROC_COUNT=$(ps -e --no-headers | wc -l)
        echo "Tong so tien trinh dang chay: $PROC_COUNT"
        echo ""
        echo "Top 5 tien trinh chiem nhieu bo nho nhat:"
        ps aux --sort=-%mem | head -n 6
        echo ""

        echo "--- 4. DANH SACH NGUOI DUNG (UID >= 1000) ---"
        # Su dung vong lap de in tung nguoi dung thoa man dieu kien
        for user in $(awk -F: '$3 >= 1000 {print $1}' /etc/passwd); do
        echo "- $user"
	done
	echo ""

	echo "--- 5. THONG TIN MANG ---"
        echo "Dia chi IP cac card mang:"
        ip -br addr
        echo ""
        echo "Cac cong dang lang nghe:"
        ss -tuln
        echo ""
        echo "=========================================="
    } > "$OUTPUT_FILE"
}

# Goi ham de ghi bao cao ra file
collect_system_info

# 5. Kiểm tra phần trăm sử dụng ổ đĩa / va in canh bao ra man hinh
DISK_USAGE=$(df -h / | awk 'NR==2 {gsub("%",""); print $5}')

if [ "$DISK_USAGE" -gt 80 ]; then
    echo "CẢNH BÁO: Ổ đĩa sắp đầy (${DISK_USAGE}%)"
else
    echo "Ổ đĩa ổn định (${DISK_USAGE}%)"
fi
# Network information
echo "" >> "$OUTPUT_FILE"
echo "===== NETWORK INFORMATION =====" >> "$OUTPUT_FILE"

echo "--- Network interfaces and IP addresses ---" >> "$OUTPUT_FILE"
ip -br addr >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "--- Listening ports ---" >> "$OUTPUT_FILE"
ss -tuln >> "$OUTPUT_FILE"

# CPU temperature (safe fallback for VMs/containers)
echo "=== CPU TEMPERATURE ==="
if command -v sensors >/dev/null 2>&1; then
  sensors 2>/dev/null | head -n 15
elif [ -r /sys/class/thermal/thermal_zone0/temp ]; then
  awk '{printf "thermal_zone0: %.1f C\n", $1/1000}' /sys/class/thermal/thermal_zone0/temp
else
  echo "N/A (no thermal sensor available)"
fi
