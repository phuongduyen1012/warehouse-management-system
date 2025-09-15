-- phpMyAdmin SQL Dump
-- version 2.11.6
-- http://www.phpmyadmin.net
--
-- Serveur: localhost
-- Généré le : Dim 17 Décembre 2023 à 23:10
-- Version du serveur: 5.0.51
-- Version de PHP: 5.2.6

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Base de données: `ptud`
--

-- --------------------------------------------------------

--
-- Structure de la table `bienbanboithuongnvl`
--

CREATE TABLE `bienbanboithuongnvl` (
  `maBBBTNVL` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maPNNVL` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayLap` date NOT NULL,
  `tinhTrang` text character set utf8 collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maBBBTNVL`),
  KEY `maPNNVL` (`maPNNVL`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `bienbanboithuongnvl`
--

INSERT INTO `bienbanboithuongnvl` (`maBBBTNVL`, `maPNNVL`, `ngayLap`, `tinhTrang`) VALUES
('BBBTNVL01', 'PNNVL01', '2023-12-08', 'Đã cập nhật'),
('BBBTNVL02', 'PNNVL06', '2023-12-10', 'Chưa cập nhật');

-- --------------------------------------------------------

--
-- Structure de la table `bienbanboithuongtp`
--

CREATE TABLE `bienbanboithuongtp` (
  `maBBBTTP` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maPNTP` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayLap` date NOT NULL,
  `tinhTrang` text character set utf8 collate utf8_unicode_ci,
  PRIMARY KEY  (`maBBBTTP`),
  KEY `maPNHTV` (`maPNTP`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `bienbanboithuongtp`
--

INSERT INTO `bienbanboithuongtp` (`maBBBTTP`, `maPNTP`, `ngayLap`, `tinhTrang`) VALUES
('BBBTTP01', 'PNTP01', '2023-12-08', 'Chưa cập nhật'),
('BBBTTP02', 'PNTP02', '2023-12-09', 'Chưa cập nhật');

-- --------------------------------------------------------

--
-- Structure de la table `bienbankiemke`
--

CREATE TABLE `bienbankiemke` (
  `maBBKK` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maNVKK` char(10) character set utf8 collate utf8_unicode_ci default NULL,
  `ngayLapBB` date NOT NULL,
  `maKho` varchar(10) character set utf8 collate utf8_unicode_ci default NULL,
  PRIMARY KEY  (`maBBKK`),
  KEY `maNVKK` (`maNVKK`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `bienbankiemke`
--

INSERT INTO `bienbankiemke` (`maBBKK`, `maNVKK`, `ngayLapBB`, `maKho`) VALUES
('BBKKNVL01', 'NVKK01', '2023-11-04', NULL),
('BBKKNVL02', 'NVKK02', '2023-11-03', NULL),
('BBKKNVL06', 'null', '2023-12-06', NULL),
('BBKKNVL07', 'null', '2023-12-10', 'KNVL03'),
('BBKKNVL08', 'null', '2023-12-10', 'KNVL02'),
('BBKKNVL09', 'null', '2023-11-10', 'KNVL01'),
('BBKKNVL11', 'null', '2023-12-10', 'KNVL04'),
('BBKKNVL13', 'null', '2023-12-10', 'KNVL01'),
('BBKKTP03', 'NVKK05', '2023-11-01', NULL),
('BBKKTP04', 'NVKK06', '2023-11-02', NULL),
('BBKKTP05', 'null', '2023-12-04', NULL),
('BBKKTP10', 'null', '2023-12-10', 'KTP01'),
('BBKKTP12', 'null', '2023-12-10', 'KTP06');

-- --------------------------------------------------------

--
-- Structure de la table `bieumaunhap`
--

CREATE TABLE `bieumaunhap` (
  `maBMNhap` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maKho` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenNguoiGiao` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayNhap` date NOT NULL,
  `loaiNhap` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `trangThai` varchar(100) character set utf8 collate utf8_unicode_ci default NULL,
  PRIMARY KEY  (`maBMNhap`),
  KEY `FK_bieumaunhap_longuyenvatlieu` (`maKho`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `bieumaunhap`
--

INSERT INTO `bieumaunhap` (`maBMNhap`, `maKho`, `tenNguoiGiao`, `ngayNhap`, `loaiNhap`, `trangThai`) VALUES
('BMN01', 'KNVL01', 'Nguyễn Đăng Dương', '2023-09-25', 'Nguyên Vật Liệu', 'Đã lập phiếu'),
('BMN02', 'KTP01', 'Nguyễn Đăng Dương', '2023-10-10', 'Thành Phẩm', 'Đã lập phiếu'),
('BMN03', 'KNVL03', 'Trần Minh Thuận', '2023-09-20', 'Nguyên Vật Liệu', 'Đã lập phiếu'),
('BMN04', 'KTP02', 'Trần Minh Thuận', '2023-10-11', 'Thành Phẩm', 'Đã lập phiếu'),
('BMN05', 'KNVL04', 'Nguyễn Đăng Dương', '2022-09-30', 'Nguyên Vật Liệu', 'Đã lập phiếu'),
('BMN06', 'KTP03', 'Nguyễn Đăng Dương', '2023-10-12', 'Thành phẩm', 'Đã lập phiếu'),
('BMN07', 'KNVL02', 'Trần Minh Thuận', '2023-09-10', 'Nguyên Vật Liệu', 'Đã lập phiếu'),
('BMN08', 'KTP04', 'Lê Vũ Trang Đài', '2023-10-06', 'Thành Phẩm', 'Đã lập phiếu'),
('BMN09', 'KNVL02', 'Lê Hải Đăng', '2023-10-06', 'Nguyên Vật Liệu', 'Đã lập phiếu'),
('BMN10', 'KTP05', 'Lê Vũ Trang Đài', '2023-10-06', 'Thành Phẩm', 'Đã lập phiếu'),
('BMN11', 'KNVL03', 'Nguyễn Thụy Minh Trang', '2023-10-06', 'Nguyên Vật Liệu', 'Đã lập phiếu'),
('BMN12', 'KTP06', 'Nguyễn Thụy Minh Trang', '2023-10-07', 'Thành Phẩm', 'Đã lập phiếu'),
('BMN13', 'KNVL02', 'Lê Vũ Trang Đài', '2023-12-14', 'Nguyên Vật Liệu', 'Đã lập phiếu'),
('BMN14', 'KTP03', 'Lê Vũ Trang Đài', '2023-12-15', 'Thành Phẩm', ''),
('BMN15', 'KNVL04', 'Lê Hải Đăng', '2023-12-16', 'Nguyên Vật Liệu', 'Đã lập phiếu'),
('BMN16', 'KTP02', 'Lê Hải Đăng', '2023-12-14', 'Thành Phẩm', ''),
('BMN17', 'KNVL02', 'Tô Hải Đăng', '2023-11-23', 'Nguyên Vật Liệu', NULL),
('BMN18', 'KNVL03', 'Vũ Xuân Ca', '2023-11-23', 'Nguyên Vật Liệu', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `bieumauxuat`
--

CREATE TABLE `bieumauxuat` (
  `maBMXuat` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maKho` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayXuat` date NOT NULL,
  `loaiXuat` tinytext character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenNguoiNhan` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `trangThai` varchar(100) character set utf8 collate utf8_unicode_ci default NULL,
  PRIMARY KEY  (`maBMXuat`),
  KEY `FK_bieumauxuat_longuyenvatlieu` (`maKho`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `bieumauxuat`
--

INSERT INTO `bieumauxuat` (`maBMXuat`, `maKho`, `ngayXuat`, `loaiXuat`, `tenNguoiNhan`, `trangThai`) VALUES
('BMX01', 'KNVL01', '2023-09-30', 'Nguyên Vật Liệu', 'Đinh Hữu Khang', 'Đã lập phiếu'),
('BMX02', 'KTP02', '2023-11-30', 'Thành phẩm', 'Đinh Hữu Khang', 'Đã lập phiếu'),
('BMX03', 'KNVL02', '2023-10-01', 'Nguyên Vật Liệu', 'Mã Hàn Quốc', 'Đã lập phiếu'),
('BMX04', 'KTP01', '2023-11-30', 'Thành Phẩm', 'Nguyễn Văn A', 'Đã lập phiếu'),
('BMX05', 'KNVL02', '2023-10-01', 'Nguyên Vật Liệu', 'Mã Hàn Quốc', 'Đã lập phiếu'),
('BMX06', 'KTP03', '2023-11-30', 'Thành Phẩm', 'Nguyễn Văn A', 'Đã lập phiếu'),
('BMX07', 'KNVL04', '2023-09-20', 'Nguyên Vật Liệu', 'Mã Hàn Quốc', 'Đã lập phiếu'),
('BMX08', 'KTP04', '2023-11-30', 'Thành Phẩm', 'Mã Hàn Quốc', 'Đã lập phiếu'),
('BMX09', 'KNVL03', '2023-11-24', 'Nguyên Vật Liệu', 'Nguyễn Văn B', 'Đã lập phiếu'),
('BMX10', 'KTP05', '2023-11-29', 'Thành Phẩm', 'Nguyễn Thị Tuyết Hoa', ''),
('BMX11', 'KNVL01', '2023-12-15', 'Nguyên Vật Liệu', 'Nguyễn Thị Tuyết Hoa', 'Đã lập phiếu'),
('BMX12', 'KTP06', '2023-12-15', 'Thành Phẩm', 'Đinh Hữu Khang', NULL),
('BMX13', 'KNVL04', '2023-09-28', 'Nguyên Vật Liệu', 'Nguyễn Thị Tuyết Hoa', NULL),
('BMX15', 'KNVL01', '2023-10-01', 'Nguyên vật liệu', 'Đặng Thị Thiện Hảo', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `chitietbbbtnvl`
--

CREATE TABLE `chitietbbbtnvl` (
  `maCTBBBTNVL` int(10) NOT NULL auto_increment,
  `maBBBTNVL` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maLoNVL` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `soLuongThucTe` int(11) NOT NULL,
  `lyDo` text character set utf8 collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maCTBBBTNVL`),
  KEY `maBBBTNVL` (`maBBBTNVL`,`maLoNVL`),
  KEY `chitietbbbtnvl_ibfk_12` (`maLoNVL`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=16 ;

--
-- Contenu de la table `chitietbbbtnvl`
--

INSERT INTO `chitietbbbtnvl` (`maCTBBBTNVL`, `maBBBTNVL`, `maLoNVL`, `soLuongThucTe`, `lyDo`) VALUES
(1, 'BBBTNVL01', 'LNVL02', 25, 'Thiếu sản phẩm'),
(14, 'BBBTNVL02', 'LNVL10', 100, 'quá hạn'),
(15, 'BBBTNVL02', 'LNVL11', 52, 'thiếu 48 sp');

-- --------------------------------------------------------

--
-- Structure de la table `chitietbbbttp`
--

CREATE TABLE `chitietbbbttp` (
  `maCTBBBTTP` int(10) NOT NULL auto_increment,
  `maBBBTTP` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maLoTP` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `soLuongThucTe` int(11) NOT NULL,
  `lyDo` text character set utf8 collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maCTBBBTTP`),
  KEY `maBBBTTP` (`maBBBTTP`,`maLoTP`),
  KEY `chitietbbbttp_ibfk_1` (`maLoTP`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Contenu de la table `chitietbbbttp`
--

INSERT INTO `chitietbbbttp` (`maCTBBBTTP`, `maBBBTTP`, `maLoTP`, `soLuongThucTe`, `lyDo`) VALUES
(3, 'BBBTTP02', 'LTP05', 76, 'sai sl'),
(4, 'BBBTTP02', 'LTP06', 55, 'giao thiếu\r\n'),
(5, 'BBBTTP01', 'LTP10', 100, 'quá hạn\r\n');

-- --------------------------------------------------------

--
-- Structure de la table `chitietbbnvl`
--

CREATE TABLE `chitietbbnvl` (
  `maCTBBNVL` int(10) NOT NULL auto_increment,
  `maBBKK` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maLoNVL` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `ghiChu` text character set utf8 collate utf8_unicode_ci,
  PRIMARY KEY  (`maCTBBNVL`),
  KEY `maBBKK` (`maBBKK`,`maLoNVL`),
  KEY `chitietbbnvl_ibfk_2` (`maLoNVL`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Contenu de la table `chitietbbnvl`
--

INSERT INTO `chitietbbnvl` (`maCTBBNVL`, `maBBKK`, `maLoNVL`, `ghiChu`) VALUES
(1, 'BBKKNVL01', 'LNVL02', 'hết hạn nè'),
(2, 'BBKKNVL02', 'LNVL05', 'quá hạn'),
(3, 'BBKKNVL07', 'LNVL07', 'lỗi'),
(4, 'BBKKNVL08', 'LNVL19', 'daa'),
(5, 'BBKKNVL09', 'LNVL01', 'hết hạn'),
(6, 'BBKKNVL11', 'LNVL13', 'quoc'),
(7, 'BBKKNVL13', 'LNVL02', 'quá hạn');

-- --------------------------------------------------------

--
-- Structure de la table `chitietbbtp`
--

CREATE TABLE `chitietbbtp` (
  `maCTBBTP` int(10) NOT NULL auto_increment,
  `maBBKK` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maLoTP` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `ghiChu` text character set utf8 collate utf8_unicode_ci,
  PRIMARY KEY  (`maCTBBTP`),
  KEY `maBBKK` (`maBBKK`,`maLoTP`),
  KEY `chitietbbtp_ibfk_2` (`maLoTP`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Contenu de la table `chitietbbtp`
--

INSERT INTO `chitietbbtp` (`maCTBBTP`, `maBBKK`, `maLoTP`, `ghiChu`) VALUES
(1, 'BBKKTP03', 'LTP01', 'quá hạn nè'),
(2, 'BBKKTP04', 'LTP05', 'hết hạn'),
(3, 'BBKKTP05', 'LTP01', 'sl tồn 50'),
(4, 'BBKKTP10', 'LTP01', 'lỗi sp'),
(5, 'BBKKTP12', 'LTP21', 'hết hạn');

-- --------------------------------------------------------

--
-- Structure de la table `chitietbieumaunhap`
--

CREATE TABLE `chitietbieumaunhap` (
  `maBMNhap` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenSanPham` tinytext character set utf8 collate utf8_unicode_ci NOT NULL,
  `donViTinh` tinytext character set utf8 collate utf8_unicode_ci NOT NULL,
  `soLuong` int(11) NOT NULL default '0',
  `ngaySanXuat` date default NULL,
  `ngayHetHan` date default NULL,
  KEY `FK__bieumaunhap` (`maBMNhap`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `chitietbieumaunhap`
--

INSERT INTO `chitietbieumaunhap` (`maBMNhap`, `tenSanPham`, `donViTinh`, `soLuong`, `ngaySanXuat`, `ngayHetHan`) VALUES
('BMN01', 'Sữa tươi', 'Gói', 11, NULL, NULL),
('BMN02', 'Bánh xốp', 'Gói', 11, '2011-10-10', '2013-11-11'),
('BMN05', 'Bơ đậu phộng', 'Hủ', 100, NULL, NULL),
('BMN06', 'Kẹo Mút Milkita', 'Cây', 11, '2012-12-12', '2023-12-12'),
('BMN14', 'Bánh quy', 'Hộp', 100, '2023-11-30', '2030-11-23'),
('BMN14', 'Kẹo bốn mùa', 'Gói', 80, '2023-11-24', '2027-11-24'),
('BMN14', 'Kẹo dẻo', 'Gói', 80, '2023-11-30', '2028-11-28'),
('BMN17', 'Muối', 'Gói', 100, NULL, NULL),
('BMN17', 'Chất tạo ngọt', 'Chai', 180, NULL, NULL),
('BMN01', 'Siro Dâu', 'Chai', 100, NULL, NULL),
('BMN03', 'Bột', 'Gói', 50, NULL, NULL),
('BMN03', 'Trứng Gà', 'Vỉ', 20, NULL, NULL),
('BMN07', 'Muối', 'Gói', 100, NULL, NULL),
('BMN07', 'Chất tạo ngọt', 'Gói', 100, NULL, NULL),
('BMN09', 'Màu thực vật', 'Chai', 100, NULL, NULL),
('BMN11', 'Trứng gà', 'Vỉ', 20, NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `chitietpnhtv`
--

CREATE TABLE `chitietpnhtv` (
  `maCTPNHTV` char(10) collate utf8_unicode_ci NOT NULL,
  `maPNHTV` char(10) collate utf8_unicode_ci NOT NULL,
  `maLoTP` char(10) collate utf8_unicode_ci NOT NULL,
  `lyDo` text collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maCTPNHTV`),
  KEY `maPNHTV` (`maPNHTV`,`maLoTP`),
  KEY `chitietpnhtv_ibfk_1` (`maLoTP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Contenu de la table `chitietpnhtv`
--


-- --------------------------------------------------------

--
-- Structure de la table `ctdmnvl`
--

CREATE TABLE `ctdmnvl` (
  `maCTDMNVL` char(10) collate utf8_unicode_ci NOT NULL,
  `maDonMuaNVL` char(10) collate utf8_unicode_ci NOT NULL,
  `maNguyenVatLieu` char(10) collate utf8_unicode_ci NOT NULL,
  `soLuong` int(11) NOT NULL,
  PRIMARY KEY  (`maCTDMNVL`),
  KEY `maDonMuaNVL` (`maDonMuaNVL`),
  KEY `maNguyenVatLieu` (`maNguyenVatLieu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Contenu de la table `ctdmnvl`
--


-- --------------------------------------------------------

--
-- Structure de la table `ctkhsx`
--

CREATE TABLE `ctkhsx` (
  `maCTKHSXTP` char(10) collate utf8_unicode_ci NOT NULL,
  `maThanhPham` char(10) collate utf8_unicode_ci NOT NULL,
  `soLuongTP` int(11) NOT NULL,
  `dvtTP` char(10) collate utf8_unicode_ci NOT NULL,
  `maKHSX` char(10) collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maCTKHSXTP`),
  KEY `maThanhPham` (`maThanhPham`),
  KEY `maKHSX` (`maKHSX`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Contenu de la table `ctkhsx`
--


-- --------------------------------------------------------

--
-- Structure de la table `ctkhsxnvl`
--

CREATE TABLE `ctkhsxnvl` (
  `maCTKHSXNVL` char(10) collate utf8_unicode_ci NOT NULL,
  `maNguyenVatLieu` char(10) collate utf8_unicode_ci NOT NULL,
  `soLuongNVL` int(11) NOT NULL,
  `dvtNVL` char(10) collate utf8_unicode_ci NOT NULL,
  `maKHSX` char(10) collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maCTKHSXNVL`),
  KEY `maNguyenVatLieu` (`maNguyenVatLieu`),
  KEY `maKHSX` (`maKHSX`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Contenu de la table `ctkhsxnvl`
--


-- --------------------------------------------------------

--
-- Structure de la table `donhang`
--

CREATE TABLE `donhang` (
  `maDonHang` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayDatHang` date NOT NULL,
  `tenKhachHang` char(50) character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayGiaoDuKien` date NOT NULL,
  `soDienThoai` char(30) character set utf8 collate utf8_unicode_ci NOT NULL,
  `diaChiGiaoHang` char(80) character set utf8 collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maDonHang`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `donhang`
--

INSERT INTO `donhang` (`maDonHang`, `ngayDatHang`, `tenKhachHang`, `ngayGiaoDuKien`, `soDienThoai`, `diaChiGiaoHang`) VALUES
('DH01', '2023-11-05', 'Dinh Huu Khang', '2023-12-31', '0123456789', '12 nguyen van bao go vap'),
('DH02', '2023-11-05', 'Bui Nguyen Phuong Duyen', '2023-12-31', '0123456789', '78 huynh khuong an'),
('DH03', '2023-11-05', 'Tuyet Hoa Nguyen', '2023-11-30', '0123456789', '78 huynh khuong an'),
('DH04', '2023-11-05', 'Thien Hao Dang', '2023-12-31', '0123456789', '78 le loi go vap'),
('DH05', '2023-11-05', 'Nguyen Dang Duong', '2023-11-30', '0123456789', '78 huynh khuong an gv'),
('DH06', '2023-11-05', 'Hai Dang Le', '2023-11-30', '0123456789', '72 le loi go vap tphcm');

-- --------------------------------------------------------

--
-- Structure de la table `donmuanvl`
--

CREATE TABLE `donmuanvl` (
  `maDonMuaNVL` char(10) collate utf8_unicode_ci NOT NULL,
  `maKeHoachSX` char(10) collate utf8_unicode_ci NOT NULL,
  `ngayLap` date NOT NULL,
  `tenNCC` text collate utf8_unicode_ci,
  `sdtNCC` char(10) collate utf8_unicode_ci default NULL,
  `ghiChu` text collate utf8_unicode_ci,
  `tenDonMuaNVL` char(50) collate utf8_unicode_ci NOT NULL,
  `tinhTrang` text collate utf8_unicode_ci NOT NULL,
  `trangThai` varchar(10) collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maDonMuaNVL`),
  KEY `maKeHoachSX` (`maKeHoachSX`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Contenu de la table `donmuanvl`
--

INSERT INTO `donmuanvl` (`maDonMuaNVL`, `maKeHoachSX`, `ngayLap`, `tenNCC`, `sdtNCC`, `ghiChu`, `tenDonMuaNVL`, `tinhTrang`, `trangThai`) VALUES
('DMNVL01', 'KHSX01', '2023-09-25', 'Nguyễn Thị tuyết Hoa', '0123456789', NULL, 'Đơn mua nguyên vật liệu 01', '', 'Đã xử lý'),
('DMNVL02', 'KHSX02', '2023-09-20', 'Đặng Thị Thiện Hảo', '0123456789', NULL, 'Đơn mua nguyên vật liệu 02', '', 'Đã xử lý'),
('DMNVL03', 'KHSX03', '2023-09-30', 'Trần Hữu Phúc', '0123456789', NULL, 'Đơn mua nguyên vật liệu 03', '', 'Đã xử lý'),
('DMNVL04', 'KHSX04', '2023-09-10', 'Nguyễn Lê Mỹ Châu', '0123456789', NULL, 'Đơn mua nguyên vật liệu 04', '', 'Đã xử lý'),
('DMNVL05', 'KHSX05', '2023-10-06', 'Nguyễn Văn A', '0123456789', NULL, 'Đơn mua nguyên vật liệu 05', '', 'Đã xử lý'),
('DMNVL06', 'KHSX06', '2023-10-06', 'Trần Văn B', '0123456789', NULL, 'Đơn mua nguyên vật liệu 06', '', 'Đã xử lý');

-- --------------------------------------------------------

--
-- Structure de la table `ke`
--

CREATE TABLE `ke` (
  `maKe` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenKe` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `maKho` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `sucChua` int(11) NOT NULL,
  PRIMARY KEY  (`maKe`),
  KEY `maKho` (`maKho`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `ke`
--

INSERT INTO `ke` (`maKe`, `tenKe`, `maKho`, `sucChua`) VALUES
('K01-KNVL01', 'Kệ 01', 'KNVL01', 100),
('K01-KNVL02', 'Kệ 01', 'KNVL02', 100),
('K01-KNVL03', 'Kệ 01', 'KNVL03', 100),
('K01-KNVL04', 'Kệ 01', 'KNVL04', 100),
('K01-KTP01', 'Kệ 01', 'KTP01', 100),
('K01-KTP02', 'Kệ 01', 'KTP02', 100),
('K01-KTP03', 'Kệ 01', 'KTP03', 100),
('K01-KTP04', 'Kệ 01', 'KTP04', 100),
('K01-KTP05', 'Kệ 01', 'KTP05', 100),
('K01-KTP06', 'Kệ 01', 'KTP06', 100),
('K02-KNVL01', 'Kệ 02', 'KNVL01', 100),
('K02-KNVL02', 'Kệ 02', 'KNVL02', 100),
('K02-KNVL03', 'Kệ 02', 'KNVL03', 100),
('K02-KNVL04', 'Kệ 02', 'KNVL04', 100),
('K02-KTP01', 'Kệ 02', 'KTP01', 100),
('K02-KTP02', 'Kệ 02', 'KTP02', 100),
('K02-KTP03', 'Kệ 02', 'KTP03', 100),
('K02-KTP04', 'Kệ 02', 'KTP04', 100),
('K02-KTP05', 'Kệ 02', 'KTP05', 100),
('K02-KTP06', 'Kệ 02', 'KTP06', 100),
('K03-KNVL01', 'Kệ 03', 'KNVL01', 100),
('K03-KNVL02', 'Kệ 03', 'KNVL02', 100),
('K03-KNVL03', 'Kệ 03', 'KNVL03', 100),
('K03-KNVL04', 'Kệ 03', 'KNVL04', 100),
('K03-KTP01', 'Kệ 03', 'KTP01', 100),
('K03-KTP02', 'Kệ 03', 'KTP02', 100),
('K03-KTP03', 'Kệ 03', 'KTP03', 100),
('K03-KTP04', 'Kệ 03', 'KTP04', 100),
('K03-KTP05', 'Kệ 03', 'KTP05', 100),
('K03-KTP06', 'Kệ 03', 'KTP06', 100),
('K04-KNVL01', 'Kệ 04', 'KNVL01', 100),
('K04-KNVL02', 'Kệ 04', 'KNVL02', 100),
('K04-KNVL03', 'Kệ 04', 'KNVL03', 100),
('K04-KNVL04', 'Kệ 04', 'KNVL04', 100),
('K04-KTP01', 'Kệ 04', 'KTP01', 100),
('K04-KTP02', 'Kệ 04', 'KTP02', 100),
('K04-KTP03', 'Kệ 04', 'KTP03', 100),
('K04-KTP04', 'Kệ 04', 'KTP04', 100),
('K04-KTP05', 'Kệ 04', 'KTP05', 100),
('K04-KTP06', 'Kệ 04', 'KTP06', 100),
('K05-KNVL01', 'Kệ 05', 'KNVL01', 100),
('K05-KNVL02', 'Kệ 05', 'KNVL02', 100),
('K05-KNVL03', 'Kệ 05', 'KNVL03', 100),
('K05-KNVL04', 'Kệ 05', 'KNVL04', 100),
('K05-KTP01', 'Kệ 05', 'KTP01', 100),
('K05-KTP02', 'Kệ 05', 'KTP02', 100),
('K05-KTP03', 'Kệ 05', 'KTP03', 100),
('K05-KTP04', 'Kệ 05', 'KTP04', 100),
('K05-KTP05', 'Kệ 05', 'KTP05', 100),
('K05-KTP06', 'Kệ 05', 'KTP06', 100),
('K06-KNVL01', 'Kệ 06', 'KNVL01', 100),
('K06-KNVL02', 'Kệ 06', 'KNVL02', 100),
('K06-KNVL03', 'Kệ 06', 'KNVL03', 100),
('K06-KNVL04', 'Kệ 06', 'KNVL04', 100),
('K06-KTP01', 'Kệ 06', 'KTP01', 100),
('K06-KTP02', 'Kệ 06', 'KTP02', 100),
('K06-KTP03', 'Kệ 06', 'KTP03', 100),
('K06-KTP04', 'Kệ 06', 'KTP04', 100),
('K06-KTP05', 'Kệ 06', 'KTP05', 100),
('K06-KTP06', 'Kệ 06', 'KTP06', 100),
('K07-KNVL01', 'Kệ 07', 'KNVL01', 100),
('K07-KNVL02', 'Kệ 07', 'KNVL02', 100),
('K07-KNVL03', 'Kệ 07', 'KNVL03', 100),
('K07-KNVL04', 'Kệ 07', 'KNVL04', 100),
('K07-KTP01', 'Kệ 07', 'KTP01', 100),
('K07-KTP02', 'Kệ 07', 'KTP02', 100),
('K07-KTP03', 'Kệ 07', 'KTP03', 100),
('K07-KTP04', 'Kệ 07', 'KTP04', 100),
('K07-KTP05', 'Kệ 07', 'KTP05', 100),
('K07-KTP06', 'Kệ 07', 'KTP06', 100),
('K08-KNVL01', 'Kệ 08', 'KNVL01', 100),
('K08-KNVL02', 'Kệ 08', 'KNVL02', 100),
('K08-KNVL03', 'Kệ 08', 'KNVL03', 100),
('K08-KNVL04', 'Kệ 08', 'KNVL04', 100),
('K08-KTP01', 'Kệ 08', 'KTP01', 100),
('K08-KTP02', 'Kệ 08', 'KTP02', 100),
('K08-KTP03', 'Kệ 08', 'KTP03', 100),
('K08-KTP04', 'Kệ 08', 'KTP04', 100),
('K08-KTP05', 'Kệ 08', 'KTP05', 100),
('K08-KTP06', 'Kệ 08', 'KTP06', 100),
('K09-KNVL01', 'Kệ 09', 'KNVL01', 100),
('K09-KNVL02', 'Kệ 09', 'KNVL02', 100),
('K09-KNVL03', 'Kệ 09', 'KNVL03', 100),
('K09-KNVL04', 'Kệ 09', 'KNVL04', 100),
('K09-KTP01', 'Kệ 09', 'KTP01', 100),
('K09-KTP02', 'Kệ 09', 'KTP02', 100),
('K09-KTP03', 'Kệ 09', 'KTP03', 100),
('K09-KTP04', 'Kệ 09', 'KTP04', 100),
('K09-KTP05', 'Kệ 09', 'KTP05', 100),
('K09-KTP06', 'Kệ 09', 'KTP06', 100),
('K10-KNVL01', 'Kệ 10', 'KNVL01', 100),
('K10-KNVL02', 'Kệ 10', 'KNVL02', 100),
('K10-KNVL03', 'Kệ 10', 'KNVL03', 100),
('K10-KNVL04', 'Kệ 10', 'KNVL04', 100),
('K10-KTP01', 'Kệ 10', 'KTP01', 100),
('K10-KTP02', 'Kệ 10', 'KTP02', 100),
('K10-KTP03', 'Kệ 10', 'KTP03', 100),
('K10-KTP04', 'Kệ 10', 'KTP04', 100),
('K10-KTP05', 'Kệ 10', 'KTP05', 100),
('K10-KTP06', 'Kệ 10', 'KTP06', 100);

-- --------------------------------------------------------

--
-- Structure de la table `kehoachsx`
--

CREATE TABLE `kehoachsx` (
  `maKeHoachSX` char(10) collate utf8_unicode_ci NOT NULL,
  `ngayBatDau` date NOT NULL,
  `ngayKetThuc` date NOT NULL,
  `ngayLap` date NOT NULL,
  `tenKeHoachSX` text collate utf8_unicode_ci NOT NULL,
  `tinhTrang` varchar(10) collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maKeHoachSX`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Contenu de la table `kehoachsx`
--

INSERT INTO `kehoachsx` (`maKeHoachSX`, `ngayBatDau`, `ngayKetThuc`, `ngayLap`, `tenKeHoachSX`, `tinhTrang`) VALUES
('KHSX01', '2023-09-29', '2023-10-10', '2023-09-29', 'Kế hoạch sản xuất 01', ''),
('KHSX02', '2023-10-01', '2023-10-10', '2023-09-30', 'Kế hoạch sản xuất 02', ''),
('KHSX03', '2023-10-01', '2023-10-12', '2023-10-01', 'Kế hoạch sản xuất 03', ''),
('KHSX04', '2023-09-20', '2023-10-05', '2023-09-19', 'Kế hoạch sản xuất 04', ''),
('KHSX05', '2023-09-28', '2023-10-05', '2023-09-28', 'Kế hoạch sản xuất 05', ''),
('KHSX06', '2023-10-01', '2023-11-18', '2023-10-30', 'Kế hoạch sản xuất 06', '');

-- --------------------------------------------------------

--
-- Structure de la table `kho`
--

CREATE TABLE `kho` (
  `maKho` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maNVKho` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenKho` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `diaChiKho` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `dungLuongKhoToiDa` int(11) default NULL,
  `tinhTrangKho` text character set utf8 collate utf8_unicode_ci,
  `soLuongKe` int(11) default NULL,
  PRIMARY KEY  (`maKho`),
  KEY `maNVKho` (`maNVKho`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `kho`
--

INSERT INTO `kho` (`maKho`, `maNVKho`, `tenKho`, `diaChiKho`, `dungLuongKhoToiDa`, `tinhTrangKho`, `soLuongKe`) VALUES
('KNVL01', 'NVK01', 'Kho Nguyên Vật Liệu 01', 'Quận 4, Gò Vấp', 500, 'Hoạt động', 10),
('KNVL02', 'NVK01', 'Kho Nguyên Vật Liệu 02', 'Phường 15, Gò Vấp', 500, 'Hoạt động', 10),
('KNVL03', 'NVK01', 'Kho Nguyên Vật Liệu 03', 'Phường 15, Gò Vấp', 500, 'Hoạt động', 10),
('KNVL04', 'NVK01', 'Kho Nguyên Vật Liệu 04', 'Phường 15, Gò Vấp', 500, 'Hoạt động', 10),
('KTP01', 'NVK02', 'Kho Thành Phẩm 01', 'Phường 15, Gò Vấp', 500, 'Hoạt động', 10),
('KTP02', 'NVK02', 'Kho Thành Phẩm 02', 'Phường 15, Gò Vấp', 500, 'Hoạt động', 10),
('KTP03', 'NVK02', 'Kho Thành Phẩm 03', 'Phường 15, Gò Vấp', 500, 'Hoạt động', 10),
('KTP04', 'NVK03', 'Kho Thành Phẩm 04', 'Phường 15, Gò Vấp', 500, 'Hoạt động', 10),
('KTP05', 'NVK03', 'Kho Thành Phẩm 05', 'Phường 15, Gò Vấp', 500, 'Hoạt động', 10),
('KTP06', 'NVK03', 'Kho Thành Phẩm 06', 'Phường 15, Gò Vấp', 500, 'Hoạt động', 10);

-- --------------------------------------------------------

--
-- Structure de la table `longuyenvatlieu`
--

CREATE TABLE `longuyenvatlieu` (
  `maLoNVL` char(10) collate utf8_unicode_ci NOT NULL,
  `maNguyenVatLieu` char(10) collate utf8_unicode_ci NOT NULL,
  `maBMNhap` char(10) collate utf8_unicode_ci default NULL,
  `maKe` char(10) collate utf8_unicode_ci NOT NULL,
  `maPNNVL` char(10) collate utf8_unicode_ci default NULL,
  `maPXNVL` char(10) collate utf8_unicode_ci default NULL,
  `soLuong` int(11) default NULL,
  `NSX` date NOT NULL,
  `NHH` date NOT NULL,
  `maBMXuat` char(10) collate utf8_unicode_ci default NULL,
  `maPhieuYCXNVL` char(10) collate utf8_unicode_ci default NULL,
  `maDonMuaNVL` char(10) collate utf8_unicode_ci default NULL,
  `maKeHoachSX` char(10) collate utf8_unicode_ci default NULL,
  `ghiChu` text collate utf8_unicode_ci,
  PRIMARY KEY  (`maLoNVL`),
  KEY `maKe` (`maKe`),
  KEY `maNguyenVatLieu` (`maNguyenVatLieu`),
  KEY `maPNNVL` (`maPNNVL`),
  KEY `maPXNVL` (`maPXNVL`),
  KEY `FK_longuyenvatlieu_bieumaunhap` (`maBMNhap`),
  KEY `FK_longuyenvatlieu_bieumauxuat` (`maBMXuat`),
  KEY `maKeHoachSX` (`maKeHoachSX`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Contenu de la table `longuyenvatlieu`
--

INSERT INTO `longuyenvatlieu` (`maLoNVL`, `maNguyenVatLieu`, `maBMNhap`, `maKe`, `maPNNVL`, `maPXNVL`, `soLuong`, `NSX`, `NHH`, `maBMXuat`, `maPhieuYCXNVL`, `maDonMuaNVL`, `maKeHoachSX`, `ghiChu`) VALUES
('LNVL01', 'NVL01', 'BMN01', 'K01-KNVL01', 'PNNVL01', 'PXNVL01', 100, '2023-07-01', '2023-12-20', 'BMX01', 'PYCXNVL01', 'DMNVL01', 'KHSX01', ''),
('LNVL02', 'NVL02', 'BMN01', 'K02-KNVL01', 'PNNVL01', NULL, 25, '2023-07-02', '2023-12-22', NULL, NULL, 'DMNVL01', NULL, 'Thiếu sản phẩm'),
('LNVL03', 'NVL03', 'BMN01', 'K03-KNVL01', 'PNNVL01', 'PXNVL01', 100, '2023-07-11', '2024-11-22', 'BMX01', 'PYCXNVL01', 'DMNVL01', 'KHSX01', ''),
('LNVL04', 'NVL01', 'BMN01', 'K04-KNVL01', 'PNNVL01', NULL, 100, '2023-07-01', '2024-11-20', NULL, NULL, 'DMNVL01', NULL, ''),
('LNVL05', 'NVL02', 'BMN01', 'K05-KNVL01', 'PNNVL01', 'PXNVL01', 100, '2023-07-02', '2024-11-29', 'BMX01', 'PYCXNVL01', 'DMNVL01', 'KHSX01', ''),
('LNVL06', 'NVL03', 'BMN01', 'K06-KNVL01', 'PNNVL01', NULL, 100, '2023-07-11', '2024-11-22', NULL, NULL, 'DMNVL01', NULL, ''),
('LNVL07', 'NVL07', 'BMN03', 'K01-KNVL03', 'PNNVL02', NULL, 100, '2023-07-01', '2024-11-20', NULL, NULL, 'DMNVL02', NULL, ''),
('LNVL08', 'NVL07', 'BMN03', 'K02-KNVL03', 'PNNVL02', 'PXNVL02', 100, '2023-07-02', '2024-11-29', 'BMX03', 'PYCXNVL02', 'DMNVL02', 'KHSX02', ''),
('LNVL09', 'NVL08', 'BMN03', 'K03-KNVL03', 'PNNVL02', NULL, 100, '2023-07-11', '2024-11-22', 'BMX03', 'PYCXNVL02', 'DMNVL02', 'KHSX02', ''),
('LNVL10', 'NVL08', 'BMN11', 'K04-KNVL03', 'PNNVL06', 'PXNVL06', 100, '2023-07-01', '2024-11-20', 'BMX11', 'PYCXNVL06', 'DMNVL06', 'KHSX06', ''),
('LNVL11', 'NVL09', 'BMN11', 'K05-KNVL03', 'PNNVL06', NULL, 100, '2023-07-02', '2024-11-29', NULL, NULL, 'DMNVL06', NULL, ''),
('LNVL12', 'NVL09', 'BMN11', 'K06-KNVL03', 'PNNVL06', 'PXNVL06', 100, '2023-07-11', '2024-11-22', 'BMX11', 'PYCXNVL06', 'DMNVL06', 'KHSX06', ''),
('LNVL13', 'NVL10', 'BMN05', 'K01-KNVL04', 'PNNVL03', 'PXNVL03', 100, '2023-07-01', '2024-11-20', 'BMX05', 'PYCXNVL03', 'DMNVL03', 'KHSX03', ''),
('LNVL14', 'NVL10', 'BMN05', 'K02-KNVL04', 'PNNVL03', NULL, 100, '2023-07-02', '2024-11-29', NULL, NULL, 'DMNVL03', NULL, ''),
('LNVL15', 'NVL11', 'BMN05', 'K03-KNVL04', 'PNNVL03', 'PXNVL03', 100, '2023-07-11', '2024-11-22', 'BMX05', 'PYCXNVL03', 'DMNVL03', 'KHSX03', ''),
('LNVL16', 'NVL11', 'BMN15', 'K04-KNVL04', 'PNNVL08', NULL, 100, '2023-07-01', '2024-11-20', NULL, NULL, 'DMNVL08', NULL, ''),
('LNVL17', 'NVL12', 'BMN15', 'K05-KNVL04', 'PNNVL08', NULL, 100, '2023-07-02', '2024-11-29', NULL, NULL, 'DMNVL08', NULL, ''),
('LNVL18', 'NVL12', 'BMN15', 'K06-KNVL04', 'PNNVL08', NULL, 100, '2023-07-11', '2024-11-22', NULL, NULL, 'DMNVL08', NULL, ''),
('LNVL19', 'NVL10', 'BMN07', 'K01-KNVL02', 'PNNVL04', NULL, 100, '2023-07-01', '2024-11-20', NULL, NULL, 'DMNVL04', NULL, ''),
('LNVL20', 'NVL11', 'BMN09', 'K02-KNVL02', 'PNNVL05', 'PXNVL05', 100, '2023-07-02', '2024-11-29', 'BMX09', 'PYCXNVL05', 'DMNVL05', 'KHSX05', ''),
('LNVL21', 'NVL12', 'BMN13', 'K03-KNVL02', 'PNNVL07', NULL, 100, '2023-07-11', '2024-11-22', NULL, NULL, 'DMNVL07', NULL, ''),
('LNVL22', 'NVL10', 'BMN13', 'K04-KNVL02', 'PNNVL07', NULL, 100, '2023-07-01', '2024-11-20', NULL, NULL, 'DMNVL07', NULL, ''),
('LNVL23', 'NVL11', 'BMN07', 'K05-KNVL02', 'PNNVL04', 'PXNVL04', 100, '2023-07-02', '2024-11-29', 'BMX07', 'PYCXNVL04', 'DMNVL04', 'KHSX04', ''),
('LNVL24', 'NVL12', 'BMN09', 'K06-KNVL02', 'PNNVL05', NULL, 100, '2023-07-11', '2024-11-22', 'BMX13', NULL, 'DMNVL05', NULL, ''),
('LNVL25', 'NVL10', 'BMN13', 'K07-KNVL02', 'PNNVL07', NULL, 100, '2023-07-01', '2024-11-20', 'BMX13', NULL, 'DMNVL07', NULL, ''),
('LNVL26', 'NVL11', 'BMN07', 'K08-KNVL02', 'PNNVL04', NULL, 100, '2023-07-02', '2024-11-29', 'BMX13', NULL, 'DMNVL04', NULL, ''),
('LNVL27', 'NVL12', 'BMN09', 'K09-KNVL02', 'PNNVL05', 'PXNVL05', 100, '2023-07-11', '2024-11-22', 'BMX09', 'PYCXNVL05', 'DMNVL05', 'KHSX05', '');

-- --------------------------------------------------------

--
-- Structure de la table `lothanhpham`
--

CREATE TABLE `lothanhpham` (
  `maLoTP` char(10) collate utf8_unicode_ci NOT NULL,
  `maThanhPham` char(10) collate utf8_unicode_ci NOT NULL,
  `maBMNhap` char(10) collate utf8_unicode_ci default NULL,
  `maKe` char(10) collate utf8_unicode_ci NOT NULL,
  `maPNTP` char(10) collate utf8_unicode_ci default NULL,
  `maPXTP` char(10) collate utf8_unicode_ci default NULL,
  `soLuong` int(11) default NULL,
  `NSX` date NOT NULL,
  `NHH` date NOT NULL,
  `maBMXuat` char(10) collate utf8_unicode_ci default NULL,
  `maPhieuYCXTP` char(10) collate utf8_unicode_ci default NULL,
  `maDonMuaTP` char(10) collate utf8_unicode_ci default NULL,
  `maPhieuYCNTP` char(10) collate utf8_unicode_ci default NULL,
  `maKeHoachSX` char(10) collate utf8_unicode_ci default NULL,
  `ghiChu` varchar(200) collate utf8_unicode_ci default NULL,
  `maDonHang` char(10) collate utf8_unicode_ci default NULL,
  PRIMARY KEY  (`maLoTP`),
  KEY `maKe` (`maKe`),
  KEY `maPNTP` (`maPNTP`),
  KEY `maPXTP` (`maPXTP`),
  KEY `maThanhPham` (`maThanhPham`),
  KEY `FK_lothanhpham_bieumaunhap` (`maBMNhap`),
  KEY `FK_lothanhpham_bieumauxuat` (`maBMXuat`),
  KEY `maPhieuYCNTP` (`maPhieuYCNTP`),
  KEY `maKeHoachSX` (`maKeHoachSX`),
  KEY `maDonHang` (`maDonHang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Contenu de la table `lothanhpham`
--

INSERT INTO `lothanhpham` (`maLoTP`, `maThanhPham`, `maBMNhap`, `maKe`, `maPNTP`, `maPXTP`, `soLuong`, `NSX`, `NHH`, `maBMXuat`, `maPhieuYCXTP`, `maDonMuaTP`, `maPhieuYCNTP`, `maKeHoachSX`, `ghiChu`, `maDonHang`) VALUES
('LTP01', 'TP01', 'BMN02', 'K01-KTP01', 'PNTP01', 'PXTP01', 25, '2023-10-01', '2023-12-19', 'BMX02', NULL, NULL, 'PYCNTP01', 'KHSX01', 'Giao thiếu sp', 'DH01'),
('LTP02', 'TP01', 'BMN02', 'K02-KTP01', 'PNTP01', NULL, 56, '2023-10-02', '2023-12-20', NULL, NULL, NULL, 'PYCNTP01', 'KHSX01', 'giao thiếu sp\r\n', 'DH02'),
('LTP03', 'TP02', 'BMN02', 'K03-KTP01', 'PNTP01', 'PXTP01', 100, '2023-10-03', '2024-11-22', 'BMX02', NULL, NULL, 'PYCNTP01', 'KHSX01', '', 'DH02'),
('LTP04', 'TP02', 'BMN02', 'K04-KTP01', 'PNTP01', NULL, 100, '2023-10-04', '2024-11-20', NULL, NULL, NULL, 'PYCNTP01', 'KHSX01', '', 'DH01'),
('LTP05', 'TP03', 'BMN04', 'K01-KTP02', 'PNTP02', 'PXTP02', 100, '2023-10-02', '2024-11-29', 'BMX04', NULL, NULL, 'PYCNTP02', 'KHSX02', '', 'DH03'),
('LTP06', 'TP03', 'BMN04', 'K02-KTP02', 'PNTP02', NULL, 100, '2023-10-10', '2024-11-22', NULL, NULL, NULL, 'PYCNTP02', 'KHSX02', '', 'DH05'),
('LTP07', 'TP04', 'BMN04', 'K03-KTP02', 'PNTP02', 'PXTP02', 100, '2023-10-01', '2024-11-20', 'BMX04', NULL, NULL, 'PYCNTP02', 'KHSX02', '', 'DH06'),
('LTP08', 'TP04', 'BMN04', 'K04-KTP02', 'PNTP02', NULL, 100, '2023-10-02', '2024-11-29', NULL, NULL, NULL, 'PYCNTP02', 'KHSX02', '', 'DH04'),
('LTP09', 'TP05', 'BMN06', 'K01-KTP03', 'PNTP03', 'PXTP03', 100, '2023-10-11', '2024-11-22', 'BMX06', NULL, NULL, 'PYCNTP03', 'KHSX03', '', 'DH05'),
('LTP10', 'TP05', 'BMN06', 'K02-KTP03', 'PNTP03', NULL, 100, '2023-10-06', '2024-11-20', NULL, NULL, NULL, 'PYCNTP03', 'KHSX03', '', 'DH05'),
('LTP11', 'TP06', 'BMN06', 'K03-KTP03', 'PNTP03', 'PXTP03', 100, '2023-10-07', '2024-11-29', 'BMX06', NULL, NULL, 'PYCNTP03', 'KHSX03', '', 'DH03'),
('LTP12', 'TP06', 'BMN06', 'K04-KTP03', 'PNTP03', NULL, 100, '2023-10-11', '2024-11-22', NULL, NULL, NULL, 'PYCNTP03', 'KHSX03', '', 'DH06'),
('LTP13', 'TP07', 'BMN08', 'K01-KTP04', 'PNTP04', 'PXTP04', 100, '2023-09-29', '2025-11-13', 'BMX08', NULL, NULL, 'PYCNTP04', 'KHSX04', '', 'DH03'),
('LTP14', 'TP07', 'BMN08', 'K02-KTP04', 'PNTP04', NULL, 100, '2023-09-30', '2025-11-13', NULL, NULL, NULL, 'PYCNTP04', 'KHSX04', '', 'DH04'),
('LTP15', 'TP08', 'BMN08', 'K03-KTP04', 'PNTP04', 'PXTP04', 100, '2023-10-04', '2024-11-22', 'BMX08', NULL, NULL, 'PYCNTP04', 'KHSX04', '', 'DH01'),
('LTP16', 'TP08', 'BMN08', 'K04-KTP04', 'PNTP04', NULL, 100, '2023-10-05', '2024-11-20', NULL, NULL, NULL, 'PYCNTP04', 'KHSX04', '', NULL),
('LTP17', 'TP09', 'BMN10', 'K02-KTP05', 'PNTP05', NULL, 100, '2023-10-02', '2024-11-29', 'BMX10', NULL, NULL, 'PYCNTP05', 'KHSX05', '', 'DH02'),
('LTP18', 'TP09', 'BMN10', 'K03-KTP05', 'PNTP05', NULL, 100, '2023-10-01', '2024-11-22', 'BMX10', NULL, NULL, 'PYCNTP05', 'KHSX05', '', NULL),
('LTP19', 'TP10', 'BMN10', 'K01-KTP05', 'PNTP05', NULL, 100, '2023-10-03', '2024-11-20', 'BMX10', NULL, NULL, 'PYCNTP05', 'KHSX05', '', NULL),
('LTP20', 'TP10', 'BMN10', 'K04-KTP05', 'PNTP05', NULL, 100, '2023-10-04', '2024-11-29', 'BMX10', NULL, NULL, 'PYCNTP05', 'KHSX05', '', NULL),
('LTP21', 'TP11', 'BMN12', 'K01-KTP06', 'PNTP06', NULL, 100, '2023-10-05', '2024-11-22', NULL, NULL, NULL, 'PYCNTP06', 'KHSX06', '', NULL),
('LTP22', 'TP11', 'BMN12', 'K02-KTP06', 'PNTP06', NULL, 100, '2023-10-05', '2024-11-20', NULL, NULL, NULL, 'PYCNTP06', 'KHSX06', '', NULL),
('LTP23', 'TP12', 'BMN12', 'K03-KTP06', 'PNTP06', NULL, 100, '2023-10-05', '2024-11-29', NULL, NULL, NULL, 'PYCNTP06', 'KHSX06', '', NULL),
('LTP24', 'TP12', 'BMN12', 'K04-KTP06', 'PNTP06', NULL, 100, '2023-10-05', '2024-11-22', NULL, NULL, NULL, 'PYCNTP06', 'KHSX06', '', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `nguyenvatlieu`
--

CREATE TABLE `nguyenvatlieu` (
  `maNguyenVatLieu` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenNguyenVatLieu` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `donViTinh` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `soLuongTonnvl` int(11) default NULL,
  `anh` varchar(200) character set utf8 collate utf8_unicode_ci NOT NULL,
  `soLuongDonMua` int(11) NOT NULL,
  `status` int(11) NOT NULL default '1',
  PRIMARY KEY  (`maNguyenVatLieu`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `nguyenvatlieu`
--

INSERT INTO `nguyenvatlieu` (`maNguyenVatLieu`, `tenNguyenVatLieu`, `donViTinh`, `soLuongTonnvl`, `anh`, `soLuongDonMua`, `status`) VALUES
('NVL01', 'Sữa tươi', 'Gói', 120, 'suatuoi.jpg', 0, 1),
('NVL02', 'Đường', 'Gói', 150, 'duong.jpg', 0, 1),
('NVL03', 'Siro Dâu', 'Chai', 200, 'sirodau.jpg', 0, 1),
('NVL04', 'Muối', 'Gói', 120, 'duong.jpg', 0, 1),
('NVL05', 'Chất tạo ngọt', 'Gói', 120, 'chattaongot.jpg', 0, 1),
('NVL06', 'Màu thực vật', 'Chai', 140, 'mauthucvat.jpg', 0, 1),
('NVL07', 'Bột ', 'Gói', 120, 'bot.jpg', 0, 1),
('NVL08', 'Trứng gà', 'Vỉ', 120, 'trungga.jpg', 0, 1),
('NVL09', 'Chocolate', 'Hộp', 120, 'chocolate.jpg', 0, 1),
('NVL10', 'Ớt bột', 'Gói', 120, 'otbot.jpg', 0, 1),
('NVL11', 'Bơ đậu phộng', 'Hủ', 120, 'bodauphong.jpg', 0, 1),
('NVL12', 'Mứt dâu', 'Hủ', 120, 'mutdau.jpg', 0, 1);

-- --------------------------------------------------------

--
-- Structure de la table `nhanvienkho`
--

CREATE TABLE `nhanvienkho` (
  `maNhanVien` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenNVKho` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `sDT` char(12) character set utf8 collate utf8_unicode_ci NOT NULL,
  `eMail` char(50) character set utf8 collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maNhanVien`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `nhanvienkho`
--

INSERT INTO `nhanvienkho` (`maNhanVien`, `tenNVKho`, `sDT`, `eMail`) VALUES
('NVK01', 'Nguyễn Thị Tuyết Hoa', '0338459237', 'tuyethoant2016@gmail.com'),
('NVK02', 'Lê Hạnh Hải Đăng', '0833109609', 'lehanhhaidang@gmail.com'),
('NVK03', 'Đặng Thị Thiện Hảo', '0123456789', 'abc@gmail.com');

-- --------------------------------------------------------

--
-- Structure de la table `nhanvienkiemke`
--

CREATE TABLE `nhanvienkiemke` (
  `maNVKK` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maKho` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenNVKK` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `soDienThoai` char(12) character set utf8 collate utf8_unicode_ci NOT NULL,
  `eMail` char(50) character set utf8 collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maNVKK`),
  KEY `maKho` (`maKho`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `nhanvienkiemke`
--

INSERT INTO `nhanvienkiemke` (`maNVKK`, `maKho`, `tenNVKK`, `soDienThoai`, `eMail`) VALUES
('NVKK01', 'KNVL01', 'Bùi Nguyễn Phương Duyên', '0373046136', 'bnpd@gmail.com'),
('NVKK02', 'KNVL02', 'Nguyễn Thị An', '0956479561', 'an@gmail.com'),
('NVKK03', 'KNVL03', 'Lê Phương Ân', '0365987431', 'ann@gmail.com'),
('NVKK04', 'KNVL04', 'Lê Thanh Hà', '0989479941', 'ha@gmail.com'),
('NVKK05', 'KTP01', 'Phan Thị Linh', '0374987131', 'linh@gmail.com'),
('NVKK06', 'KTP02', 'Phạm Nguyễn Như', '0985179933', 'nhu@gmail.com'),
('NVKK07', 'KTP03', 'Nguyễn Tấn Đạt', '0372283331', 'dat@gmail.com'),
('NVKK08', 'KTP04', 'Hà Thanh Mai', '0989977745', 'mai@gmail.com'),
('NVKK09', 'KTP05', 'Lê Thị B', '0375583771', 'bb@gmail.com'),
('NVKK10', 'KTP06', 'Bùi Thị Hương', '0387496851', 'huong@gmail.com');

-- --------------------------------------------------------

--
-- Structure de la table `phieunhanhangtrave`
--

CREATE TABLE `phieunhanhangtrave` (
  `maPNHTV` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayLapPhieu` date NOT NULL,
  `lyDoTraHang` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `maDonHang` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maPNHTV`),
  KEY `maDonHang` (`maDonHang`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `phieunhanhangtrave`
--

INSERT INTO `phieunhanhangtrave` (`maPNHTV`, `ngayLapPhieu`, `lyDoTraHang`, `maDonHang`) VALUES
('PNHTV01', '2023-12-04', 'khách không có ở nhà', 'DH01'),
('PNHTV02', '2023-12-04', 'khách về quê', 'DH02');

-- --------------------------------------------------------

--
-- Structure de la table `phieunnvl`
--

CREATE TABLE `phieunnvl` (
  `maPNNVL` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maKho` char(10) character set utf8 collate utf8_unicode_ci default NULL,
  `maNVKho` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenNguoiGiao` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayNhap` date NOT NULL,
  `ngayLap` date NOT NULL,
  PRIMARY KEY  (`maPNNVL`),
  KEY `maNVKho` (`maNVKho`),
  KEY `maKho` (`maKho`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `phieunnvl`
--

INSERT INTO `phieunnvl` (`maPNNVL`, `maKho`, `maNVKho`, `tenNguoiGiao`, `ngayNhap`, `ngayLap`) VALUES
('PNNVL01', 'KNVL01', 'NVK01', 'Nguyễn Đăng Dương', '2023-09-25', '2023-09-25'),
('PNNVL02', 'KNVL03', 'NVK01', 'Trần Minh Thuận', '2023-09-20', '2023-09-20'),
('PNNVL03', 'KNVL04', 'NVK01', 'Nguyễn Đăng Dương', '2023-09-30', '2023-09-29'),
('PNNVL04', 'KNVL02', 'NVK01', 'Trần Minh Thuận', '2023-09-10', '2023-09-10'),
('PNNVL05', 'KNVL02', 'NVK01', 'Lê Hải Đăng', '2023-10-06', '2023-10-05'),
('PNNVL06', 'KNVL03', 'NVK01', 'Nguyễn Thụy Minh Trang', '2023-10-06', '2023-10-06');

-- --------------------------------------------------------

--
-- Structure de la table `phieuntp`
--

CREATE TABLE `phieuntp` (
  `maPNTP` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maKho` char(10) character set utf8 collate utf8_unicode_ci default NULL,
  `maNVKho` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenNguoiGiao` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayNhap` date NOT NULL,
  `ngayLap` date NOT NULL,
  PRIMARY KEY  (`maPNTP`),
  KEY `maNVKho` (`maNVKho`),
  KEY `maKho` (`maKho`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `phieuntp`
--

INSERT INTO `phieuntp` (`maPNTP`, `maKho`, `maNVKho`, `tenNguoiGiao`, `ngayNhap`, `ngayLap`) VALUES
('PNTP01', 'KTP01', 'NVK02', 'Nguyễn Đăng Dương', '2023-10-10', '2023-10-10'),
('PNTP02', 'KTP02', 'NVK02', 'Trần Minh Thuận', '2023-10-11', '2023-10-09'),
('PNTP03', 'KTP03', 'NVK02', 'Nguyễn Đăng Dương', '2023-10-12', '2023-10-12'),
('PNTP04', 'KTP04', 'NVK03', 'Lê Vũ Trang Đài', '2023-10-06', '2023-10-05'),
('PNTP05', 'KTP05', 'NVK03', 'Lê Vũ Trang Đài', '2023-10-06', '2023-10-06'),
('PNTP06', 'KTP06', 'NVK03', 'Nguyễn Thụy Minh Trang', '2023-10-07', '2023-10-06'),
('PNTP07', 'KTP03', 'NVK03', 'Lê Vũ Trang Đài', '2023-12-15', '2023-11-23');

-- --------------------------------------------------------

--
-- Structure de la table `phieuxnvl`
--

CREATE TABLE `phieuxnvl` (
  `maPXNVL` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maKho` char(10) character set utf8 collate utf8_unicode_ci default NULL,
  `maNVKho` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenNguoiNhan` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayXuat` date NOT NULL,
  `ngayLap` date NOT NULL,
  PRIMARY KEY  (`maPXNVL`),
  KEY `maNVKho` (`maNVKho`),
  KEY `maKho` (`maKho`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `phieuxnvl`
--

INSERT INTO `phieuxnvl` (`maPXNVL`, `maKho`, `maNVKho`, `tenNguoiNhan`, `ngayXuat`, `ngayLap`) VALUES
('PXNVL01', 'KNVL01', 'NVK01', 'Đinh Hữu Khang', '2023-09-30', '2023-09-30'),
('PXNVL02', 'KNVL02', 'NVK01', 'Mã Hàn Quốc', '2023-10-01', '2023-10-01'),
('PXNVL03', 'KNVL02', 'NVK01', 'Mã Hàn Quốc', '2023-10-01', '2023-10-01'),
('PXNVL04', 'KNVL04', 'NVK01', 'Nguyễn Văn A', '2023-09-20', '2023-09-20'),
('PXNVL05', 'KNVL03', 'NVK01', 'Đặng Thị Thiện Hảo', '2023-10-01', '2023-10-01'),
('PXNVL06', 'KNVL01', 'NVK01', 'Nguyễn Thị Tuyết Hoa', '2023-09-28', '2023-09-27');

-- --------------------------------------------------------

--
-- Structure de la table `phieuxtp`
--

CREATE TABLE `phieuxtp` (
  `maPXTP` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `maKho` char(10) character set utf8 collate utf8_unicode_ci default NULL,
  `maNVKho` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenNguoiNhan` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `ngayXuat` date NOT NULL,
  `ngayLap` date NOT NULL,
  PRIMARY KEY  (`maPXTP`),
  KEY `maNVKho` (`maNVKho`),
  KEY `maKho` (`maKho`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `phieuxtp`
--

INSERT INTO `phieuxtp` (`maPXTP`, `maKho`, `maNVKho`, `tenNguoiNhan`, `ngayXuat`, `ngayLap`) VALUES
('PXTP01', 'KTP02', 'NVK02', 'Đinh Hữu Khang', '2023-11-30', '2023-11-30'),
('PXTP02', 'KTP01', 'NVK02', 'Nguyễn Văn A', '2023-11-30', '2023-11-30'),
('PXTP03', 'KTP03', 'NVK02', 'Nguyễn Văn A', '2023-11-30', '2023-11-30'),
('PXTP04', 'KTP04', 'NVK03', 'Mã Hàn Quốc', '2023-11-30', '2023-11-30'),
('PXTP05', 'KTP05', 'NVK03', 'Nguyễn Thị Tuyết Hoa', '2023-11-29', '2023-11-23');

-- --------------------------------------------------------

--
-- Structure de la table `phieuycntp`
--

CREATE TABLE `phieuycntp` (
  `maPhieuYCNTP` char(10) collate utf8_unicode_ci NOT NULL,
  `ghiChu` text collate utf8_unicode_ci,
  `tinhTrang` text collate utf8_unicode_ci NOT NULL,
  `ngayYC` date NOT NULL,
  `ngayDuyet` date NOT NULL,
  `tenPhieuYCNTP` text collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maPhieuYCNTP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Contenu de la table `phieuycntp`
--

INSERT INTO `phieuycntp` (`maPhieuYCNTP`, `ghiChu`, `tinhTrang`, `ngayYC`, `ngayDuyet`, `tenPhieuYCNTP`) VALUES
('PYCNTP01', NULL, 'Duyệt', '2023-09-04', '2023-09-05', 'Phiếu yêu cầu nhập thành phẩm 01'),
('PYCNTP02', NULL, 'Duyệt', '2023-09-06', '2023-09-06', 'Phiếu yêu cầu nhập thành phẩm 02'),
('PYCNTP03', NULL, 'Duyệt', '2023-09-09', '2023-09-09', 'Phiếu yêu cầu nhập thành phẩm 03'),
('PYCNTP04', NULL, 'Duyệt', '2023-09-17', '2023-09-18', 'Phiếu yêu cầu nhập thành phẩm 04'),
('PYCNTP05', NULL, 'Duyệt', '2023-09-19', '2023-09-19', 'Phiếu yêu cầu nhập thành phẩm 05'),
('PYCNTP06', NULL, 'Duyệt', '2023-10-01', '2023-10-01', 'Phiếu yêu cầu nhập thành phẩm 06');

-- --------------------------------------------------------

--
-- Structure de la table `phieuycxnvl`
--

CREATE TABLE `phieuycxnvl` (
  `maYCXNVL` char(10) collate utf8_unicode_ci NOT NULL,
  `ghichu` text collate utf8_unicode_ci,
  `tinhTrang` text collate utf8_unicode_ci NOT NULL,
  `ngayYC` date NOT NULL,
  `ngayDuyet` date NOT NULL,
  `tenPhieuYCXNVL` text collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`maYCXNVL`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Contenu de la table `phieuycxnvl`
--

INSERT INTO `phieuycxnvl` (`maYCXNVL`, `ghichu`, `tinhTrang`, `ngayYC`, `ngayDuyet`, `tenPhieuYCXNVL`) VALUES
('PYCXNVL01', NULL, 'Duyệt', '2023-10-30', '2023-10-29', 'Phiếu yêu cầu xuất nguyên vật liệu 01'),
('PYCXNVL02', 'hahaha', 'Từ chối', '2023-10-01', '2023-10-01', 'Phiếu yêu cầu xuất nguyên vật liệu 02'),
('PYCXNVL03', NULL, 'Duyệt ', '2023-10-01', '2023-10-01', 'Phiếu yêu cầu xuất nguyên vật liệu 03'),
('PYCXNVL04', NULL, 'Duyệt', '2023-09-20', '2023-09-19', 'Phiếu yêu cầu xuất nguyên vật liệu 04'),
('PYCXNVL05', NULL, 'Duyệt ', '2023-09-27', '2023-09-27', 'Phiếu yêu cầu xuất nguyên vật liệu 01'),
('PYCXNVL06', NULL, 'Duyệt', '2023-10-01', '2023-10-01', 'Phiếu yêu cầu xuất nguyên vật liệu 02');

-- --------------------------------------------------------

--
-- Structure de la table `taikhoan`
--

CREATE TABLE `taikhoan` (
  `username` char(30) character set utf8 collate utf8_unicode_ci NOT NULL,
  `password` char(30) character set utf8 collate utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `taikhoan`
--

INSERT INTO `taikhoan` (`username`, `password`) VALUES
('giamdoc', 'giamdoc123'),
('nhanvienkho', 'nhanvienkho123'),
('nhanvienkiemke', 'nhanvienkiemke123'),
('quanlykho', 'quanlykho123');

-- --------------------------------------------------------

--
-- Structure de la table `thanhpham`
--

CREATE TABLE `thanhpham` (
  `maThanhPham` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `tenThanhPham` text character set utf8 collate utf8_unicode_ci NOT NULL,
  `donViTinh` char(10) character set utf8 collate utf8_unicode_ci NOT NULL,
  `soLuongTon` int(11) default '0',
  `anh` varchar(200) character set utf8 collate utf8_unicode_ci NOT NULL,
  `status` int(11) NOT NULL default '1',
  PRIMARY KEY  (`maThanhPham`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `thanhpham`
--

INSERT INTO `thanhpham` (`maThanhPham`, `tenThanhPham`, `donViTinh`, `soLuongTon`, `anh`, `status`) VALUES
('TP01', 'Bánh quy', 'Hộp', 300, 'banhquy.jpg', 1),
('TP02', 'Kẹo bốn mùa', 'Gói', 162, 'keobonmua.jpg', 1),
('TP03', 'Bánh Chocopie', 'Gói', 29, 'banhchocopie.jpg', 1),
('TP04', 'Bánh xốp', 'Gói', 12, 'banhxop.jpg', 1),
('TP05', 'Kẹo Sữa', 'Bịt', 850, 'keosua.jpg', 1),
('TP06', 'Kẹo Mút Milkita', 'Bịt', 890, 'keomutmilkita.jpg', 1),
('TP07', 'Bánh trứng tươi', 'Gói', 120, 'banhtrung.jpg', 1),
('TP08', 'Bánh bông lan', 'Hộp', 120, 'banhbonglan.jpg', 1),
('TP09', 'Kẹo dẻo', 'Gói', 600, 'keodeo.jpg', 1),
('TP10', 'Kẹo Chocolate', 'Hộp', 1220, 'keochocolate.jpg', 1),
('TP11', 'Bánh mì tươi', 'Gói', 100, 'banhmituoi.jpg', 1),
('TP12', 'Xúc xích', 'Gói', 100, 'xucxich.jpg', 1);

--
-- Contraintes pour les tables exportées
--

--
-- Contraintes pour la table `bienbanboithuongnvl`
--
ALTER TABLE `bienbanboithuongnvl`
  ADD CONSTRAINT `bienbanboithuongnvl_ibfk_1` FOREIGN KEY (`maPNNVL`) REFERENCES `phieunnvl` (`maPNNVL`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `bienbanboithuongtp`
--
ALTER TABLE `bienbanboithuongtp`
  ADD CONSTRAINT `bienbanboithuongtp_ibfk_1` FOREIGN KEY (`maPNTP`) REFERENCES `phieuntp` (`maPNTP`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `bieumaunhap`
--
ALTER TABLE `bieumaunhap`
  ADD CONSTRAINT `FK_bieumaunhap_kho` FOREIGN KEY (`maKho`) REFERENCES `kho` (`maKho`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `bieumauxuat`
--
ALTER TABLE `bieumauxuat`
  ADD CONSTRAINT `FK_bieumauxuat_kho` FOREIGN KEY (`maKho`) REFERENCES `kho` (`maKho`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `chitietbbbtnvl`
--
ALTER TABLE `chitietbbbtnvl`
  ADD CONSTRAINT `chitietbbbtnvl_ibfk_11` FOREIGN KEY (`maBBBTNVL`) REFERENCES `bienbanboithuongnvl` (`maBBBTNVL`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `chitietbbbtnvl_ibfk_12` FOREIGN KEY (`maLoNVL`) REFERENCES `longuyenvatlieu` (`maLoNVL`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `chitietbbbttp`
--
ALTER TABLE `chitietbbbttp`
  ADD CONSTRAINT `chitietbbbttp_ibfk_1` FOREIGN KEY (`maLoTP`) REFERENCES `lothanhpham` (`maLoTP`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `chitietbbbttp_ibfk_11` FOREIGN KEY (`maBBBTTP`) REFERENCES `bienbanboithuongtp` (`maBBBTTP`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `chitietbbnvl`
--
ALTER TABLE `chitietbbnvl`
  ADD CONSTRAINT `chitietbbnvl_ibfk_1` FOREIGN KEY (`maBBKK`) REFERENCES `bienbankiemke` (`maBBKK`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `chitietbbnvl_ibfk_2` FOREIGN KEY (`maLoNVL`) REFERENCES `longuyenvatlieu` (`maLoNVL`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `chitietbbtp`
--
ALTER TABLE `chitietbbtp`
  ADD CONSTRAINT `chitietbbtp_ibfk_1` FOREIGN KEY (`maBBKK`) REFERENCES `bienbankiemke` (`maBBKK`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `chitietbbtp_ibfk_2` FOREIGN KEY (`maLoTP`) REFERENCES `lothanhpham` (`maLoTP`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `chitietbieumaunhap`
--
ALTER TABLE `chitietbieumaunhap`
  ADD CONSTRAINT `FK__bieumaunhap` FOREIGN KEY (`maBMNhap`) REFERENCES `bieumaunhap` (`maBMNhap`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `chitietpnhtv`
--
ALTER TABLE `chitietpnhtv`
  ADD CONSTRAINT `chitietpnhtv_ibfk_1` FOREIGN KEY (`maLoTP`) REFERENCES `lothanhpham` (`maLoTP`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `chitietpnhtv_ibfk_2` FOREIGN KEY (`maPNHTV`) REFERENCES `phieunhanhangtrave` (`maPNHTV`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `ctdmnvl`
--
ALTER TABLE `ctdmnvl`
  ADD CONSTRAINT `ctdmnvl_ibfk_1` FOREIGN KEY (`maDonMuaNVL`) REFERENCES `donmuanvl` (`maDonMuaNVL`),
  ADD CONSTRAINT `ctdmnvl_ibfk_2` FOREIGN KEY (`maNguyenVatLieu`) REFERENCES `nguyenvatlieu` (`maNguyenVatLieu`);

--
-- Contraintes pour la table `ctkhsx`
--
ALTER TABLE `ctkhsx`
  ADD CONSTRAINT `ctkhsx_ibfk_1` FOREIGN KEY (`maThanhPham`) REFERENCES `thanhpham` (`maThanhPham`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ctkhsx_ibfk_2` FOREIGN KEY (`maKHSX`) REFERENCES `kehoachsx` (`maKeHoachSX`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `ctkhsxnvl`
--
ALTER TABLE `ctkhsxnvl`
  ADD CONSTRAINT `ctkhsxnvl_ibfk_1` FOREIGN KEY (`maNguyenVatLieu`) REFERENCES `nguyenvatlieu` (`maNguyenVatLieu`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ctkhsxnvl_ibfk_2` FOREIGN KEY (`maKHSX`) REFERENCES `kehoachsx` (`maKeHoachSX`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `donmuanvl`
--
ALTER TABLE `donmuanvl`
  ADD CONSTRAINT `donmuanvl_ibfk_1` FOREIGN KEY (`maKeHoachSX`) REFERENCES `kehoachsx` (`maKeHoachSX`) ON DELETE CASCADE;

--
-- Contraintes pour la table `ke`
--
ALTER TABLE `ke`
  ADD CONSTRAINT `ke_ibfk_1` FOREIGN KEY (`maKho`) REFERENCES `kho` (`maKho`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `kho`
--
ALTER TABLE `kho`
  ADD CONSTRAINT `kho_ibfk_1` FOREIGN KEY (`maNVKho`) REFERENCES `nhanvienkho` (`maNhanVien`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `longuyenvatlieu`
--
ALTER TABLE `longuyenvatlieu`
  ADD CONSTRAINT `FK_longuyenvatlieu_bieumaunhap` FOREIGN KEY (`maBMNhap`) REFERENCES `bieumaunhap` (`maBMNhap`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `FK_longuyenvatlieu_bieumauxuat` FOREIGN KEY (`maBMXuat`) REFERENCES `bieumauxuat` (`maBMXuat`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `longuyenvatlieu_ibfk_1` FOREIGN KEY (`maNguyenVatLieu`) REFERENCES `nguyenvatlieu` (`maNguyenVatLieu`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `longuyenvatlieu_ibfk_2` FOREIGN KEY (`maKe`) REFERENCES `ke` (`maKe`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `longuyenvatlieu_ibfk_3` FOREIGN KEY (`maPXNVL`) REFERENCES `phieuxnvl` (`maPXNVL`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `longuyenvatlieu_ibfk_4` FOREIGN KEY (`maKeHoachSX`) REFERENCES `kehoachsx` (`maKeHoachSX`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `lothanhpham`
--
ALTER TABLE `lothanhpham`
  ADD CONSTRAINT `FK_lothanhpham_bieumaunhap` FOREIGN KEY (`maBMNhap`) REFERENCES `bieumaunhap` (`maBMNhap`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `FK_lothanhpham_bieumauxuat` FOREIGN KEY (`maBMXuat`) REFERENCES `bieumauxuat` (`maBMXuat`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lothanhpham_ibfk_1` FOREIGN KEY (`maThanhPham`) REFERENCES `thanhpham` (`maThanhPham`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lothanhpham_ibfk_2` FOREIGN KEY (`maKe`) REFERENCES `ke` (`maKe`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lothanhpham_ibfk_3` FOREIGN KEY (`maPNTP`) REFERENCES `phieuntp` (`maPNTP`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lothanhpham_ibfk_4` FOREIGN KEY (`maPXTP`) REFERENCES `phieuxtp` (`maPXTP`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lothanhpham_ibfk_5` FOREIGN KEY (`maPhieuYCNTP`) REFERENCES `phieuycntp` (`maPhieuYCNTP`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lothanhpham_ibfk_6` FOREIGN KEY (`maKeHoachSX`) REFERENCES `kehoachsx` (`maKeHoachSX`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `lothanhpham_ibfk_7` FOREIGN KEY (`maDonHang`) REFERENCES `donhang` (`maDonHang`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `nhanvienkiemke`
--
ALTER TABLE `nhanvienkiemke`
  ADD CONSTRAINT `nhanvienkiemke_ibfk_1` FOREIGN KEY (`maKho`) REFERENCES `kho` (`maKho`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `phieunhanhangtrave`
--
ALTER TABLE `phieunhanhangtrave`
  ADD CONSTRAINT `phieunhanhangtrave_ibfk_1` FOREIGN KEY (`maDonHang`) REFERENCES `donhang` (`maDonHang`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `phieunnvl`
--
ALTER TABLE `phieunnvl`
  ADD CONSTRAINT `phieunnvl_ibfk_1` FOREIGN KEY (`maKho`) REFERENCES `kho` (`maKho`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `phieuntp`
--
ALTER TABLE `phieuntp`
  ADD CONSTRAINT `phieuntp_ibfk_1` FOREIGN KEY (`maKho`) REFERENCES `kho` (`maKho`) ON DELETE CASCADE ON UPDATE CASCADE;
