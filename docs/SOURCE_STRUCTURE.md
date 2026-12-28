# Tổ chức mã nguồn

```text
epigrid/
├── backend/
│   ├── api-gateway/        # Spring Cloud Gateway
│   ├── user-service/       # Người dùng, xác thực
│   ├── area-service/       # Khu vực, phân công
│   ├── disease-service/    # Danh mục dịch bệnh
│   └── case-service/       # Ca bệnh, tiếp xúc, thống kê
├── frontend/
│   └── epigrid-ui/         # React/Vite
│       ├── public/geojson/ # Dữ liệu địa giới bản đồ
│       └── src/            # API, router, pages, context, components
├── database/               # Schema cài mới
├── geojson/                # Dữ liệu và script import chuẩn
├── scripts/                # Nạp cấu hình môi trường PowerShell
├── docs/                   # Tài liệu dự án
├── .env.example
├── .gitignore
├── .editorconfig
├── docker-compose.yml
├── package.json
└── package-lock.json
```

Mỗi backend service giữ nguyên cấu trúc controller/service/repository/entity/dto/security/config hiện có. Maven Wrapper và test scaffold được giữ nguyên. Frontend vẫn theo các component và route hiện có; api/baseUrl.js chỉ tập trung cấu hình URL.

## Quy ước bảo trì

- Môi trường riêng lưu .env (không commit); các giá trị VITE_* phải công khai được.
- Chú thích đầu các file chức năng chính giải thích trách nhiệm. Không format hàng loạt JSX, Java, asset đã cung cấp.
- Giữ nguyên lockfile và phiên bản dependency, không commit node_modules, target, dist hay log.
- Dữ liệu bản đồ đang dùng ở nhiều đường dẫn: không xóa JSON đang được tham chiếu. Script import chuẩn chỉ ở geojson/; không nhúng script DB vào public frontend.
- Kiểm tra nguồn và điều khoản sử dụng dữ liệu, logo và hình trước khi đưa vào portfolio/public.
- Bảo vệ tài khoản và phân quyền backend trước mọi lần triển khai công khai.
