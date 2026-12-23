# Câu trả lời lý thuyết

## Phần 3.6: Phân biệt `git revert` và `git reset --hard`
- `git revert <commit>` tạo một commit mới đảo ngược thay đổi của commit cũ, giữ nguyên lịch sử chung nên an toàn khi làm việc nhóm trên nhánh đã đẩy lên remote.
- `git reset --hard <commit>` di chuyển con trỏ nhánh lùi về commit chỉ định và xóa các commit sau đó cùng thay đổi trong index/working tree, dễ làm mất lịch sử hoặc gây xung đột nếu nhánh đã chia sẻ.

## Phần 5.1: Giấy phép mã nguồn mở
- **(a) Loại giấy phép:** **copyleft** (GNU General Public License v3.0 / GPL-3.0).
- **(b) Điểm khác biệt chính giữa MIT và GPL-3.0:** GPL-3.0 là giấy phép copyleft yêu cầu bản phái sinh phân phối phải giữ giấy phép tương thích và cung cấp mã nguồn, trong khi MIT là giấy phép permissive cho phép tái sử dụng hoặc tích hợp vào phần mềm thương mại mà không bắt buộc mở mã nguồn phần phái sinh.
- **(c) 3 phần mềm mã nguồn mở đã dùng và giấy phép:**
  1. **Git** – GPL-2.0 (một số thành phần/thư viện đi kèm có giấy phép riêng theo tài liệu dự án).
  2. **GNU Bash** – GPL-3.0.
  3. **Linux kernel** – GPL-2.0.
