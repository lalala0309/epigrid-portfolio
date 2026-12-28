// Các URL được thiết lập lúc build Vite, không chứa bí mật.
// Mặc định giữ nguyên cổng gateway và user-service của hệ thống.
export const GATEWAY_URL = (import.meta.env.VITE_GATEWAY_URL || "http://localhost:8080").replace(/\/+$/, "");
export const USER_SERVICE_URL = (import.meta.env.VITE_USER_SERVICE_URL || "http://localhost:8081").replace(/\/+$/, "");
