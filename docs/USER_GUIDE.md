# Hướng dẫn sử dụng

Chỉ thực hiện trên môi trường demo cục bộ và dữ liệu giả lập.

## Khách
- Mở trang chủ, đăng ký tài khoản hoặc đăng nhập.
- Nếu đồng ý cấp quyền vị trí trong trình duyệt, giao diện đăng nhập sử dụng vị trí cho luồng hiện có; có fallback khi không lấy được GPS.

## ADMIN
- Xem trang tổng quan.
- Quản lý người dùng và vai trò.
- Xem cây địa giới, phân công nhân viên y tế.
- Thiết lập danh mục bệnh, tác nhân, triệu chứng, đường lây và nhóm nguy hiểm.
- Xem biểu đồ và thống kê.

## MANAGER
- Xem dashboard theo khu vực được phân công.
- Sử dụng trang quản lý ca bệnh và ca tiếp xúc để tạo và cập nhật bản ghi thử nghiệm.
- Xem bản đồ và các số liệu từ service liên quan.

## USER
- Xem dashboard, thông tin khu vực lân cận và danh mục dịch bệnh.
- Không suy diễn từ số liệu thử nghiệm để chẩn đoán, điều trị hoặc đánh giá một cá nhân.

## An toàn và lỗi thường gặp

Đăng xuất khi dùng xong. Nếu trang không tải dữ liệu, kiểm tra gateway, service, cấu hình và MySQL đang chạy. Không gửi log có token, vị trí, hồ sơ hoặc dữ liệu sức khỏe thật. Các màn hình không thay cho việc kiểm tra quyền phía server.
