# EpiGrid UI

Frontend React/Vite của hệ thống EpiGrid. Giao diện người dùng, nhân viên quản lý, quản trị viên và các màn hình bản đồ.

## Chạy cục bộ

Yêu cầu Node.js 22 và npm, backend chạy đúng cổng (gateway 8080, user-service 8081).

```powershell
Copy-Item .env.example .env
npm ci
npm run dev
```

Nếu đã có .env riêng, không ghi đè. Tệp này chỉ chứa URL VITE_GATEWAY_URL và VITE_USER_SERVICE_URL, không được chứa thông tin xác thực riêng tư.

- `npm run build`: tạo bản build.
- `npm run lint`: kiểm tra theo cấu hình ESLint hiện có.
- `npm run preview`: xem bản build cục bộ.

Xem [README gốc](../../README.md) và [hướng dẫn cài đặt](../../docs/INSTALLATION.md).
