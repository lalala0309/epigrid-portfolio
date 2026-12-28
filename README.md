# EpiGrid

Hệ thống quản lý và giám sát dịch bệnh theo khu vực địa lý. Dự án sử dụng kiến trúc microservices, kết hợp dữ liệu địa giới, bản đồ, quản lý ca bệnh và trực quan hóa thống kê.

## Chức năng hiện có
- Đăng ký, đăng nhập JWT; màn hình quản trị viên, nhân viên quản lý và người dùng.
- Quản lý người dùng, vai trò, nhân viên y tế và phân công theo khu vực.
- Quản lý danh mục dịch bệnh, tác nhân, triệu chứng, đường lây và nhóm nguy hiểm.
- Quản lý ca bệnh, ca tiếp xúc, vị trí và thống kê theo khu vực.
- Tích hợp bản đồ địa giới hành chính và thông báo email ở các luồng có sẵn.

## Công nghệ
Java 21, Spring Boot, Spring Cloud Gateway, Spring Data JPA, Hibernate Spatial/JTS, MySQL 8, React, Vite, Tailwind CSS, OpenLayers, Leaflet, Recharts, Docker.

## Kiến trúc hiện tại

| Thành phần | Cổng mặc định | Cơ sở dữ liệu |
| --- | ---: | --- |
| api-gateway | 8080 | — |
| user-service | 8081 | db_nguoi_dung |
| area-service | 8082 | db_khu_vuc |
| disease-service | 8083 | db_dich_benh |
| case-service | 8084 | db_ca_benh |
| epigrid-ui | 5173 | — |

Frontend chủ yếu gọi Gateway; một số luồng xác thực hiện hành gọi trực tiếp user-service. Các service gọi nhau khi cần dữ liệu liên quan. Giữ nguyên các service, API và luồng nghiệp vụ hiện có.

## Cài đặt

1. Chuẩn bị Java 21 JDK, MySQL 8, Node.js 22/npm và các công cụ phát triển.
2. Sao chép `.env.example` thành `.env` và điền cấu hình riêng; nạp biến môi trường cho từng terminal chạy backend.
3. Import bốn schema cài đặt mới trong `database/` vào database trống; import địa giới khi cần.
4. Chạy lần lượt user-service, area-service, disease-service, case-service và api-gateway bằng Maven Wrapper.
5. Trong `frontend/epigrid-ui`, sao chép `.env.example`, chạy `npm ci` và `npm run dev`.
6. Mở `http://localhost:5173`.

Xem [hướng dẫn cài đặt đầy đủ](docs/INSTALLATION.md).

## Tài liệu

| Tài liệu | Nội dung |
| --- | --- |
| [INSTALLATION.md](docs/INSTALLATION.md) | Môi trường, biến cấu hình, database, chạy service và frontend |
| [SYSTEM_DESCRIPTION.md](docs/SYSTEM_DESCRIPTION.md) | Tổng quan hệ thống và quy trình nghiệp vụ |
| [DATABASE_SCHEMA.md](docs/DATABASE_SCHEMA.md) | Schema, seed vai trò và import địa giới |
| [USER_GUIDE.md](docs/USER_GUIDE.md) | Hướng dẫn thao tác theo vai trò |
| [SOURCE_STRUCTURE.md](docs/SOURCE_STRUCTURE.md) | Tổ chức các module và quy ước bảo trì |
| [CLEANUP.md](docs/CLEANUP.md) | Các thay đổi dọn repository, cách cập nhật và giới hạn |

## Phạm vi và quyền riêng tư

Dự án phục vụ học tập, phát triển và minh họa kỹ thuật; không phải công cụ chẩn đoán hoặc hệ thống y tế sẵn sàng vận hành công khai. Chỉ dùng tài khoản, ca bệnh và vị trí giả lập trong demo. Không nhập dữ liệu bệnh nhân hoặc dữ liệu cá nhân thật nếu chưa có quyền và các biện pháp bảo vệ phù hợp.

Tệp SQL cung cấp cấu trúc và seed vai trò, không chứa dữ liệu vận hành thật. Trước khi triển khai thực tế cần rà soát phân quyền backend, quyền riêng tư, tính chính xác của dữ liệu, quyền sử dụng dữ liệu bản đồ và phiên bản dependency.
