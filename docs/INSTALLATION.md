# Hướng dẫn cài đặt EpiGrid

## 1. Môi trường

- JDK Java 21 (cần JDK, không chỉ JRE); Maven Wrapper đi kèm từng service.
- MySQL 8.x có hỗ trợ kiểu dữ liệu không gian POINT và charset utf8mb4.
- Node.js 22 LTS và npm. React Router trong lockfile yêu cầu Node từ 20 trở lên.
- Có quyền truy cập Maven/npm registry để tải dependency; phiên bản Spring Boot snapshot của area-service và case-service được giữ nguyên từ dự án gốc, có thể cần repository snapshot tương ứng còn cung cấp artifact.
- Docker là tùy chọn; compose gốc chỉ chạy user-service và frontend, không phải cấu hình đầy đủ hệ thống.

## 2. Cấu hình môi trường cục bộ

Tại thư mục gốc trên PowerShell:

```powershell
if (!(Test-Path .env)) { Copy-Item .env.example .env }
notepad .env
```

Điền tài khoản MySQL riêng, JWT secret mới và SMTP nếu sử dụng. Không dùng bí mật từng xuất hiện trong lịch sử Git. JWT secret cần tối thiểu 32 byte ngẫu nhiên cho HS256; dùng cùng giá trị cho những service có cấu hình JWT. Thay đổi secret khiến token cũ không còn hợp lệ.

Tạo giá trị ngẫu nhiên bằng PowerShell (không đưa vào Git):

```powershell
$bytes = New-Object byte[] 32
$rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
$rng.GetBytes($bytes)
[Convert]::ToBase64String($bytes)
$rng.Dispose()
```

Dán kết quả vào `EPIGRID_JWT_SECRET` trong .env trên máy cá nhân. Sử dụng file ở dạng KEY=VALUE, mỗi dòng một biến, không có biểu thức shell hoặc comment cuối dòng. Nếu chứa khoảng trắng, bao giá trị bằng một cặp dấu nháy.

Nạp vào **mỗi terminal PowerShell** chạy backend/GeoJSON:

```powershell
. .\scripts\load-env.ps1
```

Spring Boot không tự động đọc file .env gốc. Script nạp biến vào process hiện tại và không in giá trị. Có thể nhập các biến trực tiếp vào cấu hình Run/Debug trong IDE thay vì dùng script.

Trên Linux/macOS, với file .env do mình tạo theo cú pháp shell và đã quote ký tự đặc biệt:

```bash
set -a
. ./.env
set +a
```

| Nhóm | Biến |
| --- | --- |
| DB | EPIGRID_DB_USER, EPIGRID_DB_PASSWORD, EPIGRID_USER_DB_URL, EPIGRID_AREA_DB_URL, EPIGRID_DISEASE_DB_URL, EPIGRID_CASE_DB_URL |
| JWT | EPIGRID_JWT_SECRET |
| Email | EPIGRID_MAIL_HOST, EPIGRID_MAIL_PORT, EPIGRID_MAIL_USER, EPIGRID_MAIL_PASSWORD |
| Service URL | EPIGRID_USER_SERVICE_URL, EPIGRID_AREA_SERVICE_URL, EPIGRID_DISEASE_SERVICE_URL, EPIGRID_CASE_SERVICE_URL, EPIGRID_FRONTEND_ORIGIN |
| GeoJSON | EPIGRID_GEO_DB_HOST, EPIGRID_GEO_DB_PORT, EPIGRID_GEO_DB_NAME, EPIGRID_GEOJSON_PATH |
| Log | EPIGRID_SHOW_SQL, EPIGRID_WEB_LOG_LEVEL, EPIGRID_SECURITY_LOG_LEVEL, EPIGRID_HIBERNATE_LOG_LEVEL |

Giữ URL mặc định khi chạy cục bộ. Nếu triển khai khác máy, cập nhật URL đầy đủ không có dấu gạch chéo cuối. Không bật debug log cho dữ liệu thật. Tài khoản DB cần quyền trên các schema tương ứng, bao gồm quyền cập nhật schema nếu giữ cấu hình JPA ddl-auto=update hiện hành.

## 3. Chuẩn bị database

