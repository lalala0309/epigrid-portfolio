-- EpiGrid: cấu trúc cài đặt mới của db_dich_benh.
-- Không chứa dữ liệu người dùng/ca bệnh; không chạy trên database đang vận hành.
CREATE DATABASE IF NOT EXISTS `db_dich_benh` CHARACTER SET utf8mb4;
USE `db_dich_benh`;
SET NAMES utf8mb4;
SET @EPIGRID_OLD_FK_CHECKS=@@FOREIGN_KEY_CHECKS;
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE `dich_benh` (
  `maDichBenh` int NOT NULL AUTO_INCREMENT,
  `tenDichBenh` varchar(255) DEFAULT NULL,
  `moTaDichBenh` varchar(255) DEFAULT NULL,
  `maNhom` int DEFAULT NULL,
  PRIMARY KEY (`maDichBenh`),
  KEY `maNhom` (`maNhom`),
  CONSTRAINT `dich_benh_ibfk_1` FOREIGN KEY (`maNhom`) REFERENCES `nhom_nguy_hiem` (`maNhom`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `dich_benh_duong_lay` (
  `maDichBenh` int NOT NULL,
  `maDuongLay` int NOT NULL,
  PRIMARY KEY (`maDichBenh`,`maDuongLay`),
  KEY `maDuongLay` (`maDuongLay`),
  CONSTRAINT `dich_benh_duong_lay_ibfk_1` FOREIGN KEY (`maDichBenh`) REFERENCES `dich_benh` (`maDichBenh`),
  CONSTRAINT `dich_benh_duong_lay_ibfk_2` FOREIGN KEY (`maDuongLay`) REFERENCES `duong_lay` (`maDuongLay`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `dich_benh_trieu_chung` (
  `maDichBenh` int NOT NULL,
  `maTrieuChung` int NOT NULL,
  PRIMARY KEY (`maDichBenh`,`maTrieuChung`),
  KEY `maTrieuChung` (`maTrieuChung`),
  CONSTRAINT `dich_benh_trieu_chung_ibfk_1` FOREIGN KEY (`maDichBenh`) REFERENCES `dich_benh` (`maDichBenh`),
  CONSTRAINT `dich_benh_trieu_chung_ibfk_2` FOREIGN KEY (`maTrieuChung`) REFERENCES `trieu_chung` (`maTrieuChung`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `duong_lay` (
  `maDuongLay` int NOT NULL AUTO_INCREMENT,
  `tenDuongLay` varchar(255) DEFAULT NULL,
  `moTa` text,
  PRIMARY KEY (`maDuongLay`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `loai_tac_nhan` (
  `maLoaiTacNhan` int NOT NULL AUTO_INCREMENT,
  `tenLoaiTacNhan` varchar(255) DEFAULT NULL,
  `moTa` text,
  PRIMARY KEY (`maLoaiTacNhan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `nhom_nguy_hiem` (
  `maNhom` int NOT NULL AUTO_INCREMENT,
  `tenNhom` varchar(255) DEFAULT NULL,
  `moTa` text,
  PRIMARY KEY (`maNhom`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `tac_nhan` (
  `maTacNhan` int NOT NULL AUTO_INCREMENT,
  `tenTacNhan` varchar(255) DEFAULT NULL,
  `mota` text,
  `maLoaiTacNhan` int DEFAULT NULL,
  PRIMARY KEY (`maTacNhan`),
  KEY `maLoaiTacNhan` (`maLoaiTacNhan`),
  CONSTRAINT `tac_nhan_ibfk_1` FOREIGN KEY (`maLoaiTacNhan`) REFERENCES `loai_tac_nhan` (`maLoaiTacNhan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `tac_nhan_dich_benh` (
  `maTacNhan` int NOT NULL,
  `maDichBenh` int NOT NULL,
  PRIMARY KEY (`maTacNhan`,`maDichBenh`),
  KEY `maDichBenh` (`maDichBenh`),
  CONSTRAINT `tac_nhan_dich_benh_ibfk_1` FOREIGN KEY (`maTacNhan`) REFERENCES `tac_nhan` (`maTacNhan`),
  CONSTRAINT `tac_nhan_dich_benh_ibfk_2` FOREIGN KEY (`maDichBenh`) REFERENCES `dich_benh` (`maDichBenh`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `trieu_chung` (
  `maTrieuChung` int NOT NULL AUTO_INCREMENT,
  `tenTrieuChung` varchar(255) DEFAULT NULL,
  `moTa` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maTrieuChung`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SET FOREIGN_KEY_CHECKS=@EPIGRID_OLD_FK_CHECKS;
