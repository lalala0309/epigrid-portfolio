# Database và dữ liệu khởi tạo

Bốn schema hoạt động tương ứng bốn backend dữ liệu (gateway không có DB):

| Schema | Các bảng |
| --- | --- |
| db_nguoi_dung | nguoi_dung, nhan_vien_y_te, vai_tro |
| db_khu_vuc | khu_vuc, phan_cong_nhan_vien |
| db_dich_benh | dich_benh, dich_benh_duong_lay, dich_benh_trieu_chung, duong_lay, loai_tac_nhan, nhom_nguy_hiem, tac_nhan, tac_nhan_dich_benh, trieu_chung |
| db_ca_benh | ca_benh, ca_tiep_xuc |

Schema bổ sung từ dự án gốc: db_canh_bao (canh_bao, nguoi_nhan_canh_bao), db_vung_dich (cap_do_vung_dich, vung_dich, lich_su_vung_dich). Chưa có backend riêng tương ứng trong mã nguồn này.

## Quan hệ chính

- vai_tro → nguoi_dung → nhan_vien_y_te.
- khu_vuc có cấu trúc cha-con; phan_cong_nhan_vien lưu ID người dùng từ user-service.
- dich_benh liên kết nhom_nguy_hiem; các bảng trung gian nối bệnh với đường lây, triệu chứng, tác nhân.
- ca_tiep_xuc tham chiếu ca_benh. Ca bệnh chứa ID khu vực, danh mục bệnh và người báo cáo từ service khác.
- Vị trí không gian POINT được giữ nguyên, bao gồm định nghĩa SRID và spatial index gốc trong schema ca bệnh.

## Seed và hướng dẫn import

ID vai trò cố định theo code: 1 ADMIN, 2 MANAGER, 3 USER. Không seed tài khoản, mật khẩu, nhân viên, phân công, ca bệnh hoặc dữ liệu danh mục từ dump cũ. Tạo dữ liệu minh họa bằng giao diện sau khi cài mới.

Script import trong geojson/ dựng dữ liệu khu vực từ GADM theo thứ tự tỉnh, huyện, xã. Ba bản sao JSON được giữ ở đường dẫn gốc, public frontend và resource area-service để không thay đổi cấu hình/asset hiện hành.

## Giới hạn

Bản SQL dùng các schema tách sẵn có làm cơ sở, bỏ DROP TABLE và bộ đếm AUTO_INCREMENT từ dữ liệu cũ; giữ các CREATE TABLE, khóa, kiểu dữ liệu và index. Bản ca_tiep_xuc của schema riêng có nguoiBaoCao, nên giữ schema riêng thay vì dump tổng hợp cũ. Chỉ dùng cài đặt mới, không phải migration cho database tồn tại. Không import hoặc nâng cấp trực tiếp database chứa dữ liệu thực.
