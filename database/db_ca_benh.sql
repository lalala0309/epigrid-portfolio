-- EpiGrid: cấu trúc cài đặt mới của db_ca_benh.
-- Không chứa dữ liệu người dùng/ca bệnh; không chạy trên database đang vận hành.
CREATE DATABASE IF NOT EXISTS `db_ca_benh` CHARACTER SET utf8mb4;
USE `db_ca_benh`;
SET NAMES utf8mb4;
SET @EPIGRID_OLD_FK_CHECKS=@@FOREIGN_KEY_CHECKS;
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE `ca_benh` (
  `maCaBenh` int NOT NULL AUTO_INCREMENT,
  `maBenhNhan` varchar(50) NOT NULL,
  `maDichBenh` int NOT NULL,
  `maKhuVuc` int NOT NULL,
  `nguoiBaoCao` int NOT NULL,
  `hoTen` varchar(100) NOT NULL COMMENT 'Họ và tên bệnh nhân',
  `soDienThoai` varchar(15) NOT NULL COMMENT 'Số điện thoại bệnh nhân',
  `ngaySinh` date NOT NULL COMMENT 'Ngày sinh bệnh nhân',
  `gioiTinh` enum('NAM','NU','KHAC') NOT NULL COMMENT 'Giới tính bệnh nhân',
  `ngayPhatHien` date NOT NULL,
  `tinhTrang` enum('DANG_MAC','DA_KHOI','TU_VONG') NOT NULL,
  `viTri` point NOT NULL /*!80003 SRID 4326 */,
  PRIMARY KEY (`maCaBenh`),
  UNIQUE KEY `maBenhNhan` (`maBenhNhan`),
  UNIQUE KEY `idx_cb_ma_benh_nhan` (`maBenhNhan`),
  SPATIAL KEY `idx_cb_vi_tri` (`viTri`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `ca_tiep_xuc` (
  `maCaTiepXuc` int NOT NULL AUTO_INCREMENT,
  `maCaBenh` int NOT NULL,
  `hoTen` varchar(100) NOT NULL COMMENT 'Họ và tên người tiếp xúc',
  `soDienThoai` varchar(15) NOT NULL COMMENT 'Số điện thoại người tiếp xúc',
  `ngaySinh` date NOT NULL COMMENT 'Ngày sinh người tiếp xúc',
  `gioiTinh` enum('NAM','NU','KHAC') NOT NULL COMMENT 'Giới tính người tiếp xúc',
  `ngayTiepXuc` date NOT NULL,
  `viTri` point NOT NULL /*!80003 SRID 4326 */,
  `mucDoNguyCo` enum('THAP','TRUNG_BINH','CAO') NOT NULL,
  `nguoiBaoCao` int NOT NULL,
  PRIMARY KEY (`maCaTiepXuc`),
  KEY `fk_ctx_cabenh` (`maCaBenh`),
  SPATIAL KEY `idx_ctx_vi_tri` (`viTri`),
  CONSTRAINT `fk_ctx_cabenh` FOREIGN KEY (`maCaBenh`) REFERENCES `ca_benh` (`maCaBenh`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SET FOREIGN_KEY_CHECKS=@EPIGRID_OLD_FK_CHECKS;
