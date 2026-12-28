# Tổng quan hệ thống

EpiGrid tổ chức dữ liệu phục vụ minh họa quản lý và giám sát dịch bệnh theo khu vực. Đây là phần mềm dự án kỹ thuật, không đưa ra kết luận chẩn đoán y tế.

## Người dùng và chức năng giao diện

| Vai trò | Màn hình/chức năng hiện hành |
| --- | --- |
| ADMIN | Tổng quan, quản lý tài khoản/vai trò, địa giới/phân công, danh mục dịch bệnh và biểu đồ |
| MANAGER | Dashboard theo khu vực phụ trách, ca bệnh và ca tiếp xúc |
| USER | Dashboard theo vị trí, thông tin dịch bệnh |
| Khách | Trang giới thiệu, đăng ký, đăng nhập |

Các vai trò ở đây phản ánh giao diện và nghiệp vụ dự kiến. Phân quyền backend thực tế phải được kiểm tra riêng; các SecurityConfig hiện vẫn có permitAll để phục vụ phát triển.

## Các service

- API Gateway: chuyển tiếp prefix /api/auth, /api/users, /api/areas, /api/diseases, /api/cases đến service tương ứng.
- User Service: thông tin người dùng, JWT, vai trò, nhân viên y tế và dữ liệu vị trí.
- Area Service: cây địa giới tỉnh/huyện/xã, ngưỡng cảnh báo và phân công.
- Disease Service: danh mục dịch bệnh và mối quan hệ tác nhân, nhóm nguy hiểm, đường lây, triệu chứng.
- Case Service: dữ liệu ca bệnh, tiếp xúc, thống kê theo khu vực/vị trí, gọi service liên quan và gửi email.

Frontend React dùng Axios/fetch, bản đồ OpenLayers/Leaflet và biểu đồ Recharts. Dữ liệu địa giới GADM phục vụ phần bản đồ minh họa. Các URL dịch vụ được đưa ra cấu hình môi trường, mặc định giữ cấu trúc và cổng ban đầu.

## Luồng minh họa

1. Đăng ký → đăng nhập → lấy vai trò/token → mở giao diện tương ứng.
2. Quản trị thiết lập khu vực, người dùng và danh mục dịch bệnh.
3. Quản lý ghi nhận ca bệnh và ca tiếp xúc trong môi trường thử nghiệm.
4. Dịch vụ ca bệnh phối hợp dữ liệu khu vực, người dùng, dịch bệnh để hiển thị thống kê và thông tin bản đồ.
5. Người dùng xem thông tin lân cận và danh mục dịch bệnh.

Không dùng dữ liệu sức khỏe thật trong bản demo.
