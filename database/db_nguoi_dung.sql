-- EpiGrid: cấu trúc cài đặt mới của db_nguoi_dung.
-- Không chứa dữ liệu người dùng/ca bệnh; không chạy trên database đang vận hành.
CREATE DATABASE IF NOT EXISTS `db_nguoi_dung` CHARACTER SET utf8mb4;
USE `db_nguoi_dung`;
SET NAMES utf8mb4;
SET @EPIGRID_OLD_FK_CHECKS=@@FOREIGN_KEY_CHECKS;
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE `nguoi_dung` (
  `maNguoiDung` int NOT NULL AUTO_INCREMENT,
  `maVaiTro` int NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `hoTen` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `viTri` point DEFAULT NULL,
  `trangThai` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`maNguoiDung`),
  UNIQUE KEY `UKmajqh5g4djy2tp3p9dvr64brp` (`email`),
  KEY `FK564xtp8gen4cht7nyr8pv2nv0` (`maVaiTro`),
  CONSTRAINT `FK564xtp8gen4cht7nyr8pv2nv0` FOREIGN KEY (`maVaiTro`) REFERENCES `vai_tro` (`maVaiTro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `nhan_vien_y_te` (
  `maNhanVien` varchar(255) NOT NULL,
  `maNguoiDung` int NOT NULL,
  PRIMARY KEY (`maNhanVien`),
  KEY `maNguoiDung` (`maNguoiDung`),
  CONSTRAINT `nhan_vien_y_te_ibfk_1` FOREIGN KEY (`maNguoiDung`) REFERENCES `nguoi_dung` (`maNguoiDung`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `vai_tro` (
  `maVaiTro` int NOT NULL AUTO_INCREMENT,
  `tenVaiTro` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`maVaiTro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ID vai trò giữ nguyên theo nghiệp vụ đăng ký/phân quyền.
INSERT INTO `vai_tro` (`maVaiTro`, `tenVaiTro`) VALUES (1,'ADMIN'),(2,'MANAGER'),(3,'USER');

SET FOREIGN_KEY_CHECKS=@EPIGRID_OLD_FK_CHECKS;
