# Ghi chú làm sạch repository

Nguồn tham chiếu: nhánh main của lalala0309/epigrid, commit fca47ba4db577f6e32d486b7b8f0d80fb49a72e3.

## Nội dung cập nhật

- README và 6 tài liệu về cài đặt, chức năng, database, sử dụng, mã nguồn và cập nhật; thay README Vite mặc định trong frontend.
- Thêm .gitignore, .editorconfig, .env.example gốc, .env.example frontend và scripts/load-env.ps1.
- Đưa DB user/password, SMTP, JWT secret, URL dịch vụ và cấu hình import ra biến môi trường. Mặc định vẫn dùng các cổng, đường dẫn API và schema cũ; luồng xác thực trực tiếp/fallback của user-service giữ nguyên.
- Tập trung URL frontend ở src/api/baseUrl.js; cấu hình URL gọi nội bộ của backend và gateway không đổi nghiệp vụ.
- Mặc định giảm log SQL/debug có thể ghi những thông tin không cần công khai; vẫn bật được từ môi trường để debug dữ liệu giả lập.
- Docker: giữ nguyên phạm vi 2 container của compose gốc; cấu hình DB/JWT và URL tới service chạy trên host. Frontend dùng Node 22 và npm ci; mẫu MySQL riêng của disease-service dùng MySQL 8.4 và biến môi trường (không nhúng mật khẩu). Không tạo hạ tầng triển khai mới.
- SQL: giữ 6 schema riêng, bỏ dump db.sql chứa dữ liệu vận hành; với 4 schema chính bỏ DROP TABLE, bỏ bộ đếm AUTO_INCREMENT cũ, seed 3 role. Ưu tiên schema ca_tiep_xuc của file riêng vì có nguoiBaoCao. Không thay đổi DB đang dùng.
- Chuẩn hóa metadata package npm gốc, giữ các dependencies/lockfile; thêm script npm cho ba công cụ import.
- Thêm chú thích chức năng đầu 73 file Java/JS/JSX; không viết lại xử lý nghiệp vụ, layout hoặc các truy vấn nguồn.

## File đã loại bỏ

378 file thuộc node_modules/ được Git theo dõi trong bản trước. Chạy npm ci để tái lập dependencies theo lockfile.

16 file khác:

```text
.vscode/settings.json
hs_err_pid17572.log
hs_err_pid18508.log
hs_err_pid2408.log
replay_pid18508.log
backend/area-service/log.txt
frontend/package-lock.json
frontend/epigrid-ui/public/vite.svg
frontend/epigrid-ui/src/assets/react.svg
database/db.sql
frontend/epigrid-ui/public/geojson/import-tinh.js
frontend/epigrid-ui/public/geojson/import-huyen.js
frontend/epigrid-ui/public/geojson/import-xa.js
backend/area-service/src/main/resources/geojson/import-tinh.js
backend/area-service/src/main/resources/geojson/import-huyen.js
backend/area-service/src/main/resources/geojson/import-xa.js
```

Ba script chuẩn vẫn giữ trong geojson/. Các bản sao JSON địa giới được giữ ở tất cả đường dẫn gốc để tránh lỗi bản đồ hoặc tài nguyên. Thư viện, asset và các chức năng đang có không bị thay bằng bản mới.

## Cập nhật repository đã có (không mất Git)

1. Sao lưu source, môi trường và database thật riêng tư. Không commit các bản sao.
2. Chạy git status, kiểm tra đã lưu thay đổi đang làm. Tạo nhánh riêng hoặc cập nhật main theo quy trình của bạn.
3. Giải nén bản sạch ở thư mục tạm, đối chiếu và chép file vào repo cũ. Giữ nguyên .git và .env hiện có. Không chép đè database đang chạy.
4. Xóa đúng 16 file đã liệt kê sau khi sao lưu; việc chép file mới không tự xóa file cũ. Nếu node_modules đã bị track, bỏ theo dõi với git rm -r --cached node_modules tại root; có thể giữ node_modules local. Không chạy khi đang ở repo khác. Gitignore không tự bỏ theo dõi dữ liệu đã track.
5. Tạo/bổ sung biến môi trường root, và file .env riêng frontend; thiết lập DB, JWT, SMTP mới. Khi sử dụng DB vận hành, giữ nguyên database và chỉ cập nhật cấu hình kết nối. Không import các schema mới vào DB cũ.
6. Kiểm tra thay đổi:

```powershell
git status
git add -A
git diff --cached --stat
git diff --cached --check
git ls-files -- .env frontend/epigrid-ui/.env
```

Lệnh cuối không được hiển thị file .env thật. Rà soát kỹ các file sẽ commit trước khi push và tuyệt đối không force push nếu muốn giữ lịch sử.

Nếu repo local không có .git, giải pháp an toàn nhất là clone repo vào thư mục riêng, sau đó chép bản sạch vào clone (giữ .git); không tạo lịch sử hoàn toàn mới cho repo cũ.

## Bản portfolio công khai và bảo mật

Bản gốc có thông tin xác thực SMTP, DB, JWT và dữ liệu vận hành trong lịch sử cũ. Thu hồi/đổi các bí mật đó, không dùng lại. Chuyển repo gốc sang private nếu cần giữ lịch sử; tạo repo portfolio độc lập từ bản sạch, không mang .git cũ sang. Kiểm tra nội dung nhật ký commit trước khi công khai, tránh dữ liệu riêng và liên kết đến dữ liệu cũ. Đổi visibility không thu hồi các bản sao đã tải hoặc fork.

EpiGrid xử lý dữ liệu sức khỏe và vị trí. Các SecurityConfig hiện vẫn cho phép nhiều endpoint (permitAll), một số CORS còn rộng; các phần này và các quy tắc phân quyền, xử lý dữ liệu cá nhân chưa sửa vì cần đánh giá nghiệp vụ riêng. Không dùng repo làm hệ thống y tế public hoặc kết nối database thật khi chưa xử lý các vấn đề đó.

Giữ phiên bản Maven dependency gốc, kể cả Spring Boot SNAPSHOT ở area-service và case-service. Chưa xác minh khả năng tải snapshot/dependency hoặc chạy build, MySQL, SMTP, Docker và end-to-end. Rà soát tĩnh: 103 file Java được parser Java đọc không lỗi cú pháp (không kiểm tra dependency/type), 12 file JavaScript thuần qua node --check, JSON/YAML/XML hợp lệ, 9 GeoJSON giữ nguyên byte, các liên kết tài liệu và import tương đối frontend tồn tại. Chưa phân tích cú pháp JSX đầy đủ; không tuyên bố chạy production thành công.