**Chỉ áp dụng vào database mới/trống trên MySQL test.** Giữ nguyên DB đang sử dụng, không chạy lại import trên đó. Vào MySQL Workbench với quyền tạo schema thích hợp và chạy từng file:

1. database/db_nguoi_dung.sql
2. database/db_khu_vuc.sql
3. database/db_dich_benh.sql
4. database/db_ca_benh.sql

Mỗi file thiết lập schema tương ứng và tạo bảng. File người dùng seed ba vai trò; không có tài khoản hay bệnh nhân mặc định.

`db_canh_bao.sql` và `db_vung_dich.sql` là schema bổ sung được giữ từ repository gốc; không có service tương ứng trong 5 service đang có và không bắt buộc để chạy bộ service này.

Sau khi hệ thống chạy, tạo tài khoản thử nghiệm bằng giao diện đăng ký; chỉ trên môi trường demo mới, người quản trị DB có quyền hợp lệ có thể đổi tài khoản thử nghiệm cần dùng sang ADMIN theo email:

```sql
USE db_nguoi_dung;
UPDATE nguoi_dung SET maVaiTro = 1
WHERE email = 'admin-demo@example.com';
```

Thay email minh họa bằng email của tài khoản demo đã đăng ký. Đăng nhập lại để token phản ánh vai trò mới. Không áp dụng cho môi trường thực tế nếu chưa có phê duyệt.

## 4. Import địa giới (chỉ database demo mới)

Cấu hình EPIGRID_GEO_DB_* trỏ vào DB khu vực và dùng thông tin DB đã nạp. Tại root:

```powershell
npm ci
npm run import:tinh
npm run import:huyen
npm run import:xa
```

Thứ tự tỉnh → huyện → xã cần thiết vì khu vực cấp dưới tham chiếu cấp cha. Chỉ dùng bản GADM có sẵn khi được phép sử dụng/phân phối. Không chạy dữ liệu demo để cập nhật database thiệt hoặc coi ranh giới GADM 4.1 là địa giới hành chính hiện hành.

## 5. Chạy backend

Mở 5 terminal PowerShell tại thư mục gốc. Với mỗi terminal, chạy `. .\scripts\load-env.ps1` trước khi vào service tương ứng, sau đó sử dụng Maven Wrapper:

```powershell
cd backend/user-service
.\mvnw.cmd spring-boot:run
```

Làm tương tự với area-service, disease-service, case-service, cuối cùng api-gateway. Trên Linux/macOS dùng `./mvnw spring-boot:run` và chmod +x wrapper nếu cần. Port mặc định là 8081–8084, gateway 8080.

## 6. Chạy giao diện

```powershell
cd frontend/epigrid-ui
if (!(Test-Path .env)) { Copy-Item .env.example .env }
npm ci
npm run dev
```

Mở http://localhost:5173. Tệp frontend chỉ chứa URL công khai, tuyệt đối không đặt DB password/JWT secret trong biến VITE_*. Các biến Vite được đóng vào bundle lúc build; sửa biến thì chạy lại dev server/build.

Tạo bản build bằng `npm run build`; `npm run lint` dùng để rà soát. Quy tắc lint và các thư viện giữ như source ban đầu, có thể còn cảnh báo từ code cũ.

## 7. Docker tùy chọn

Root docker-compose.yml giữ 2 container như cũ, có bổ sung biến môi trường và Node 22 cho bước build frontend. Compose đọc .env của root:

```powershell
docker compose up --build
```

Cần MySQL trên host, database đã chuẩn bị; trên Windows Docker Desktop, host.docker.internal được dùng cho kết nối container-to-host. Các service còn lại và gateway vẫn phải chạy riêng. Linux cần cấu hình hostname host theo môi trường hoặc thay URL. Mẫu backend/disease-service/compose.yaml dành cho một MySQL demo độc lập khi cần; không khởi động đồng thời nếu cổng 3306 đang bận.

## 8. Kiểm tra sau khi cài đặt

Sử dụng dữ liệu giả lập để thử đăng ký/đăng nhập, phân quyền, danh mục dịch bệnh, khu vực, ca bệnh/ca tiếp xúc, dashboard, bản đồ và SMTP thử nghiệm nếu đã cấu hình. Chưa xác nhận runtime end-to-end trong đợt dọn dẹp này.
