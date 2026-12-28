-- EpiGrid: cấu trúc cài đặt mới của db_khu_vuc.
-- Không chứa dữ liệu người dùng/ca bệnh; không chạy trên database đang vận hành.
CREATE DATABASE IF NOT EXISTS `db_khu_vuc` CHARACTER SET utf8mb4;
USE `db_khu_vuc`;
SET NAMES utf8mb4;
SET @EPIGRID_OLD_FK_CHECKS=@@FOREIGN_KEY_CHECKS;
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE `khu_vuc` (
  `maKhuVuc` int NOT NULL AUTO_INCREMENT,
  `tenKhuVuc` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `capDo` enum('TINH','HUYEN','XA') COLLATE utf8mb4_unicode_ci NOT NULL,
  `maKhuVucCha` int DEFAULT NULL,
  `nguongCanhBao` int DEFAULT '0',
  `maGADM` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`maKhuVuc`),
  UNIQUE KEY `maGADM` (`maGADM`),
  KEY `fk_khuvuc_cha` (`maKhuVucCha`),
  CONSTRAINT `fk_khuvuc_cha` FOREIGN KEY (`maKhuVucCha`) REFERENCES `khu_vuc` (`maKhuVuc`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `phan_cong_nhan_vien` (
  `id` int NOT NULL AUTO_INCREMENT,
  `maKhuVuc` int NOT NULL,
  `maNguoiDung` int NOT NULL,
  `ngayPhanCong` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_pc_khuvuc` (`maKhuVuc`),
  CONSTRAINT `fk_pc_khuvuc` FOREIGN KEY (`maKhuVuc`) REFERENCES `khu_vuc` (`maKhuVuc`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS=@EPIGRID_OLD_FK_CHECKS;
