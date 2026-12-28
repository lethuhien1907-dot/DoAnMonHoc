-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 27, 2026 lúc 02:48 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `milkshop`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `bangsize`
--

CREATE TABLE `bangsize` (
  `Id` int(11) NOT NULL,
  `Loai` varchar(50) NOT NULL,
  `DanhMuc` varchar(100) DEFAULT NULL,
  `TenSize` varchar(20) NOT NULL,
  `Vai` int(11) DEFAULT NULL,
  `Nguc` int(11) DEFAULT NULL,
  `Eo` int(11) DEFAULT NULL,
  `Hong` int(11) DEFAULT NULL,
  `DaiAo` int(11) DEFAULT NULL,
  `DaiQuan` int(11) DEFAULT NULL,
  `ChieuCao` varchar(50) DEFAULT NULL,
  `CanNang` varchar(50) DEFAULT NULL,
  `ThuTu` int(11) NOT NULL DEFAULT 0,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `banner`
--

CREATE TABLE `banner` (
  `Id` int(11) NOT NULL,
  `TieuDe` varchar(200) NOT NULL,
  `TieuDePhu` varchar(200) DEFAULT NULL,
  `MoTa` varchar(500) DEFAULT NULL,
  `HinhAnh` varchar(500) NOT NULL,
  `LienKet` varchar(500) DEFAULT NULL,
  `LoaiBanner` varchar(30) NOT NULL DEFAULT 'slider',
  `ViTri` varchar(50) NOT NULL DEFAULT 'homepage',
  `ThuTu` int(11) NOT NULL DEFAULT 0,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'active',
  `NgayBatDau` datetime(6) DEFAULT NULL,
  `NgayKetThuc` datetime(6) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NutChinh` varchar(100) DEFAULT NULL,
  `NutPhu` varchar(100) DEFAULT NULL,
  `LinkPhu` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `bosuutap`
--

CREATE TABLE `bosuutap` (
  `Id` int(11) NOT NULL,
  `TenBoSuuTap` varchar(200) NOT NULL,
  `Slug` varchar(200) DEFAULT NULL,
  `MoTa` varchar(1000) DEFAULT NULL,
  `HinhAnh` varchar(500) DEFAULT NULL,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `ThuTu` int(11) NOT NULL DEFAULT 0,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `canhbaotonkho`
--

CREATE TABLE `canhbaotonkho` (
  `Id` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `NguongCanhBao` int(11) NOT NULL DEFAULT 5,
  `TonKhoHienTai` int(11) NOT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'active',
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayXuLy` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cauhinhcuahang`
--

CREATE TABLE `cauhinhcuahang` (
  `Id` int(11) NOT NULL,
  `MaCauHinh` varchar(100) NOT NULL,
  `GiaTri` longtext NOT NULL,
  `NhomCauHinh` varchar(50) NOT NULL DEFAULT 'general',
  `MoTa` varchar(300) DEFAULT NULL,
  `NgayCapNhat` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `cauhinhcuahang`
--

INSERT INTO `cauhinhcuahang` (`Id`, `MaCauHinh`, `GiaTri`, `NhomCauHinh`, `MoTa`, `NgayCapNhat`) VALUES
(1, 'storeName', 'MilkShop', 'general', 'Tên cửa hàng', '2026-11-25 02:05:39.661416'),
(2, 'enableCOD', 'true', 'payment', 'Thanh toán tiền mặt', '2026-11-25 02:05:39.661416'),
(3, 'payosEnabled', 'false', 'payment', 'Tắt cổng thanh toán trực tuyến', '2026-11-25 02:05:39.661416');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cauhinhtrangchu`
--

CREATE TABLE `cauhinhtrangchu` (
  `Id` int(11) NOT NULL,
  `TenSection` varchar(100) NOT NULL,
  `DanhSachSPId` longtext DEFAULT NULL,
  `ThuTu` int(11) NOT NULL DEFAULT 0,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `NgayCapNhat` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cauhoisanpham`
--

CREATE TABLE `cauhoisanpham` (
  `Id` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `NguoiHoiId` int(11) DEFAULT NULL,
  `TenNguoiHoi` varchar(100) DEFAULT NULL,
  `CauHoi` varchar(1000) NOT NULL,
  `TraLoi` varchar(2000) DEFAULT NULL,
  `NguoiTraLoi` varchar(100) DEFAULT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'pending',
  `LuotHuuIch` int(11) NOT NULL DEFAULT 0,
  `NgayHoi` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayTraLoi` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chitietdonhang`
--

CREATE TABLE `chitietdonhang` (
  `Id` int(11) NOT NULL,
  `DonHangId` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `TenSanPham` varchar(200) NOT NULL,
  `HinhAnhSP` varchar(500) NOT NULL,
  `DonGia` decimal(18,0) NOT NULL,
  `KichCo` varchar(20) NOT NULL,
  `MauSac` varchar(50) NOT NULL,
  `SoLuong` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chitietdonhang`
--

INSERT INTO `chitietdonhang` (`Id`, `DonHangId`, `SanPhamId`, `TenSanPham`, `HinhAnhSP`, `DonGia`, `KichCo`, `MauSac`, `SoLuong`) VALUES
(1, 1, 37, 'QA-POS-1E797C35 QA', '/products/milk-demo.svg', 25000, '', '', 1),
(2, 2, 38, 'QA-POS-6AC3410B QA', '/products/milk-demo.svg', 25000, '', '', 1),
(3, 3, 40, 'QA-POS-D8D29A9D QA', '/products/milk-demo.svg', 25000, '', '', 1),
(4, 4, 41, 'QA-POS-BE3DD4DA QA', '/products/milk-demo.svg', 25000, '', '', 1),
(5, 5, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 150000, 'N/A', 'N/A', 1),
(6, 6, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 200000, 'N/A', 'N/A', 1),
(7, 7, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 200000, 'N/A', 'N/A', 1),
(8, 8, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 200000, 'N/A', 'N/A', 1),
(9, 9, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 2000000, 'N/A', 'N/A', 1),
(10, 10, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 2000000, 'N/A', 'N/A', 1),
(11, 11, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 2000000, 'N/A', 'N/A', 1),
(12, 12, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 2000000, 'N/A', 'N/A', 1),
(13, 13, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 2000000, 'N/A', 'N/A', 1),
(14, 14, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 150000, 'N/A', 'N/A', 1),
(15, 15, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 100000, 'N/A', 'N/A', 1),
(16, 16, 1, 'Sản phẩm kiểm thử QA', '/products/milk-demo.svg', 100000, 'N/A', 'N/A', 1),
(17, 17, 56, 'QA JMeter POS - San pham kiem thu A04', '', 20000, '', '', 2),
(18, 18, 56, 'QA JMeter POS - San pham kiem thu A04', '', 20000, '', '', 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chitietflashsale`
--

CREATE TABLE `chitietflashsale` (
  `Id` int(11) NOT NULL,
  `FlashSaleId` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `GiaFlashSale` decimal(18,0) NOT NULL,
  `SoLuongGioiHan` int(11) NOT NULL DEFAULT 0,
  `DaBan` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chitietphieunhap`
--

CREATE TABLE `chitietphieunhap` (
  `Id` int(11) NOT NULL,
  `PhieuNhapId` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `TenSanPham` varchar(255) NOT NULL DEFAULT '',
  `KichCo` varchar(20) DEFAULT NULL,
  `MauSac` varchar(50) DEFAULT NULL,
  `SoLuong` int(11) NOT NULL DEFAULT 0,
  `DonGiaNhap` decimal(18,0) NOT NULL DEFAULT 0,
  `ThanhTien` decimal(18,0) NOT NULL DEFAULT 0,
  `GhiChu` varchar(500) DEFAULT NULL,
  `MaLo` varchar(80) DEFAULT NULL,
  `NgaySanXuat` date DEFAULT NULL,
  `HanSuDung` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chitietphieunhap`
--

INSERT INTO `chitietphieunhap` (`Id`, `PhieuNhapId`, `SanPhamId`, `TenSanPham`, `KichCo`, `MauSac`, `SoLuong`, `DonGiaNhap`, `ThanhTien`, `GhiChu`, `MaLo`, `NgaySanXuat`, `HanSuDung`) VALUES
(1, 1, 17, 'QA-PNK-C5FA2142 Product', NULL, NULL, 3, 10000, 30000, NULL, 'QA-PNK-C5FA2142-L1', '2026-11-24', '2027-01-24'),
(2, 1, 17, 'QA-PNK-C5FA2142 Product', NULL, NULL, 2, 12000, 24000, NULL, 'QA-PNK-C5FA2142-L2', '2026-11-24', '2027-02-23'),
(3, 2, 19, 'QA-PNK-3DF9AA71 Product', NULL, NULL, 1, 10000, 10000, NULL, 'QA-PNK-3DF9AA71-L1', '2026-11-23', '2027-01-24'),
(4, 3, 20, 'QA-TK-9A4DB654-5 QA', NULL, NULL, 4, 12000, 48000, NULL, 'QA-TK-9A4DB654-5-LO', '2026-11-23', '2026-11-29'),
(5, 4, 21, 'QA-TK-1D2F134F-9 QA', NULL, NULL, 4, 12000, 48000, NULL, 'QA-TK-1D2F134F-9-LO', '2026-11-23', '2026-11-29'),
(6, 5, 22, 'QA-LH-A9168E03 QA', NULL, NULL, 4, 12000, 48000, NULL, 'QA-LH-A9168E03-HUY-PHIEU', '2026-11-22', '2026-11-28'),
(7, 6, 23, 'QA-LH-318C50B7 QA', NULL, NULL, 3, 12000, 36000, NULL, 'QA-LH-318C50B7-CAN-HAN', '2026-11-22', '2026-11-30'),
(8, 7, 24, 'QA-LH-D7E87676 QA', NULL, NULL, 3, 12000, 36000, NULL, 'QA-LH-D7E87676-CAN-HAN', '2026-11-22', '2026-11-30'),
(9, 8, 25, 'QA-LH-B841AB20 QA', NULL, NULL, 4, 12000, 48000, NULL, 'QA-LH-B841AB20-HUY-PHIEU', '2026-11-22', '2026-11-28'),
(10, 9, 26, 'QA-CB-68994A39 QA', NULL, NULL, 3, 12000, 36000, NULL, 'QA-CB-68994A39-CAN-HAN', '2026-11-22', '2026-11-30'),
(11, 10, 28, 'QA-CB-154FCBD5 QA', NULL, NULL, 3, 12000, 36000, NULL, 'QA-CB-154FCBD5-CAN-HAN', '2026-11-22', '2026-11-30'),
(12, 11, 29, 'QA-CB-B24A34C0 QA', NULL, NULL, 25, 12000, 300000, NULL, 'QA-CB-B24A34C0-DU-TON', '2026-11-22', '2027-01-09'),
(13, 12, 30, 'QA-CB-6BCC5E69 QA', NULL, NULL, 3, 12000, 36000, NULL, 'QA-CB-6BCC5E69-CAN-HAN', '2026-11-22', '2026-11-30'),
(14, 13, 31, 'QA-CB-29A31CC0 QA', NULL, NULL, 25, 12000, 300000, NULL, 'QA-CB-29A31CC0-DU-TON', '2026-11-22', '2027-01-09'),
(15, 14, 32, 'QA-POS-E52B69E7 QA', NULL, NULL, 3, 12000, 36000, NULL, 'QA-POS-E52B69E7-POS', '2026-11-22', '2027-01-09'),
(16, 15, 33, 'QA-POS-EA87CB20 QA', NULL, NULL, 2, 12000, 24000, NULL, 'QA-POS-EA87CB20-POS', '2026-11-22', '2027-01-09'),
(17, 16, 34, 'QA-POS-3C61C543 QA', NULL, NULL, 2, 12000, 24000, NULL, 'QA-POS-3C61C543-POS', '2026-11-22', '2027-01-09'),
(18, 17, 35, 'QA-POS-75AC998E QA', NULL, NULL, 2, 12000, 24000, NULL, 'QA-POS-75AC998E-POS', '2026-11-22', '2027-01-09'),
(19, 18, 36, 'QA-POS-2E3CF290 QA', NULL, NULL, 1, 12000, 12000, NULL, 'QA-POS-2E3CF290-POS', '2026-11-22', '2027-01-09'),
(20, 19, 37, 'QA-POS-1E797C35 QA', NULL, NULL, 1, 12000, 12000, NULL, 'QA-POS-1E797C35-POS', '2026-11-22', '2027-01-09'),
(21, 20, 38, 'QA-POS-6AC3410B QA', NULL, NULL, 1, 12000, 12000, NULL, 'QA-POS-6AC3410B-POS', '2026-11-22', '2027-01-09'),
(22, 21, 39, 'QA-POS-3BF8F9B5 QA', NULL, NULL, 1, 12000, 12000, NULL, 'QA-POS-3BF8F9B5-POS', '2026-11-22', '2027-01-09'),
(23, 22, 40, 'QA-POS-D8D29A9D QA', NULL, NULL, 1, 12000, 12000, NULL, 'QA-POS-D8D29A9D-POS', '2026-11-22', '2027-01-09'),
(24, 23, 41, 'QA-POS-BE3DD4DA QA', NULL, NULL, 1, 12000, 12000, NULL, 'QA-POS-BE3DD4DA-POS', '2026-11-22', '2027-01-09'),
(25, 24, 46, 'QA-PNK-6D482EA9 Product', NULL, NULL, 3, 10000, 30000, NULL, 'QA-PNK-6D482EA9-L1', '2026-11-24', '2027-01-24'),
(26, 24, 46, 'QA-PNK-6D482EA9 Product', NULL, NULL, 2, 12000, 24000, NULL, 'QA-PNK-6D482EA9-L2', '2026-11-24', '2027-02-23'),
(27, 25, 47, 'QA-PNK-07193FF7 Product', NULL, NULL, 1, 10000, 10000, NULL, 'QA-PNK-07193FF7-L1', '2026-11-23', '2027-01-24'),
(28, 26, 48, 'QA-TK-8AE0B951-A QA', NULL, NULL, 4, 12000, 48000, NULL, 'QA-TK-8AE0B951-A-LO', '2026-11-23', '2026-11-29'),
(29, 27, 51, 'QA JMeter PN - San pham kiem thu', NULL, NULL, 2, 10000, 20000, NULL, 'QA-PN-${__UUID()}', '2026-01-01', '2027-12-31'),
(30, 28, 54, 'QA JMeter POS - San pham kiem thu', NULL, NULL, 4, 10000, 40000, NULL, 'QA-POS-${__UUID()}', '2026-01-01', '2027-12-31'),
(31, 29, 55, 'QA JMeter POS - San pham kiem thu', NULL, NULL, 4, 10000, 40000, NULL, 'QA-POS-${qa_pos_run}', '2026-01-01', '2027-12-31'),
(32, 30, 56, 'QA JMeter POS - San pham kiem thu A04', NULL, NULL, 4, 10000, 40000, NULL, 'QA-POS-20261126-A04', '2026-01-01', '2027-12-31');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cuochoithoai`
--

CREATE TABLE `cuochoithoai` (
  `Id` int(11) NOT NULL,
  `NguoiDungId` int(11) DEFAULT NULL,
  `MaKhachVangLai` varchar(64) DEFAULT NULL,
  `TenHienThi` varchar(100) DEFAULT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'bot',
  `NhanVienId` int(11) DEFAULT NULL,
  `SanPhamNguCanhId` int(11) DEFAULT NULL,
  `TinNhanCuoi` varchar(500) DEFAULT NULL,
  `ThoiGianTinCuoi` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `SoTinChuaDocKhach` int(11) NOT NULL DEFAULT 0,
  `SoTinChuaDocNV` int(11) NOT NULL DEFAULT 0,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `dangkynewsletter`
--

CREATE TABLE `dangkynewsletter` (
  `Id` int(11) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Source` varchar(50) DEFAULT NULL,
  `VoucherCode` varchar(100) DEFAULT NULL,
  `Ip` varchar(50) DEFAULT NULL,
  `UserAgent` varchar(500) DEFAULT NULL,
  `SubscribedAt` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `UnsubscribedAt` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danhgia`
--

CREATE TABLE `danhgia` (
  `Id` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `TenKhachHang` varchar(100) NOT NULL,
  `DonHangId` int(11) NOT NULL,
  `SoSao` int(11) NOT NULL,
  `NoiDung` varchar(1000) NOT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'pending',
  `PhanHoiAdmin` varchar(500) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `DanhSachAnh` longtext DEFAULT NULL,
  `Video` varchar(500) DEFAULT NULL,
  `KichCo` varchar(20) DEFAULT NULL,
  `MauSac` varchar(50) DEFAULT NULL,
  `NgayPhanHoi` datetime(6) DEFAULT NULL,
  `LuotHuuIch` int(11) NOT NULL DEFAULT 0
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danhmuc`
--

CREATE TABLE `danhmuc` (
  `Id` int(11) NOT NULL,
  `TenDanhMuc` varchar(100) NOT NULL,
  `Slug` varchar(150) DEFAULT NULL,
  `MoTa` varchar(500) DEFAULT NULL,
  `HinhAnh` varchar(500) DEFAULT NULL,
  `DanhMucChaId` int(11) DEFAULT NULL,
  `ThuTu` int(11) NOT NULL DEFAULT 0,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `GioiTinh` varchar(20) NOT NULL DEFAULT 'all',
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `danhmuc`
--

INSERT INTO `danhmuc` (`Id`, `TenDanhMuc`, `Slug`, `MoTa`, `HinhAnh`, `DanhMucChaId`, `ThuTu`, `TrangThai`, `GioiTinh`, `NgayTao`) VALUES
(1, 'Sữa tươi', 'sua-tuoi', 'Sữa tươi tiệt trùng', NULL, NULL, 1, 1, 'all', '2026-11-25 02:05:39.628512'),
(2, 'Sữa bột', 'sua-bot', 'Sữa bột dinh dưỡng', NULL, NULL, 2, 1, 'all', '2026-11-25 02:05:39.628512'),
(3, 'Sữa chua', 'sua-chua', 'Sữa chua và sản phẩm lên men', NULL, NULL, 3, 1, 'all', '2026-11-25 02:05:39.628512');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danhsachyeuthich`
--

CREATE TABLE `danhsachyeuthich` (
  `Id` int(11) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `diachi`
--

CREATE TABLE `diachi` (
  `Id` int(11) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `HoTen` varchar(100) NOT NULL,
  `SoDienThoai` varchar(20) NOT NULL,
  `TinhThanh` varchar(100) NOT NULL,
  `QuanHuyen` varchar(100) NOT NULL,
  `PhuongXa` varchar(100) NOT NULL,
  `DiaChiCuThe` varchar(300) NOT NULL,
  `LaMacDinh` tinyint(1) NOT NULL DEFAULT 0,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `donhang`
--

CREATE TABLE `donhang` (
  `Id` int(11) NOT NULL,
  `MaDonHang` varchar(30) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `TenNguoiNhan` varchar(100) NOT NULL,
  `SoDienThoai` varchar(20) NOT NULL,
  `Email` varchar(200) NOT NULL,
  `DiaChiGiao` varchar(500) NOT NULL,
  `TinhThanh` varchar(100) DEFAULT NULL,
  `QuanHuyen` varchar(100) DEFAULT NULL,
  `PhuongXa` varchar(100) DEFAULT NULL,
  `TamTinh` decimal(18,0) NOT NULL,
  `PhiVanChuyen` decimal(18,0) NOT NULL DEFAULT 0,
  `PhiThanhToan` decimal(18,0) NOT NULL DEFAULT 0,
  `GiamGia` decimal(18,0) NOT NULL DEFAULT 0,
  `TongTien` decimal(18,0) NOT NULL,
  `MaGiamGia` varchar(50) DEFAULT NULL,
  `PhuongThucThanhToan` varchar(30) NOT NULL DEFAULT 'COD',
  `TrangThai` varchar(20) NOT NULL DEFAULT 'pending',
  `GhiChu` varchar(500) DEFAULT NULL,
  `GhiChuAdmin` varchar(500) DEFAULT NULL,
  `NgayXacNhan` datetime(6) DEFAULT NULL,
  `NgayGiaoHang` datetime(6) DEFAULT NULL,
  `NgayHoanThanh` datetime(6) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL,
  `MaVanDon` varchar(100) DEFAULT NULL,
  `LinkTracking` varchar(500) DEFAULT NULL,
  `TrangThaiVanChuyen` varchar(50) DEFAULT NULL,
  `NhaVanChuyen` varchar(50) DEFAULT NULL,
  `MaDichVuVanChuyen` varchar(50) DEFAULT NULL,
  `ThoiGianGiaoDuKien` int(11) DEFAULT NULL,
  `NgayThanhToan` datetime(6) DEFAULT NULL,
  `HetHanThanhToan` datetime(6) DEFAULT NULL,
  `KenhBan` varchar(20) NOT NULL DEFAULT 'online',
  `MaYeuCauPOS` varchar(64) DEFAULT NULL,
  `HashYeuCauPOS` varchar(64) DEFAULT NULL,
  `NhanVienPOSId` int(11) DEFAULT NULL,
  `TienKhachDua` decimal(18,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `donhang`
--

INSERT INTO `donhang` (`Id`, `MaDonHang`, `NguoiDungId`, `TenNguoiNhan`, `SoDienThoai`, `Email`, `DiaChiGiao`, `TinhThanh`, `QuanHuyen`, `PhuongXa`, `TamTinh`, `PhiVanChuyen`, `PhiThanhToan`, `GiamGia`, `TongTien`, `MaGiamGia`, `PhuongThucThanhToan`, `TrangThai`, `GhiChu`, `GhiChuAdmin`, `NgayXacNhan`, `NgayGiaoHang`, `NgayHoanThanh`, `NgayTao`, `NgayCapNhat`, `MaVanDon`, `LinkTracking`, `TrangThaiVanChuyen`, `NhaVanChuyen`, `MaDichVuVanChuyen`, `ThoiGianGiaoDuKien`, `NgayThanhToan`, `HetHanThanhToan`, `KenhBan`, `MaYeuCauPOS`, `HashYeuCauPOS`, `NhanVienPOSId`, `TienKhachDua`) VALUES
(1, 'POS-23554ed900cd4f7aa74274c5', 1, 'QA-POS-1E797C35', '', '', 'Tại cửa hàng', NULL, NULL, NULL, 25000, 0, 0, 0, 25000, NULL, 'cash', 'completed', NULL, NULL, NULL, NULL, '2026-11-25 14:10:36.644000', '2026-11-25 14:10:36.644000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-25 14:10:36.644000', NULL, 'pos', 'e3b8230a-b617-4459-8dc5-0be526e1a61f', '820e164082e879d901093192ff2659728527a43daf98a76f1d51010d24d810d4', 1, 30000),
(2, 'POS-952844b986f5495fb150f298', 1, 'QA-POS-6AC3410B', '', '', 'Tại cửa hàng', NULL, NULL, NULL, 25000, 0, 0, 5000, 20000, NULL, 'bank', 'completed', NULL, NULL, NULL, NULL, '2026-11-25 14:10:46.822000', '2026-11-25 14:10:46.822000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-25 14:10:46.822000', NULL, 'pos', 'bb3b4e0b-2c86-4ead-b869-690155674e59', 'e4ac63c9899efa518ae0bc9cda5d2e8be993ae05cd3ca13343f88a50249ad12f', 1, 20000),
(3, 'POS-67b274ba67014552bdfc77ce', 1, 'QA-POS-D8D29A9D', '', '', 'Tại cửa hàng', NULL, NULL, NULL, 25000, 0, 0, 0, 25000, NULL, 'cash', 'completed', NULL, NULL, NULL, NULL, '2026-11-25 14:21:30.212000', '2026-11-25 14:21:30.212000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-25 14:21:30.212000', NULL, 'pos', '04017570-494b-42c7-b3cb-8dcf56aea00d', 'a5f6901f00d62056ff825c438235e387df776c9fd2704e399530cab6b1c27429', 1, 30000),
(4, 'POS-d4150f844f2a47f8b08acf96', 1, 'QA-POS-BE3DD4DA', '', '', 'Tại cửa hàng', NULL, NULL, NULL, 25000, 0, 0, 0, 25000, NULL, 'cash', 'completed', NULL, NULL, NULL, NULL, '2026-11-25 14:22:30.449000', '2026-11-25 14:22:30.449000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-25 14:22:30.449000', NULL, 'pos', '445a357d-0469-4e67-ac97-fbcf977acfa9', '14b75230012f2b38edf8aa2af10a3fefef606fd20e8980e7f55f4f1f30714a1b', 1, 30000),
(5, 'QA-KH-DH001', 4, 'QA Trần Thị Bình', '0900000002', 'qa-kh-binh@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 150000, 0, 0, 0, 150000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-11-23 22:14:05.000000', '2026-11-23 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(6, 'QA-KH-DH004', 5, 'QA Lê Văn Cường', '0900000003', 'qa-kh-cuong@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 200000, 0, 0, 0, 200000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-10-26 22:14:05.000000', '2026-10-26 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(7, 'QA-KH-DH003', 5, 'QA Lê Văn Cường', '0900000003', 'qa-kh-cuong@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 200000, 0, 0, 0, 200000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-11-10 22:14:05.000000', '2026-11-10 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(8, 'QA-KH-DH002', 5, 'QA Lê Văn Cường', '0900000003', 'qa-kh-cuong@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 200000, 0, 0, 0, 200000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-11-20 22:14:05.000000', '2026-11-20 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(9, 'QA-KH-DH009', 6, 'QA Phạm Thị Dung', '0900000004', 'qa-kh-dung@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 2000000, 0, 0, 0, 2000000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-10-16 22:14:05.000000', '2026-10-16 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(10, 'QA-KH-DH008', 6, 'QA Phạm Thị Dung', '0900000004', 'qa-kh-dung@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 2000000, 0, 0, 0, 2000000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-10-31 22:14:05.000000', '2026-10-31 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(11, 'QA-KH-DH007', 6, 'QA Phạm Thị Dung', '0900000004', 'qa-kh-dung@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 2000000, 0, 0, 0, 2000000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-11-10 22:14:05.000000', '2026-11-10 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(12, 'QA-KH-DH006', 6, 'QA Phạm Thị Dung', '0900000004', 'qa-kh-dung@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 2000000, 0, 0, 0, 2000000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-11-18 22:14:05.000000', '2026-11-18 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(13, 'QA-KH-DH005', 6, 'QA Phạm Thị Dung', '0900000004', 'qa-kh-dung@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 2000000, 0, 0, 0, 2000000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-11-23 22:14:05.000000', '2026-11-23 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(14, 'QA-KH-DH012', 7, 'QA Hoàng Văn Em', '0900000005', 'qa-kh-em@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 150000, 0, 0, 0, 150000, NULL, 'COD', 'cancelled', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, NULL, '2026-07-28 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(15, 'QA-KH-DH011', 7, 'QA Hoàng Văn Em', '0900000005', 'qa-kh-em@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 100000, 0, 0, 0, 100000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-03-20 22:14:05.000000', '2026-03-20 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(16, 'QA-KH-DH010', 7, 'QA Hoàng Văn Em', '0900000005', 'qa-kh-em@example.invalid', 'Địa chỉ kiểm thử QA', NULL, NULL, NULL, 100000, 0, 0, 0, 100000, NULL, 'COD', 'completed', 'Dữ liệu kiểm thử chức năng 13', NULL, NULL, NULL, '2026-05-29 22:14:05.000000', '2026-05-29 22:14:05.000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'online', NULL, NULL, NULL, NULL),
(17, 'POS-4a78cf3910e54a8fa5aba0aa', 1, 'QA JMeter POS', '', '', 'Tại cửa hàng', NULL, NULL, NULL, 40000, 0, 0, 0, 40000, NULL, 'cash', 'completed', NULL, NULL, NULL, NULL, '2026-11-26 03:38:39.116000', '2026-11-26 03:38:39.116000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-26 03:38:39.116000', NULL, 'pos', 'QA-POS-20261126-A04-CASH', '93fce83573c2ebb7e315059869e02bc8894c590b596e87740a61ee1fd50726e4', 1, 50000),
(18, 'POS-8cf329c5e6214715bccee000', 1, 'QA JMeter POS', '', '', 'Tại cửa hàng', NULL, NULL, NULL, 40000, 0, 0, 5000, 35000, NULL, 'bank', 'completed', NULL, NULL, NULL, NULL, '2026-11-26 03:38:39.154000', '2026-11-26 03:38:39.154000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-26 03:38:39.154000', NULL, 'pos', 'QA-POS-20261126-A04-BANK', '6b036b66bfd86f28f50124e5eb4288f97fdf84a44f489e922858e5eb8a7d8097', 1, 35000);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `emailverificationtoken`
--

CREATE TABLE `emailverificationtoken` (
  `Id` int(11) NOT NULL,
  `UserId` int(11) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Token` varchar(200) NOT NULL,
  `ExpiresAt` datetime(6) NOT NULL,
  `VerifiedAt` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `flashsale`
--

CREATE TABLE `flashsale` (
  `Id` int(11) NOT NULL,
  `TenFlashSale` varchar(200) NOT NULL,
  `NgayBatDau` datetime(6) NOT NULL,
  `NgayKetThuc` datetime(6) NOT NULL,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `giaodichvi`
--

CREATE TABLE `giaodichvi` (
  `Id` bigint(20) NOT NULL,
  `ViId` int(11) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `Loai` varchar(40) NOT NULL,
  `Huong` varchar(10) NOT NULL,
  `SoTien` decimal(18,0) NOT NULL,
  `SoDuKhaDungSau` decimal(18,0) NOT NULL,
  `SoDuTamGiuSau` decimal(18,0) NOT NULL,
  `ThamChieuLoai` varchar(40) NOT NULL,
  `ThamChieuId` varchar(100) NOT NULL,
  `MoTa` varchar(500) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `giohang`
--

CREATE TABLE `giohang` (
  `Id` int(11) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `KichCo` varchar(20) NOT NULL,
  `MauSac` varchar(50) NOT NULL,
  `SoLuong` int(11) NOT NULL DEFAULT 1,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `GiuDenLuc` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `gioithieu`
--

CREATE TABLE `gioithieu` (
  `Id` int(11) NOT NULL,
  `NguoiMoiId` int(11) NOT NULL,
  `NguoiGioiThieuId` int(11) NOT NULL,
  `MaCouponMoi` varchar(50) DEFAULT NULL,
  `MaCouponGT` varchar(50) DEFAULT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'pending',
  `NgayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `NgayThuong` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `homepageblock`
--

CREATE TABLE `homepageblock` (
  `Id` int(11) NOT NULL,
  `BlockType` varchar(40) NOT NULL,
  `TieuDe` varchar(200) DEFAULT NULL,
  `TieuDePhu` varchar(200) DEFAULT NULL,
  `MoTa` varchar(500) DEFAULT NULL,
  `HinhAnh` varchar(500) DEFAULT NULL,
  `LienKet` varchar(500) DEFAULT NULL,
  `Icon` varchar(80) DEFAULT NULL,
  `ThuTu` int(11) NOT NULL DEFAULT 0,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `NgayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `NgayCapNhat` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khuyenmai`
--

CREATE TABLE `khuyenmai` (
  `Id` int(11) NOT NULL,
  `TenKhuyenMai` varchar(200) NOT NULL,
  `LoaiGiamGia` varchar(20) NOT NULL DEFAULT 'percent',
  `GiaTri` decimal(18,0) NOT NULL,
  `ApDungCho` varchar(50) NOT NULL DEFAULT 'all',
  `DanhMucApDung` varchar(200) DEFAULT NULL,
  `SanPhamApDung` longtext DEFAULT NULL,
  `NgayBatDau` datetime(6) NOT NULL,
  `NgayKetThuc` datetime(6) NOT NULL,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lichsudangnhapnv`
--

CREATE TABLE `lichsudangnhapnv` (
  `Id` int(11) NOT NULL,
  `NhanVienId` int(11) DEFAULT NULL,
  `Email` varchar(255) NOT NULL,
  `DiaChiIP` varchar(64) DEFAULT NULL,
  `UserAgent` varchar(1000) DEFAULT NULL,
  `ThanhCong` tinyint(1) NOT NULL DEFAULT 0,
  `LyDoThatBai` varchar(500) DEFAULT NULL,
  `ThoiGian` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `lichsudangnhapnv`
--

INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(1, NULL, 'admin@kaitokid.vn', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Email không tồn tại', '2026-11-25 09:18:27.571699'),
(2, NULL, 'admin@kaitokid.vn', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Email không tồn tại', '2026-11-25 09:20:44.093501'),
(3, NULL, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Email không tồn tại', '2026-11-25 09:20:53.653998'),
(4, NULL, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Email không tồn tại', '2026-11-25 09:21:02.128552'),
(5, NULL, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Email không tồn tại', '2026-11-25 09:21:03.037772'),
(6, NULL, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Email không tồn tại', '2026-11-25 09:21:03.241199'),
(7, NULL, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Email không tồn tại', '2026-11-25 09:21:03.477032'),
(8, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 09:24:54.043630'),
(9, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 10:07:31.262805'),
(10, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 10:22:19.638769'),
(11, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 10:28:16.580388'),
(12, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 11:00:42.763833'),
(13, NULL, 'qa-nonexistent-20261125@milkshop.invalid', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Email không tồn tại', '2026-11-25 11:01:08.911027'),
(14, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Mật khẩu sai', '2026-11-25 11:01:14.188716'),
(15, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 11:04:19.520637'),
(16, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 11:06:01.943283'),
(17, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 11:10:06.021503'),
(18, NULL, 'qa-nonexistent-20261125@milkshop.invalid', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Email không tồn tại', '2026-11-25 11:11:23.726210'),
(19, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 0, 'Mật khẩu sai', '2026-11-25 11:11:35.814351'),
(20, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:07:35.512578'),
(21, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:07:43.619137'),
(22, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:07:50.213114'),
(23, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:07:56.668658'),
(24, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:08:03.269420'),
(25, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:08:09.799543'),
(26, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:08:16.312204'),
(27, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:08:23.044476'),
(28, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:09:52.105254'),
(29, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:10:00.352220'),
(30, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:10:07.962014'),
(31, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:10:14.621665'),
(32, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:10:21.424184'),
(33, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:10:28.464895'),
(34, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:11:57.829095'),
(35, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:12:05.462493'),
(36, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:12:12.704889'),
(37, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:12:19.150500'),
(38, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:12:25.686672'),
(39, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:12:32.304430'),
(40, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:12:38.656151'),
(41, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 13:12:46.642302'),
(42, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:00:14.077627'),
(43, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:15:44.374999'),
(44, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:22:35.167458'),
(45, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:22:45.238199'),
(46, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:22:53.672990'),
(47, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:23:01.945892'),
(48, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:24:07.819072'),
(49, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:24:19.109901'),
(50, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:24:29.010557'),
(51, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:24:38.946476'),
(52, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:24:49.111508'),
(53, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:26:39.267341'),
(54, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:26:58.196613'),
(55, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:27:17.467090'),
(56, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:27:32.939106'),
(57, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:27:47.642525'),
(58, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:28:40.497078'),
(59, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:28:52.124822'),
(60, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:29:03.282227'),
(61, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:29:14.346618'),
(62, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:35:33.066824'),
(63, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:35:44.015425'),
(64, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:35:56.257179'),
(65, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:36:53.626045'),
(66, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:39:52.393878'),
(67, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:40:05.098540'),
(68, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:40:17.431302'),
(69, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:40:33.010367'),
(70, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:41:45.571593'),
(71, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:41:51.972203'),
(72, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:41:57.783525'),
(73, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:42:03.409277'),
(74, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:42:09.251819'),
(75, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:42:14.738499'),
(76, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:42:20.244912'),
(77, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:42:27.323672'),
(78, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:49:54.485346'),
(79, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:50:02.977411'),
(80, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:50:10.954245'),
(81, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:50:20.015863'),
(82, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:50:28.743854'),
(83, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:51:21.735151'),
(84, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:51:47.731396'),
(85, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:52:12.971898'),
(86, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:52:25.364029'),
(87, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:53:59.571584'),
(88, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:54:10.216857'),
(89, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:54:20.698466'),
(90, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:55:09.702713'),
(91, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:55:21.062326'),
(92, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:55:31.453602'),
(93, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:55:41.957564'),
(94, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:57:06.338965'),
(95, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:57:17.705798'),
(96, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:58:52.372826'),
(97, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:59:04.726412'),
(98, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 14:59:16.714066'),
(99, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 15:00:33.487658'),
(100, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 15:01:55.107378'),
(101, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:19:23.650707'),
(102, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:19:32.148336'),
(103, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:19:41.719345'),
(104, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:20:24.797870'),
(105, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:20:32.984276'),
(106, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:20:41.045398'),
(107, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:20:50.930596'),
(108, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:21:36.927979'),
(109, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:21:47.659677'),
(110, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:21:55.754576'),
(111, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:22:38.148573'),
(112, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:22:46.335359'),
(113, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:22:53.757677'),
(114, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:38:20.334330'),
(115, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:38:55.068604'),
(116, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:39:30.554532'),
(117, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:40:42.439838'),
(118, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:41:30.597365'),
(119, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:42:15.032620'),
(120, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:43:04.193819'),
(121, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:43:54.528603'),
(122, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:44:53.587260'),
(123, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:45:32.761352'),
(124, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 16:46:38.821939'),
(125, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:10:52.871909'),
(126, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:12:22.257942'),
(127, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:12:53.437484'),
(128, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:13:26.517787'),
(129, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:14:06.482196'),
(130, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:14:38.728906'),
(131, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:15:15.501025'),
(132, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:16:00.733058'),
(133, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:16:30.224962'),
(134, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:17:40.764553'),
(135, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:18:08.324582'),
(136, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:20:09.494566'),
(137, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:28:26.037491'),
(138, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:29:07.631867'),
(139, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:29:35.099971'),
(140, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:30:04.684383'),
(141, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:31:40.204232'),
(142, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:32:19.224441'),
(143, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:32:48.615809'),
(144, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:33:19.249222'),
(145, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:34:02.404357'),
(146, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:34:32.424920'),
(147, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:35:06.817136'),
(148, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 19:36:19.142230'),
(149, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:00:54.379086'),
(150, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:06:30.818165'),
(151, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:07:29.395804'),
(152, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:07:40.109557'),
(153, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:07:50.393365'),
(154, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:08:01.937991'),
(155, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:08:15.091401'),
(156, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:08:45.185092'),
(157, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:08:57.119642'),
(158, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:09:06.910665'),
(159, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:11:26.508231'),
(160, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:12:36.623840'),
(161, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:13:56.075575'),
(162, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:15:16.535192'),
(163, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:17:18.669632'),
(164, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:17:56.863784'),
(165, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:18:52.435068'),
(166, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:19:03.775365'),
(167, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:19:11.594797'),
(168, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:19:20.624506'),
(169, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:19:30.117439'),
(170, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:19:43.407749'),
(171, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:19:56.148739'),
(172, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:20:05.273674'),
(173, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:20:13.933514'),
(174, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:20:21.866159'),
(175, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:29:00.499436'),
(176, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:34:40.616165'),
(177, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:35:13.451401'),
(178, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:35:44.533973'),
(179, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:36:12.992363'),
(180, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:36:40.379974'),
(181, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:37:07.382212'),
(182, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:37:17.107167'),
(183, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:37:25.333051'),
(184, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:37:52.007339'),
(185, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:38:19.378527'),
(186, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:42:48.193772'),
(187, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:46:13.334075'),
(188, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:46:25.525289'),
(189, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:46:36.217789'),
(190, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:47:09.209789'),
(191, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:47:17.370203'),
(192, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:47:28.840293'),
(193, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:47:38.573688'),
(194, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:47:47.022375'),
(195, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:47:56.832488'),
(196, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:48:09.360394'),
(197, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:49:35.398423'),
(198, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:50:13.798503'),
(199, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:50:26.861137'),
(200, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:50:36.344017'),
(201, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:50:49.075324'),
(202, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:50:59.499264'),
(203, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:51:13.099948'),
(204, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:51:26.422163'),
(205, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:51:36.646939'),
(206, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:51:49.580140'),
(207, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 20:51:59.993700'),
(208, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:03:25.662667'),
(209, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:09:06.120025'),
(210, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:09:19.246405'),
(211, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:09:31.407607'),
(212, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:09:41.321176'),
(213, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:09:51.778398'),
(214, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:10:02.915309'),
(215, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:10:13.483616'),
(216, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:10:24.186600'),
(217, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:10:33.150551'),
(218, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:10:42.513477'),
(219, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:10:52.519307'),
(220, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:11:00.456114'),
(221, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:19:44.549343'),
(222, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:21:23.818659'),
(223, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:22:23.728311'),
(224, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:33:38.886473'),
(225, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:38:09.953854'),
(226, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:38:24.115154'),
(227, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:38:35.525912'),
(228, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:38:48.672964'),
(229, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:39:02.154389'),
(230, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:39:14.104100'),
(231, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:39:26.634542'),
(232, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:39:40.333689'),
(233, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:39:53.209135'),
(234, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:40:05.018679'),
(235, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:40:24.210684'),
(236, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:40:34.902538'),
(237, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:42:32.984702'),
(238, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:42:45.032180'),
(239, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:42:55.797435'),
(240, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:43:06.758607'),
(241, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:43:19.248719'),
(242, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:43:31.914011'),
(243, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:43:44.243800'),
(244, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:43:57.902964'),
(245, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:44:10.386018'),
(246, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:44:22.723100'),
(247, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:44:35.818658'),
(248, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:44:53.445721'),
(249, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:45:24.773296');
INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(250, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:46:41.938003'),
(251, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:47:34.274674'),
(252, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:47:45.679729'),
(253, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:47:57.186297'),
(254, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:48:10.301919'),
(255, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:48:21.989562'),
(256, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:48:33.714445'),
(257, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:48:46.661248'),
(258, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:49:00.294637'),
(259, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:49:12.312636'),
(260, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:49:24.617478'),
(261, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:49:36.738415'),
(262, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:49:55.199947'),
(263, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:50:07.740210'),
(264, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 21:59:17.625514'),
(265, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:02:07.108705'),
(266, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:02:16.929945'),
(267, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:02:26.225072'),
(268, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:02:35.847076'),
(269, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:02:46.522118'),
(270, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:05:49.743558'),
(271, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:15:30.772532'),
(272, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:19:01.133912'),
(273, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:19:16.729705'),
(274, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:19:30.610190'),
(275, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:19:44.685975'),
(276, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:19:57.998153'),
(277, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:20:13.524321'),
(278, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:20:29.744541'),
(279, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:20:45.072355'),
(280, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:21:04.675736'),
(281, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:21:22.595254'),
(282, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:21:46.513100'),
(283, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:22:04.196017'),
(284, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:29:22.861772'),
(285, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:33:36.525041'),
(286, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:33:48.837827'),
(287, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:34:01.821599'),
(288, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:34:15.710441'),
(289, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:34:29.449374'),
(290, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:34:42.974129'),
(291, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:34:55.443360'),
(292, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:35:23.068337'),
(293, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:35:40.397136'),
(294, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:36:06.038386'),
(295, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:36:24.328878'),
(296, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:39:29.954574'),
(297, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:44:01.844113'),
(298, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:44:15.848141'),
(299, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:44:29.691842'),
(300, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:44:53.172453'),
(301, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:45:12.627362'),
(302, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:45:26.731124'),
(303, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:45:49.843407'),
(304, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:46:17.206817'),
(305, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:46:34.020003'),
(306, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:46:48.884392'),
(307, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:47:01.243065'),
(308, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:47:21.379845'),
(309, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:49:59.201923'),
(310, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:50:13.732954'),
(311, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:50:27.916243'),
(312, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:51:09.247377'),
(313, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:51:29.991679'),
(314, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:52:18.450932'),
(315, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:52:55.280473'),
(316, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:53:21.042552'),
(317, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:53:40.375484'),
(318, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:53:52.383298'),
(319, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:54:00.726279'),
(320, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 22:54:25.978547'),
(321, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:13:37.781985'),
(322, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:16:42.005981'),
(323, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:16:53.129052'),
(324, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:17:03.480974'),
(325, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:17:13.148605'),
(326, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:17:24.064766'),
(327, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:17:34.136551'),
(328, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:17:51.911113'),
(329, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:41:35.700308'),
(330, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:41:47.234354'),
(331, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:42:01.074171'),
(332, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:42:16.114145'),
(333, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:42:26.189365'),
(334, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:42:34.995121'),
(335, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:42:50.860837'),
(336, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:43:10.152726'),
(337, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:43:22.382084'),
(338, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:44:19.023829'),
(339, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:45:03.539655'),
(340, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:45:15.684823'),
(341, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:45:29.268393'),
(342, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:45:41.361148'),
(343, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:46:03.416384'),
(344, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:46:18.283201'),
(345, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:46:26.557511'),
(346, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:46:41.166937'),
(347, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:47:27.063198'),
(348, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:47:59.702137'),
(349, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:48:09.523157'),
(350, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:48:19.712754'),
(351, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:48:33.642305'),
(352, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:48:44.458998'),
(353, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:48:54.752920'),
(354, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:49:06.195306'),
(355, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:49:18.871226'),
(356, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-25 23:49:28.717946'),
(357, NULL, '${__p(milkshop.email,admin@kaitokid.vn)}', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 0, 'Email không tồn tại', '2026-11-26 06:33:46.898148'),
(358, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:24.143731'),
(359, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 0, 'Mật khẩu sai', '2026-11-26 06:51:33.814589'),
(360, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:46.765487'),
(361, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:47.031708'),
(362, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:47.296544'),
(363, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:47.563059'),
(364, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:47.816464'),
(365, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:48.061648'),
(366, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:48.306788'),
(367, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:48.548792'),
(368, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:48.790786'),
(369, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:51:49.032597'),
(370, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:02.271478'),
(371, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:02.523494'),
(372, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:02.782620'),
(373, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:03.035217'),
(374, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:03.313809'),
(375, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:03.578480'),
(376, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:03.838995'),
(377, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:04.087300'),
(378, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:04.337578'),
(379, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:04.616827'),
(380, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:04.867712'),
(381, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:05.123920'),
(382, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:05.379335'),
(383, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:05.624730'),
(384, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:05.933384'),
(385, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:06.187678'),
(386, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:06.441258'),
(387, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:06.700134'),
(388, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:06.963809'),
(389, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:07.223417'),
(390, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:07.483667'),
(391, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:08.086918'),
(392, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:08.342411'),
(393, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:08.593176'),
(394, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:08.844013'),
(395, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:09.116163'),
(396, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:09.358901'),
(397, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:09.603984'),
(398, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:09.846891'),
(399, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:25.908867'),
(400, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:26.157295'),
(401, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:26.404971'),
(402, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:26.656883'),
(403, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:26.918231'),
(404, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:27.168639'),
(405, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:27.419831'),
(406, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:27.669611'),
(407, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:27.927564'),
(408, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:28.177771'),
(409, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:28.426608'),
(410, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:28.687045'),
(411, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:28.937933'),
(412, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:29.187855'),
(413, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:29.436256'),
(414, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:29.699639'),
(415, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:29.962039'),
(416, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:30.218970'),
(417, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:30.478681'),
(418, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:30.744519'),
(419, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:31.007417'),
(420, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:31.261061'),
(421, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:31.530504'),
(422, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:31.795114'),
(423, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:32.057055'),
(424, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:32.312362'),
(425, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:32.572278'),
(426, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:32.831477'),
(427, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:33.358204'),
(428, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:33.621149'),
(429, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:33.886777'),
(430, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:34.142497'),
(431, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:34.394074'),
(432, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:34.651164'),
(433, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:34.910831'),
(434, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:35.165704'),
(435, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:35.423318'),
(436, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:35.676201'),
(437, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:35.931692'),
(438, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:36.185785'),
(439, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:36.434872'),
(440, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:36.688917'),
(441, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:36.941099'),
(442, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:37.206806'),
(443, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:37.465728'),
(444, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:37.732294'),
(445, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:37.976087'),
(446, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:38.224521'),
(447, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:38.469004'),
(448, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:58.738736'),
(449, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:58.985823'),
(450, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:59.242518'),
(451, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:59.490519'),
(452, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:59.739405'),
(453, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:52:59.989096'),
(454, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:00.241154'),
(455, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:00.489406'),
(456, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:00.739440'),
(457, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:00.990053'),
(458, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:01.237558'),
(459, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:01.488388'),
(460, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:01.736503'),
(461, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:01.982703'),
(462, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:02.229788'),
(463, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:02.479160'),
(464, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:02.725446'),
(465, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:02.972176'),
(466, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:03.222931'),
(467, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 06:53:03.471498'),
(468, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:01:01.260841'),
(469, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:31.348750'),
(470, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:50.208443'),
(471, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:50.462595'),
(472, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:50.727674'),
(473, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:50.994376'),
(474, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:51.262770'),
(475, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:51.531630'),
(476, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:51.801463'),
(477, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:52.060577'),
(478, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:52.314360'),
(479, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:02:52.580195'),
(480, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:07.825555'),
(481, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:08.113032'),
(482, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:08.402615'),
(483, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:08.715431'),
(484, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:09.000029'),
(485, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:09.294073'),
(486, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:09.598289'),
(487, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:09.895800'),
(488, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:10.195413'),
(489, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:10.494187'),
(490, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:10.795035'),
(491, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:11.098505'),
(492, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:11.402316'),
(493, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:11.699429'),
(494, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:11.996473'),
(495, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:12.303836'),
(496, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:12.602011'),
(497, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:12.910711'),
(498, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:13.211706'),
(499, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:13.534040'),
(500, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:13.831654'),
(501, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:14.130176'),
(502, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:14.420608'),
(503, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:14.720079'),
(504, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:14.995643'),
(505, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:15.297681'),
(506, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:15.625257'),
(507, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:15.932381'),
(508, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:16.423239'),
(509, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:16.750356'),
(510, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:17.005688'),
(511, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:17.257003'),
(512, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:17.522382'),
(513, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:17.805757'),
(514, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:18.062275'),
(515, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:18.320093'),
(516, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:18.616962'),
(517, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:18.898203'),
(518, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:19.197700'),
(519, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:19.494399'),
(520, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:19.797087'),
(521, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:20.099938'),
(522, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:20.396899'),
(523, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:20.696449'),
(524, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:20.998198'),
(525, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:21.295270'),
(526, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:21.613132'),
(527, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:21.913924'),
(528, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:22.215912'),
(529, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:22.510719'),
(530, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:37.189697'),
(531, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:37.437141'),
(532, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:37.734045'),
(533, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:38.035457'),
(534, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:38.338234'),
(535, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:38.645015'),
(536, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:38.925799'),
(537, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:39.229108'),
(538, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:39.534947'),
(539, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:39.825970'),
(540, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:40.125153'),
(541, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:40.427377'),
(542, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:40.729901'),
(543, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:41.034665'),
(544, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:41.327615'),
(545, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:41.631457'),
(546, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:41.932085'),
(547, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:42.222947'),
(548, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:42.526745'),
(549, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:42.824249'),
(550, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:43.124575'),
(551, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:43.426173'),
(552, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:43.725289'),
(553, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:44.060052'),
(554, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:44.365679'),
(555, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:44.669929'),
(556, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:44.968953'),
(557, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:45.285142'),
(558, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:45.593744'),
(559, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:45.892167'),
(560, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:46.176133'),
(561, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:46.478905'),
(562, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:46.764314'),
(563, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:47.071472'),
(564, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:47.365989'),
(565, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:47.666352'),
(566, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:47.966407'),
(567, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:48.261376'),
(568, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:48.568267'),
(569, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:48.856494'),
(570, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:49.159084'),
(571, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:49.458163'),
(572, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:50.044446'),
(573, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:50.291422'),
(574, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:50.548011'),
(575, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:50.820342'),
(576, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:51.084778'),
(577, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:51.352282');
INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(578, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:51.619841'),
(579, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:51.880064'),
(580, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:52.172543'),
(581, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:52.454997'),
(582, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:52.774989'),
(583, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:53.066106'),
(584, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:53.364146'),
(585, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:53.666688'),
(586, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:53.974215'),
(587, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:54.263449'),
(588, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:54.567242'),
(589, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:54.867344'),
(590, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:55.169288'),
(591, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:55.466749'),
(592, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:55.766051'),
(593, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:56.065814'),
(594, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:56.365184'),
(595, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:56.668004'),
(596, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:56.965221'),
(597, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:57.264912'),
(598, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:57.565740'),
(599, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:57.867719'),
(600, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:58.164092'),
(601, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:58.465510'),
(602, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:58.765910'),
(603, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:59.066080'),
(604, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:59.365503'),
(605, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:59.664632'),
(606, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:03:59.965357'),
(607, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:00.267706'),
(608, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:00.558254'),
(609, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:00.857777'),
(610, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:01.158909'),
(611, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:01.455112'),
(612, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:01.757628'),
(613, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:02.054190'),
(614, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:02.353076'),
(615, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:02.655370'),
(616, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:02.961165'),
(617, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:03.257005'),
(618, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:03.553800'),
(619, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:03.855155'),
(620, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:04.150842'),
(621, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:04.435470'),
(622, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:04.752628'),
(623, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:05.031813'),
(624, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:05.351169'),
(625, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:05.651805'),
(626, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:05.957298'),
(627, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:06.250314'),
(628, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:06.538098'),
(629, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:04:06.848005'),
(630, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 0, 'Mật khẩu sai', '2026-11-26 07:13:31.397439'),
(631, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:23.833358'),
(632, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:38.485582'),
(633, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:38.753593'),
(634, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:39.004342'),
(635, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:39.271599'),
(636, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:39.540187'),
(637, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:39.844515'),
(638, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:40.199002'),
(639, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:40.476457'),
(640, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:40.743143'),
(641, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:41.018014'),
(642, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:47.092884'),
(643, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:47.385438'),
(644, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:47.670409'),
(645, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:47.971699'),
(646, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:48.273020'),
(647, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:48.572174'),
(648, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:48.876360'),
(649, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:49.181194'),
(650, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:49.481341'),
(651, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:49.775216'),
(652, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:50.072453'),
(653, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:50.371048'),
(654, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:50.674208'),
(655, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:50.976479'),
(656, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:51.278801'),
(657, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:51.575144'),
(658, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:51.874983'),
(659, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:52.172216'),
(660, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:52.474232'),
(661, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:52.773810'),
(662, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:53.080156'),
(663, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:53.376921'),
(664, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:53.681219'),
(665, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:53.971696'),
(666, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:54.268976'),
(667, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:54.570368'),
(668, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:54.877365'),
(669, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:55.174148'),
(670, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:55.470806'),
(671, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:55.769469'),
(672, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:56.283844'),
(673, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:56.533954'),
(674, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:56.793971'),
(675, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:57.318086'),
(676, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:57.580452'),
(677, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:57.853295'),
(678, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:58.128668'),
(679, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:58.393835'),
(680, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:58.657159'),
(681, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:58.924910'),
(682, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:59.193355'),
(683, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:59.453486'),
(684, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:59.715914'),
(685, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:17:59.986066'),
(686, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:00.287167'),
(687, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:00.582101'),
(688, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:00.877753'),
(689, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:01.187128'),
(690, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:01.484551'),
(691, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:01.784287'),
(692, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:16.927678'),
(693, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:17.219018'),
(694, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:17.518942'),
(695, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:17.819549'),
(696, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:18.108090'),
(697, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:18.408053'),
(698, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:18.708294'),
(699, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:19.006865'),
(700, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:19.307719'),
(701, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:19.607737'),
(702, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:19.907675'),
(703, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:20.204524'),
(704, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:20.508415'),
(705, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:20.808042'),
(706, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:21.106804'),
(707, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:21.408655'),
(708, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:21.705053'),
(709, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:22.006083'),
(710, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:22.306857'),
(711, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:22.796014'),
(712, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:23.046572'),
(713, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:23.301024'),
(714, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:23.566859'),
(715, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:23.839921'),
(716, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:24.127235'),
(717, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:24.423904'),
(718, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:24.708028'),
(719, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:25.008400'),
(720, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:25.308942'),
(721, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:25.612101'),
(722, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:25.912734'),
(723, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:26.208701'),
(724, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:26.513659'),
(725, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:26.811022'),
(726, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:27.106824'),
(727, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:27.428619'),
(728, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:27.743591'),
(729, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:28.023542'),
(730, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:28.314643'),
(731, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:28.629097'),
(732, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:28.917661'),
(733, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:29.223099'),
(734, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:29.509746'),
(735, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:29.825542'),
(736, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:30.101950'),
(737, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:30.401577'),
(738, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:30.708973'),
(739, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:31.006412'),
(740, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:31.313164'),
(741, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:31.819579'),
(742, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:32.070063'),
(743, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:32.318936'),
(744, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:32.586379'),
(745, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:32.847789'),
(746, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:33.142694'),
(747, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:33.428412'),
(748, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:33.725426'),
(749, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:34.005391'),
(750, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:34.304832'),
(751, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:34.607208'),
(752, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:34.903563'),
(753, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:35.204629'),
(754, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:35.504983'),
(755, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:35.805871'),
(756, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:36.103238'),
(757, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:36.409000'),
(758, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:36.713443'),
(759, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:37.015166'),
(760, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:37.310222'),
(761, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:37.604922'),
(762, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:37.903451'),
(763, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:38.203595'),
(764, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:38.522235'),
(765, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:38.801777'),
(766, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:39.104409'),
(767, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:39.403280'),
(768, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:39.703795'),
(769, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:40.000497'),
(770, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:40.304618'),
(771, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:40.608610'),
(772, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:40.917635'),
(773, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:41.211237'),
(774, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:41.508790'),
(775, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:41.806370'),
(776, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:42.105695'),
(777, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:42.405440'),
(778, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:42.704865'),
(779, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:43.001417'),
(780, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:43.302941'),
(781, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:43.603548'),
(782, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:43.906783'),
(783, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:44.200934'),
(784, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:44.512803'),
(785, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:44.813884'),
(786, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:45.113414'),
(787, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:45.406709'),
(788, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:45.704930'),
(789, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:46.018862'),
(790, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:46.304189'),
(791, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:18:46.603446'),
(792, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:22:39.475621'),
(793, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:23:45.404126'),
(794, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:24:36.587072'),
(795, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:25:01.416102'),
(796, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:25:31.011965'),
(797, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:09.615734'),
(798, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:15.487951'),
(799, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:15.743070'),
(800, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:16.007143'),
(801, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:16.262224'),
(802, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:16.517454'),
(803, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:16.794877'),
(804, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:17.044033'),
(805, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:17.290087'),
(806, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:17.533818'),
(807, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:17.779002'),
(808, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:24.367271'),
(809, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:24.631146'),
(810, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:24.882075'),
(811, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:25.131884'),
(812, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:25.382921'),
(813, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:25.629852'),
(814, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:25.878534'),
(815, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:26.162920'),
(816, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:26.459877'),
(817, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:26.761810'),
(818, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:27.060145'),
(819, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:27.358022'),
(820, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:27.661370'),
(821, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:27.967048'),
(822, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:28.279699'),
(823, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:28.569338'),
(824, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:28.863663'),
(825, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:29.163650'),
(826, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:29.459422'),
(827, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:29.760717'),
(828, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:30.060349'),
(829, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:30.360052'),
(830, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:30.666350'),
(831, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:30.959177'),
(832, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:31.265182'),
(833, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:31.559561'),
(834, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:31.858972'),
(835, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:32.171519'),
(836, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:32.578241'),
(837, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:33.098647'),
(838, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:33.345967'),
(839, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:33.591479'),
(840, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:33.846000'),
(841, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:34.089595'),
(842, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:34.338339'),
(843, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:34.582823'),
(844, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:34.864201'),
(845, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:35.166473'),
(846, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:35.462889'),
(847, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:35.763699'),
(848, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:36.075896'),
(849, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:36.375707'),
(850, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:36.668584'),
(851, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:36.967570'),
(852, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:37.264744'),
(853, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:37.564244'),
(854, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:37.865418'),
(855, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:38.166692'),
(856, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:38.461786'),
(857, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:38.768087'),
(858, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:52.841057'),
(859, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:53.132470'),
(860, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:53.434163'),
(861, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:53.728149'),
(862, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:54.027662'),
(863, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:54.326669'),
(864, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:54.626930'),
(865, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:54.929473'),
(866, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:55.230412'),
(867, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:55.534013'),
(868, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:55.837264'),
(869, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:56.140699'),
(870, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:56.446913'),
(871, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:56.741694'),
(872, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:57.035682'),
(873, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:57.332592'),
(874, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:57.631628'),
(875, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:57.953569'),
(876, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:58.231938'),
(877, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:58.537315'),
(878, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:58.832638'),
(879, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:59.135462'),
(880, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:59.434068'),
(881, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:29:59.738544'),
(882, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:00.337095'),
(883, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:00.591743'),
(884, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:00.843716'),
(885, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:01.093095'),
(886, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:01.340934'),
(887, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:01.590949'),
(888, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:01.837106'),
(889, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:02.126312'),
(890, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:02.427440'),
(891, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:02.729334'),
(892, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:03.027231'),
(893, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:03.326252'),
(894, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:03.627261'),
(895, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:03.938119'),
(896, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:04.233967'),
(897, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:04.535720'),
(898, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:04.831348'),
(899, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:05.130306'),
(900, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:05.429263'),
(901, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:05.729909'),
(902, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:06.046878'),
(903, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:06.345005'),
(904, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:06.641303'),
(905, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:06.931318'),
(906, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:07.229203'),
(907, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:07.526885'),
(908, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:07.838591'),
(909, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:08.134252'),
(910, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:08.438747'),
(911, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:08.735228'),
(912, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:09.173572'),
(913, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:09.523025'),
(914, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:09.773577'),
(915, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:10.021330'),
(916, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:10.264676'),
(917, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:10.530681'),
(918, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:10.830837'),
(919, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:11.130119'),
(920, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:11.429837'),
(921, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:11.733436'),
(922, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:12.035349'),
(923, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:12.333735'),
(924, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:12.631411'),
(925, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:12.928259'),
(926, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:13.240127'),
(927, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:13.528658'),
(928, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:13.829928'),
(929, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:14.128697'),
(930, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:14.473158'),
(931, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:14.760726'),
(932, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:15.070692'),
(933, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:15.326485'),
(934, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:15.628177'),
(935, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:15.932910'),
(936, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:16.230184'),
(937, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:16.544419'),
(938, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:16.830608'),
(939, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:17.125310'),
(940, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:17.426562'),
(941, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:17.726015'),
(942, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:18.026968'),
(943, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:18.326924'),
(944, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:18.624967'),
(945, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:18.929135'),
(946, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:19.226418'),
(947, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:19.527255'),
(948, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:19.832243'),
(949, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:20.133411'),
(950, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:20.437320'),
(951, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:20.737053'),
(952, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:21.031954'),
(953, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:21.327346'),
(954, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:21.627783'),
(955, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:21.929834'),
(956, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:22.226302'),
(957, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:30:22.532931'),
(958, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:33:56.087223'),
(959, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:38:55.581212'),
(960, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:01.812161'),
(961, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:02.061272'),
(962, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:02.306089'),
(963, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:02.561160');
INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(964, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:02.814640'),
(965, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:03.073675'),
(966, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:03.338733'),
(967, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:03.595834'),
(968, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:03.859962'),
(969, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:04.118661'),
(970, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:09.820514'),
(971, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:10.130684'),
(972, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:10.426230'),
(973, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:10.718449'),
(974, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:11.020808'),
(975, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:11.328412'),
(976, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:11.625666'),
(977, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:11.923400'),
(978, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:12.222099'),
(979, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:12.514660'),
(980, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:12.819553'),
(981, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:13.118482'),
(982, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:13.421406'),
(983, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:13.721937'),
(984, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:14.029147'),
(985, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:14.318623'),
(986, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:14.616687'),
(987, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:14.919345'),
(988, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:15.218057'),
(989, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:15.531296'),
(990, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:15.827771'),
(991, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:16.126122'),
(992, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:16.422926'),
(993, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:16.715396'),
(994, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:17.015781'),
(995, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:17.317525'),
(996, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:17.618025'),
(997, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:17.915286'),
(998, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:18.214644'),
(999, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:18.517139'),
(1000, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:18.817030'),
(1001, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:19.118387'),
(1002, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:19.424290'),
(1003, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:19.725813'),
(1004, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:20.024143'),
(1005, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:20.327026'),
(1006, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:20.615918'),
(1007, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:20.919204'),
(1008, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:21.218407'),
(1009, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:21.514336'),
(1010, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:21.814817'),
(1011, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:22.114489'),
(1012, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:22.419969'),
(1013, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:22.717451'),
(1014, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:23.156224'),
(1015, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:23.528285'),
(1016, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:23.778524'),
(1017, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:24.042193'),
(1018, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:24.303934'),
(1019, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:24.561891'),
(1020, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:41.336039'),
(1021, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:41.588432'),
(1022, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:41.877364'),
(1023, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:42.173643'),
(1024, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:42.472311'),
(1025, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:42.774523'),
(1026, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:43.076565'),
(1027, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:43.375255'),
(1028, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:43.673566'),
(1029, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:43.973415'),
(1030, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:44.273820'),
(1031, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:44.573426'),
(1032, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:44.881007'),
(1033, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:45.180600'),
(1034, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:45.481683'),
(1035, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:45.778573'),
(1036, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:46.073441'),
(1037, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:46.371481'),
(1038, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:46.673330'),
(1039, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:46.970242'),
(1040, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:47.289208'),
(1041, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:47.591067'),
(1042, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:47.876678'),
(1043, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:48.179113'),
(1044, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:48.475209'),
(1045, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:48.781329'),
(1046, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:49.082651'),
(1047, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:49.385428'),
(1048, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:49.681428'),
(1049, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:49.976034'),
(1050, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:50.279058'),
(1051, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:50.575377'),
(1052, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:50.881276'),
(1053, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:51.218507'),
(1054, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:51.493342'),
(1055, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:51.785797'),
(1056, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:52.077809'),
(1057, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:52.377854'),
(1058, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:52.676597'),
(1059, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:52.982406'),
(1060, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:53.553577'),
(1061, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:53.837826'),
(1062, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:54.084269'),
(1063, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:54.335180'),
(1064, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:54.593406'),
(1065, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:54.843478'),
(1066, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:55.095929'),
(1067, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:55.385933'),
(1068, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:55.679976'),
(1069, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:55.978169'),
(1070, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:56.277107'),
(1071, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:56.630251'),
(1072, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:56.883700'),
(1073, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:57.189428'),
(1074, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:57.485539'),
(1075, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:57.782521'),
(1076, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:58.073856'),
(1077, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:58.376875'),
(1078, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:58.674088'),
(1079, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:58.983236'),
(1080, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:59.278121'),
(1081, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:59.578227'),
(1082, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:39:59.881016'),
(1083, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:00.178998'),
(1084, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:00.474900'),
(1085, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:00.784580'),
(1086, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:01.081524'),
(1087, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:01.383272'),
(1088, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:01.679457'),
(1089, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:01.977186'),
(1090, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:02.275389'),
(1091, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:02.793018'),
(1092, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:03.035614'),
(1093, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:03.282313'),
(1094, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:03.527816'),
(1095, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:03.800965'),
(1096, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:04.083449'),
(1097, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:04.384528'),
(1098, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:04.685706'),
(1099, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:04.990957'),
(1100, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:05.293398'),
(1101, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:05.591060'),
(1102, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:05.886030'),
(1103, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:06.182153'),
(1104, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:06.485461'),
(1105, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:06.784328'),
(1106, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:07.083403'),
(1107, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:07.388600'),
(1108, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:07.688226'),
(1109, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:07.985980'),
(1110, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:08.288235'),
(1111, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:08.585341'),
(1112, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:08.898757'),
(1113, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:09.202463'),
(1114, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:09.494033'),
(1115, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:09.790713'),
(1116, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:10.084846'),
(1117, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:10.382997'),
(1118, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:10.683984'),
(1119, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:40:10.987152'),
(1120, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 07:45:03.853924'),
(1121, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:15.599811'),
(1122, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:33.751245'),
(1123, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:34.024423'),
(1124, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:34.294768'),
(1125, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:34.575914'),
(1126, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:34.857599'),
(1127, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:35.162016'),
(1128, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:35.442656'),
(1129, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:35.710010'),
(1130, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:35.977277'),
(1131, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:36.246884'),
(1132, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:43.164094'),
(1133, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:43.480038'),
(1134, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:43.912760'),
(1135, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:44.187666'),
(1136, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:44.486204'),
(1137, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:44.768145'),
(1138, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:45.041480'),
(1139, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:45.303441'),
(1140, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:45.553853'),
(1141, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:45.820167'),
(1142, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:46.072466'),
(1143, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:46.331324'),
(1144, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:46.601756'),
(1145, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:46.886798'),
(1146, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:47.201991'),
(1147, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:47.482144'),
(1148, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:47.775119'),
(1149, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:48.080911'),
(1150, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:48.375167'),
(1151, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:48.695950'),
(1152, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:48.995626'),
(1153, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:49.297720'),
(1154, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:49.597828'),
(1155, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:49.931185'),
(1156, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:50.244112'),
(1157, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:50.510625'),
(1158, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:50.843256'),
(1159, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:51.133270'),
(1160, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:51.471530'),
(1161, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:51.730099'),
(1162, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:51.996280'),
(1163, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:52.296943'),
(1164, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:52.603058'),
(1165, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:52.896159'),
(1166, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:53.264634'),
(1167, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:53.511487'),
(1168, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:53.790903'),
(1169, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:54.101012'),
(1170, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:54.390845'),
(1171, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:54.695395'),
(1172, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:54.994528'),
(1173, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:55.297313'),
(1174, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:55.599081'),
(1175, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:55.897407'),
(1176, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:56.189107'),
(1177, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:56.510298'),
(1178, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:56.786446'),
(1179, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:57.079554'),
(1180, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:57.372067'),
(1181, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:02:57.705091'),
(1182, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:13.245654'),
(1183, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:13.530581'),
(1184, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:13.817532'),
(1185, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:14.069408'),
(1186, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:14.324992'),
(1187, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:14.589804'),
(1188, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:14.847819'),
(1189, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:15.100669'),
(1190, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:15.367215'),
(1191, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:15.674751'),
(1192, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:15.957105'),
(1193, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:16.215656'),
(1194, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:16.472065'),
(1195, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:16.760450'),
(1196, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:17.058575'),
(1197, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:17.424963'),
(1198, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:17.727368'),
(1199, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:18.035973'),
(1200, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:18.380435'),
(1201, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:18.692257'),
(1202, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:19.014391'),
(1203, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:19.270193'),
(1204, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:19.551183'),
(1205, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:19.920445'),
(1206, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:20.196773'),
(1207, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:20.447057'),
(1208, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:20.726158'),
(1209, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:21.025908'),
(1210, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:21.324768'),
(1211, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:21.624509'),
(1212, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:21.927874'),
(1213, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:22.227656'),
(1214, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:22.527758'),
(1215, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:23.049757'),
(1216, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:23.329620'),
(1217, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:23.583335'),
(1218, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:24.056338'),
(1219, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:24.336779'),
(1220, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:24.588853'),
(1221, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:24.839635'),
(1222, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:25.102907'),
(1223, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:25.352708'),
(1224, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:25.611757'),
(1225, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:25.866016'),
(1226, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:26.141373'),
(1227, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:26.429094'),
(1228, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:26.726044'),
(1229, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:27.020847'),
(1230, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:27.330021'),
(1231, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:27.632183'),
(1232, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:27.937390'),
(1233, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:28.226683'),
(1234, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:28.523464'),
(1235, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:28.818979'),
(1236, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:29.121383'),
(1237, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:29.422453'),
(1238, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:29.721780'),
(1239, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:30.018586'),
(1240, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:30.320503'),
(1241, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:30.626723'),
(1242, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:30.922457'),
(1243, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:31.217390'),
(1244, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:31.533029'),
(1245, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:31.809571'),
(1246, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:32.117735'),
(1247, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:32.443038'),
(1248, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:32.717321'),
(1249, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:33.035532'),
(1250, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:33.341849'),
(1251, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:33.607303'),
(1252, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:33.901926'),
(1253, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:34.247279'),
(1254, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:34.516403'),
(1255, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:34.808132'),
(1256, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:35.135151'),
(1257, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:35.404782'),
(1258, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:35.741131'),
(1259, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:36.027128'),
(1260, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:36.335292'),
(1261, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:36.621063'),
(1262, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:36.905000'),
(1263, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:37.209448'),
(1264, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:37.517227'),
(1265, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:37.884074'),
(1266, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:38.165054'),
(1267, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:38.460031'),
(1268, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:38.736794'),
(1269, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:39.001608'),
(1270, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:39.298821'),
(1271, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:39.605730'),
(1272, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:39.897747'),
(1273, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:40.200362'),
(1274, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:40.510006'),
(1275, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:40.798633'),
(1276, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:41.114444'),
(1277, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:41.401177'),
(1278, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:41.705178'),
(1279, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:42.031440'),
(1280, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:42.297484'),
(1281, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:03:42.688014'),
(1282, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:04:11.626070'),
(1283, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:04:46.777294'),
(1284, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:11.919684'),
(1285, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:19.743407'),
(1286, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:19.986169'),
(1287, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:20.251644'),
(1288, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:20.660255'),
(1289, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:21.130226'),
(1290, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:21.391055'),
(1291, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:21.659442'),
(1292, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:21.930824'),
(1293, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:22.192463'),
(1294, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:22.558894'),
(1295, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:28.708846'),
(1296, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:28.961317'),
(1297, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:29.253834'),
(1298, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:29.565124'),
(1299, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:29.852377'),
(1300, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:30.159638'),
(1301, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:30.455848'),
(1302, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:30.756073'),
(1303, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:31.102908'),
(1304, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:31.363968'),
(1305, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:31.668491'),
(1306, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:32.022830'),
(1307, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:32.281597'),
(1308, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:32.596850'),
(1309, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:32.897709'),
(1310, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:33.183437'),
(1311, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:33.542232'),
(1312, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:33.821050'),
(1313, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:34.079261'),
(1314, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:34.396255'),
(1315, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:34.658119'),
(1316, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:34.964096'),
(1317, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:35.314349'),
(1318, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:35.594976'),
(1319, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:35.878271'),
(1320, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:36.168892'),
(1321, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:36.474558'),
(1322, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:36.769683'),
(1323, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:37.055349'),
(1324, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:37.355453'),
(1325, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:37.652129'),
(1326, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:37.950545'),
(1327, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:38.260185'),
(1328, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:38.558039'),
(1329, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:38.853332'),
(1330, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:39.154494'),
(1331, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:39.452166'),
(1332, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:39.752132'),
(1333, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:40.061283'),
(1334, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:40.370249'),
(1335, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:40.667742'),
(1336, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:40.957130'),
(1337, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:41.259454'),
(1338, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:41.552177'),
(1339, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:41.853017'),
(1340, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:42.154001'),
(1341, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:42.455920'),
(1342, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:42.756988'),
(1343, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:43.085101'),
(1344, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:10:43.364515'),
(1345, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:01.866376'),
(1346, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:02.203987');
INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(1347, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:02.458482'),
(1348, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:02.705523'),
(1349, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:02.991443'),
(1350, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:03.269599'),
(1351, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:03.574638'),
(1352, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:03.917426'),
(1353, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:04.229723'),
(1354, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:04.479553'),
(1355, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:04.780429'),
(1356, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:05.084771'),
(1357, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:05.381833'),
(1358, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:05.682119'),
(1359, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:05.979025'),
(1360, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:06.287616'),
(1361, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:06.580258'),
(1362, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:06.874166'),
(1363, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:07.175076'),
(1364, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:07.470416'),
(1365, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:07.772686'),
(1366, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:08.072683'),
(1367, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:08.388345'),
(1368, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:08.696911'),
(1369, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:09.000424'),
(1370, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:09.312860'),
(1371, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:09.600964'),
(1372, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:09.891084'),
(1373, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:10.191157'),
(1374, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:10.490993'),
(1375, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:10.799311'),
(1376, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:11.093003'),
(1377, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:11.390466'),
(1378, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:11.690033'),
(1379, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:11.990457'),
(1380, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:12.288563'),
(1381, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:12.590131'),
(1382, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:12.899009'),
(1383, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:13.182113'),
(1384, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:13.481084'),
(1385, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:13.781675'),
(1386, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:14.072982'),
(1387, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:14.379287'),
(1388, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:14.680410'),
(1389, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:14.975630'),
(1390, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:15.284463'),
(1391, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:15.575650'),
(1392, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:15.886997'),
(1393, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:16.189815'),
(1394, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:16.487564'),
(1395, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:16.794621'),
(1396, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:17.094986'),
(1397, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:17.393776'),
(1398, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:17.692945'),
(1399, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:17.990594'),
(1400, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:18.294449'),
(1401, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:18.612114'),
(1402, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:18.919962'),
(1403, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:19.193179'),
(1404, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:19.488751'),
(1405, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:19.793473'),
(1406, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:20.126753'),
(1407, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:20.454105'),
(1408, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:20.736187'),
(1409, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:21.017967'),
(1410, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:21.303557'),
(1411, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:21.594175'),
(1412, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:21.896116'),
(1413, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:22.185633'),
(1414, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:22.489463'),
(1415, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:22.794105'),
(1416, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:23.093614'),
(1417, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:23.388918'),
(1418, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:23.687223'),
(1419, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:23.989316'),
(1420, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:24.289151'),
(1421, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:24.588938'),
(1422, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:24.897111'),
(1423, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:25.194955'),
(1424, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:25.495042'),
(1425, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:25.793669'),
(1426, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:26.090896'),
(1427, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:26.388266'),
(1428, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:26.671692'),
(1429, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:26.975681'),
(1430, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:27.271259'),
(1431, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:27.590921'),
(1432, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:27.893545'),
(1433, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:28.189431'),
(1434, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:28.490941'),
(1435, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:28.796358'),
(1436, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:29.094080'),
(1437, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:29.395228'),
(1438, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:29.694888'),
(1439, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:30.016939'),
(1440, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:30.291608'),
(1441, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:30.598133'),
(1442, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:30.899285'),
(1443, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:31.191373'),
(1444, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:11:31.495782'),
(1445, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:20:34.811371'),
(1446, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:21:15.288825'),
(1447, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:27:56.656878'),
(1448, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:03.178854'),
(1449, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:03.429234'),
(1450, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:03.680650'),
(1451, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:03.973564'),
(1452, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:04.247826'),
(1453, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:04.534600'),
(1454, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:04.825816'),
(1455, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:05.095354'),
(1456, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:05.353129'),
(1457, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:05.610770'),
(1458, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:12.180019'),
(1459, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:12.459164'),
(1460, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:12.756726'),
(1461, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:13.066779'),
(1462, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:13.354976'),
(1463, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:13.689560'),
(1464, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:13.961170'),
(1465, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:14.258511'),
(1466, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:14.558896'),
(1467, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:14.862551'),
(1468, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:15.163648'),
(1469, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:15.463001'),
(1470, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:15.809381'),
(1471, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:16.098250'),
(1472, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:16.372463'),
(1473, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:16.657622'),
(1474, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:16.960535'),
(1475, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:17.258104'),
(1476, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:17.567533'),
(1477, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:17.865829'),
(1478, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:18.159706'),
(1479, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:18.459717'),
(1480, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:18.763485'),
(1481, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:19.064085'),
(1482, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:19.362844'),
(1483, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:19.663888'),
(1484, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:19.962826'),
(1485, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:20.260421'),
(1486, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:20.562097'),
(1487, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:20.860629'),
(1488, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:21.160616'),
(1489, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:21.605739'),
(1490, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:21.941265'),
(1491, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:22.206484'),
(1492, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:22.468425'),
(1493, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:22.729316'),
(1494, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:23.041944'),
(1495, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:23.304946'),
(1496, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:23.594281'),
(1497, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:23.876994'),
(1498, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:24.160490'),
(1499, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:24.459442'),
(1500, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:24.759686'),
(1501, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:25.058745'),
(1502, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:25.427532'),
(1503, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:25.833955'),
(1504, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:26.122400'),
(1505, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:26.413715'),
(1506, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:26.891963'),
(1507, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:27.401045'),
(1508, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:44.784903'),
(1509, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:45.073285'),
(1510, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:45.511943'),
(1511, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:45.944498'),
(1512, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:46.242440'),
(1513, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:46.569777'),
(1514, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:46.879149'),
(1515, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:47.196451'),
(1516, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:47.455794'),
(1517, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:47.734672'),
(1518, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:47.995431'),
(1519, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:48.253708'),
(1520, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:48.513959'),
(1521, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:48.770385'),
(1522, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:49.026559'),
(1523, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:49.279646'),
(1524, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:49.582730'),
(1525, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:49.870708'),
(1526, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:50.171881'),
(1527, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:50.479531'),
(1528, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:50.782773'),
(1529, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:51.056009'),
(1530, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:51.368424'),
(1531, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:51.658204'),
(1532, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:51.954144'),
(1533, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:52.254719'),
(1534, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:52.564345'),
(1535, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:52.877225'),
(1536, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:53.186761'),
(1537, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:53.471298'),
(1538, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:53.841877'),
(1539, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:54.297054'),
(1540, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:54.570121'),
(1541, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:54.848379'),
(1542, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:55.114786'),
(1543, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:55.374370'),
(1544, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:55.643513'),
(1545, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:55.894748'),
(1546, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:56.173122'),
(1547, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:56.456166'),
(1548, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:56.753457'),
(1549, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:57.065145'),
(1550, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:57.359554'),
(1551, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:57.659678'),
(1552, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:57.972192'),
(1553, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:58.368000'),
(1554, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:58.652924'),
(1555, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:58.903387'),
(1556, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:59.170569'),
(1557, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:59.482582'),
(1558, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:28:59.784475'),
(1559, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:00.095915'),
(1560, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:00.364530'),
(1561, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:00.685915'),
(1562, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:00.964225'),
(1563, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:01.269768'),
(1564, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:01.554756'),
(1565, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:01.873566'),
(1566, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:02.172700'),
(1567, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:02.455303'),
(1568, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:02.758055'),
(1569, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:03.074577'),
(1570, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:03.389185'),
(1571, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:03.661743'),
(1572, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:03.952121'),
(1573, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:04.259835'),
(1574, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:04.824260'),
(1575, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:05.070904'),
(1576, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:05.314860'),
(1577, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:05.559167'),
(1578, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:05.824436'),
(1579, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:06.085898'),
(1580, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:06.381122'),
(1581, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:06.675131'),
(1582, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:06.989523'),
(1583, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:07.286855'),
(1584, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:07.563640'),
(1585, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:07.862760'),
(1586, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:08.166243'),
(1587, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:08.461977'),
(1588, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:08.762519'),
(1589, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:09.150181'),
(1590, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:09.449745'),
(1591, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:09.766048'),
(1592, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:10.072990'),
(1593, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:10.413644'),
(1594, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:10.742886'),
(1595, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:11.064730'),
(1596, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:11.414432'),
(1597, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:11.906304'),
(1598, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:12.336624'),
(1599, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:12.716292'),
(1600, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:13.089132'),
(1601, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:13.385811'),
(1602, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:13.691885'),
(1603, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:14.035468'),
(1604, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:14.327986'),
(1605, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:14.609786'),
(1606, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:14.868928'),
(1607, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:29:15.125480'),
(1608, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 0, 'Mật khẩu sai', '2026-11-26 09:29:54.173854'),
(1609, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 0, 'Mật khẩu sai', '2026-11-26 09:30:23.607493'),
(1610, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:37:05.046252'),
(1611, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:37:18.487351'),
(1612, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:37:45.272902'),
(1613, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:47:20.591387'),
(1614, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:49:08.467263'),
(1615, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:49:35.684484'),
(1616, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:49:59.676455'),
(1617, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:06.977399'),
(1618, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:21.318724'),
(1619, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:21.828590'),
(1620, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:22.276132'),
(1621, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:22.790423'),
(1622, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:23.265279'),
(1623, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:23.903510'),
(1624, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:24.280217'),
(1625, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:24.767474'),
(1626, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:25.274755'),
(1627, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:25.780824'),
(1628, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:32.350106'),
(1629, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:32.626280'),
(1630, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:32.945656'),
(1631, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:33.230059'),
(1632, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:33.536083'),
(1633, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:33.889033'),
(1634, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:34.145260'),
(1635, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:34.394029'),
(1636, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:34.654786'),
(1637, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:34.909774'),
(1638, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:35.159036'),
(1639, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:35.398418'),
(1640, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:35.661310'),
(1641, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:35.908338'),
(1642, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:36.158478'),
(1643, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:36.399107'),
(1644, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:36.641485'),
(1645, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:36.895483'),
(1646, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:37.143165'),
(1647, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:37.387514'),
(1648, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:37.633471'),
(1649, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:37.877252'),
(1650, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:38.121764'),
(1651, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:38.367309'),
(1652, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:38.622675'),
(1653, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:38.863940'),
(1654, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:39.109017'),
(1655, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:39.361405'),
(1656, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:39.603213'),
(1657, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:39.854825'),
(1658, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:40.123728'),
(1659, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:40.377315'),
(1660, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:40.657131'),
(1661, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:40.899831'),
(1662, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:41.148124'),
(1663, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:41.409536'),
(1664, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:41.657702'),
(1665, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:41.959499'),
(1666, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:42.199027'),
(1667, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:42.436239'),
(1668, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:42.677310'),
(1669, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:42.915679'),
(1670, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:43.157843'),
(1671, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:43.495914'),
(1672, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:43.762440'),
(1673, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:44.021210'),
(1674, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:44.310718'),
(1675, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:44.646850'),
(1676, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:45.115920'),
(1677, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:59.195493'),
(1678, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:59.474972'),
(1679, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:50:59.786675'),
(1680, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:00.063491'),
(1681, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:00.398753'),
(1682, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:00.741730'),
(1683, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:01.085061'),
(1684, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:01.478143'),
(1685, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:01.776518'),
(1686, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:02.054138'),
(1687, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:02.325604'),
(1688, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:02.618294'),
(1689, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:02.897437'),
(1690, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:03.169783'),
(1691, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:03.463532'),
(1692, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:03.764822'),
(1693, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:04.093784'),
(1694, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:04.354540'),
(1695, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:04.629325'),
(1696, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:04.928608'),
(1697, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:05.228161'),
(1698, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:05.621029'),
(1699, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:06.007353'),
(1700, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:06.324126'),
(1701, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:06.625428'),
(1702, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:06.905023'),
(1703, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:07.183457'),
(1704, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:07.447172'),
(1705, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:07.701110'),
(1706, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:07.958457'),
(1707, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:08.248420'),
(1708, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:08.532510'),
(1709, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:08.802140'),
(1710, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:09.090210'),
(1711, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:09.368281'),
(1712, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:09.670412'),
(1713, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:10.031267'),
(1714, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:10.389740'),
(1715, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:10.750393'),
(1716, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:11.283142'),
(1717, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:11.614894'),
(1718, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:11.895308'),
(1719, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:12.169410'),
(1720, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:12.455169'),
(1721, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:12.736368'),
(1722, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:12.996443'),
(1723, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:13.269153'),
(1724, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:13.530586'),
(1725, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:13.796663'),
(1726, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:14.066060'),
(1727, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:14.338258'),
(1728, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:14.608014'),
(1729, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:14.878890');
INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(1730, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:15.146789'),
(1731, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:15.414696'),
(1732, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:15.707635'),
(1733, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:15.986767'),
(1734, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:16.264289'),
(1735, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:16.531504'),
(1736, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:16.815059'),
(1737, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:17.105832'),
(1738, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:17.397376'),
(1739, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:17.692265'),
(1740, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:17.987396'),
(1741, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:18.295178'),
(1742, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:18.579099'),
(1743, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:18.880226'),
(1744, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:19.179143'),
(1745, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:19.479829'),
(1746, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:19.786401'),
(1747, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:20.084999'),
(1748, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:20.395100'),
(1749, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:20.685243'),
(1750, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:20.978301'),
(1751, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:21.282382'),
(1752, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:21.591251'),
(1753, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:21.881590'),
(1754, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:22.188256'),
(1755, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:22.477587'),
(1756, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:22.778392'),
(1757, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:23.080144'),
(1758, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:23.378011'),
(1759, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:23.686478'),
(1760, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:23.986334'),
(1761, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:24.287387'),
(1762, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:24.582622'),
(1763, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:24.887730'),
(1764, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:25.184133'),
(1765, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:25.480164'),
(1766, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:25.779951'),
(1767, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:26.083640'),
(1768, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:26.385463'),
(1769, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:26.679544'),
(1770, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:27.006934'),
(1771, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:27.330598'),
(1772, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:27.615779'),
(1773, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:27.930593'),
(1774, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:28.199600'),
(1775, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:28.516752'),
(1776, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:51:28.803327'),
(1777, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:55:55.749172'),
(1778, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:59:22.598744'),
(1779, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 09:59:44.508691'),
(1780, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:01:27.438022'),
(1781, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:01:59.673740'),
(1782, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:00.681346'),
(1783, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:01.669210'),
(1784, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:02.661622'),
(1785, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:03.676350'),
(1786, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:04.680442'),
(1787, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:05.659652'),
(1788, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:06.669450'),
(1789, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:07.659863'),
(1790, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:08.660656'),
(1791, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:19.909763'),
(1792, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:20.156198'),
(1793, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:20.409593'),
(1794, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:20.673843'),
(1795, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:20.935745'),
(1796, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:21.209287'),
(1797, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:21.540026'),
(1798, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:21.819172'),
(1799, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:22.083666'),
(1800, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:22.344031'),
(1801, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:22.621589'),
(1802, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:22.882930'),
(1803, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:23.139652'),
(1804, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:23.407819'),
(1805, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:23.659888'),
(1806, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:23.971480'),
(1807, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:24.381450'),
(1808, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:24.780853'),
(1809, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:25.040900'),
(1810, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:25.318109'),
(1811, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:25.560690'),
(1812, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:25.805821'),
(1813, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:26.051594'),
(1814, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:26.326505'),
(1815, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:26.581144'),
(1816, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:26.828524'),
(1817, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:27.080272'),
(1818, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:27.324043'),
(1819, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:27.578992'),
(1820, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:27.830548'),
(1821, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:28.077898'),
(1822, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:28.324978'),
(1823, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:28.572944'),
(1824, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:28.828202'),
(1825, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:29.078145'),
(1826, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:29.326464'),
(1827, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:29.576723'),
(1828, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:29.823127'),
(1829, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:30.069751'),
(1830, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:30.327796'),
(1831, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:30.592368'),
(1832, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:30.848128'),
(1833, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:31.124101'),
(1834, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:31.378151'),
(1835, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:31.629012'),
(1836, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:31.901070'),
(1837, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:32.279764'),
(1838, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:32.688411'),
(1839, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:47.447225'),
(1840, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:47.700768'),
(1841, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:47.951049'),
(1842, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:48.200409'),
(1843, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:48.451112'),
(1844, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:48.704191'),
(1845, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:48.952849'),
(1846, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:49.206085'),
(1847, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:49.455653'),
(1848, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:49.711646'),
(1849, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:49.961412'),
(1850, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:50.209290'),
(1851, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:50.463409'),
(1852, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:50.844772'),
(1853, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:51.274437'),
(1854, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:51.546744'),
(1855, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:52.158708'),
(1856, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:52.472018'),
(1857, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:52.761406'),
(1858, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:53.027101'),
(1859, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:53.312868'),
(1860, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:53.597769'),
(1861, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:53.864986'),
(1862, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:54.151383'),
(1863, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:54.436979'),
(1864, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:54.715814'),
(1865, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:54.980208'),
(1866, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:55.276163'),
(1867, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:55.560028'),
(1868, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:55.838690'),
(1869, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:56.116965'),
(1870, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:56.390645'),
(1871, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:56.722527'),
(1872, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:57.057315'),
(1873, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:57.333576'),
(1874, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:57.634080'),
(1875, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:57.940069'),
(1876, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:58.209781'),
(1877, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:58.487941'),
(1878, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:58.762860'),
(1879, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:59.050878'),
(1880, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:59.328598'),
(1881, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:02:59.636429'),
(1882, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:00.032177'),
(1883, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:00.429661'),
(1884, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:11.384176'),
(1885, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:11.685967'),
(1886, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:11.993077'),
(1887, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:12.276066'),
(1888, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:12.569750'),
(1889, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:12.867796'),
(1890, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:13.178532'),
(1891, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:13.471528'),
(1892, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:13.789421'),
(1893, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:14.071424'),
(1894, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:14.369897'),
(1895, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:14.671103'),
(1896, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:14.981166'),
(1897, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:15.270751'),
(1898, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:15.590009'),
(1899, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:15.911322'),
(1900, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:16.184982'),
(1901, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:16.527442'),
(1902, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:16.899821'),
(1903, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:17.184958'),
(1904, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:17.458987'),
(1905, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:17.721871'),
(1906, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:17.986551'),
(1907, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:18.291969'),
(1908, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:18.589282'),
(1909, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:18.877128'),
(1910, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:19.169956'),
(1911, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:19.473064'),
(1912, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:19.770651'),
(1913, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:20.080737'),
(1914, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:20.373109'),
(1915, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:20.669666'),
(1916, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:20.975097'),
(1917, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:21.270544'),
(1918, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:21.581001'),
(1919, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:21.882330'),
(1920, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:22.183074'),
(1921, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:22.470593'),
(1922, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:22.766860'),
(1923, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:23.069933'),
(1924, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:23.376534'),
(1925, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:23.683734'),
(1926, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:23.972066'),
(1927, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:24.268784'),
(1928, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:24.572288'),
(1929, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:24.872249'),
(1930, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:25.168531'),
(1931, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:25.473577'),
(1932, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:25.766302'),
(1933, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:26.066379'),
(1934, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:26.384776'),
(1935, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:26.682242'),
(1936, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:26.986584'),
(1937, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:27.272713'),
(1938, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:27.573075'),
(1939, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:27.870460'),
(1940, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:28.168120'),
(1941, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:28.478576'),
(1942, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:28.785737'),
(1943, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:29.081661'),
(1944, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:29.387264'),
(1945, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:29.669701'),
(1946, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:29.967766'),
(1947, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:30.267690'),
(1948, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:30.567643'),
(1949, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:30.870066'),
(1950, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:31.167597'),
(1951, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:31.466118'),
(1952, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:31.768437'),
(1953, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:32.073524'),
(1954, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:32.370126'),
(1955, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:32.669396'),
(1956, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:32.970588'),
(1957, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:33.270538'),
(1958, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:33.570567'),
(1959, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:33.888757'),
(1960, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:34.169784'),
(1961, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:34.479776'),
(1962, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:34.772271'),
(1963, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:35.067770'),
(1964, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:35.367121'),
(1965, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:35.670389'),
(1966, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:35.969293'),
(1967, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:36.267342'),
(1968, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:36.571209'),
(1969, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:36.868256'),
(1970, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:37.171409'),
(1971, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:37.472601'),
(1972, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:37.770064'),
(1973, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:38.071595'),
(1974, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:38.372284'),
(1975, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:38.680528'),
(1976, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:38.971852'),
(1977, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:39.268365'),
(1978, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:39.569120'),
(1979, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:39.872557'),
(1980, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:40.169586'),
(1981, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:40.470074'),
(1982, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:40.773488'),
(1983, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:03:41.067561'),
(1984, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:09:28.298249'),
(1985, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:09:34.135602'),
(1986, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:09:38.724950'),
(1987, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:09:42.168735'),
(1988, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:09:46.775949'),
(1989, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:09:51.011934'),
(1990, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:11:30.796974'),
(1991, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:12:44.840936'),
(1992, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:12:55.969833'),
(1993, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:12:56.992475'),
(1994, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:12:57.988246'),
(1995, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:12:58.963551'),
(1996, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:00.173767'),
(1997, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:00.962285'),
(1998, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:01.955400'),
(1999, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:02.979122'),
(2000, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:04.031701'),
(2001, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:04.950976'),
(2002, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:11.660267'),
(2003, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:11.911685'),
(2004, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:12.159600'),
(2005, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:12.409896'),
(2006, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:12.666059'),
(2007, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:12.925382'),
(2008, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:13.191792'),
(2009, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:13.467656'),
(2010, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:13.762872'),
(2011, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:14.030958'),
(2012, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:14.280677'),
(2013, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:14.528475'),
(2014, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:14.780533'),
(2015, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:15.045525'),
(2016, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:15.292868'),
(2017, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:15.539702'),
(2018, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:15.835340'),
(2019, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:16.127956'),
(2020, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:16.384628'),
(2021, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:16.631897'),
(2022, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:16.878700'),
(2023, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:17.141563'),
(2024, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:17.394988'),
(2025, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:17.648427'),
(2026, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:17.900781'),
(2027, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:18.187221'),
(2028, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:18.437601'),
(2029, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:18.681012'),
(2030, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:18.941482'),
(2031, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:19.190681'),
(2032, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:19.446596'),
(2033, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:19.697259'),
(2034, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:19.944624'),
(2035, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:20.191496'),
(2036, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:20.439792'),
(2037, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:20.689292'),
(2038, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:20.961001'),
(2039, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:21.212341'),
(2040, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:21.495181'),
(2041, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:21.758049'),
(2042, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:22.042750'),
(2043, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:22.293467'),
(2044, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:22.728435'),
(2045, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:23.068732'),
(2046, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:23.344333'),
(2047, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:23.919215'),
(2048, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:24.252347'),
(2049, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:24.622504'),
(2050, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:31.774594'),
(2051, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:32.067767'),
(2052, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:32.328533'),
(2053, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:32.621579'),
(2054, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:32.898870'),
(2055, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:33.150646'),
(2056, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:33.403458'),
(2057, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:33.667963'),
(2058, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:33.934559'),
(2059, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:34.221687'),
(2060, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:34.463887'),
(2061, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:34.745464'),
(2062, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:35.127115'),
(2063, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:35.401535'),
(2064, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:35.668930'),
(2065, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:35.931610'),
(2066, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:36.326150'),
(2067, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:36.710559'),
(2068, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:36.985996'),
(2069, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:37.260422'),
(2070, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:37.526864'),
(2071, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:37.804721'),
(2072, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:38.182074'),
(2073, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:38.479711'),
(2074, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:38.806234'),
(2075, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:39.188141'),
(2076, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:39.492419'),
(2077, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:39.798886'),
(2078, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:40.101508'),
(2079, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:40.421692'),
(2080, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:40.747816'),
(2081, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:41.014512'),
(2082, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:41.278321'),
(2083, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:41.564910'),
(2084, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:41.818482'),
(2085, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:42.076316'),
(2086, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:42.361884'),
(2087, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:42.621925'),
(2088, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:42.878020'),
(2089, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:43.148254'),
(2090, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:43.409373'),
(2091, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:43.667094'),
(2092, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:43.986401'),
(2093, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:44.357085'),
(2094, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:44.825139'),
(2095, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:52.926569'),
(2096, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:53.273810'),
(2097, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:53.525901'),
(2098, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:53.810404'),
(2099, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:54.109436'),
(2100, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:54.417789'),
(2101, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:54.717640'),
(2102, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:55.009599'),
(2103, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:55.301856'),
(2104, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:55.634229'),
(2105, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:55.965231'),
(2106, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:56.317957'),
(2107, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:56.649827'),
(2108, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:56.908927'),
(2109, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:57.160406'),
(2110, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:57.428383'),
(2111, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:57.715871'),
(2112, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:58.011824');
INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(2113, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:58.297106'),
(2114, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:58.599319'),
(2115, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:58.896483'),
(2116, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:59.199845'),
(2117, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:59.495978'),
(2118, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:13:59.796502'),
(2119, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:00.098655'),
(2120, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:00.398086'),
(2121, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:00.699316'),
(2122, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:00.995840'),
(2123, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:01.299708'),
(2124, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:01.594547'),
(2125, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:01.894027'),
(2126, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:02.195380'),
(2127, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:02.494965'),
(2128, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:02.799904'),
(2129, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:03.094725'),
(2130, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:03.395351'),
(2131, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:03.695177'),
(2132, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:03.992908'),
(2133, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:04.295225'),
(2134, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:04.596691'),
(2135, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:04.896736'),
(2136, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:05.197427'),
(2137, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:05.739120'),
(2138, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:05.990296'),
(2139, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:06.251446'),
(2140, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:06.790298'),
(2141, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:07.040003'),
(2142, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:07.298367'),
(2143, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:07.561848'),
(2144, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:07.821989'),
(2145, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:08.082282'),
(2146, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:08.347136'),
(2147, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:08.607866'),
(2148, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:08.871800'),
(2149, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:09.134306'),
(2150, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:09.414381'),
(2151, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:09.734441'),
(2152, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:10.011276'),
(2153, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:10.294743'),
(2154, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:10.598713'),
(2155, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:10.903497'),
(2156, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:11.211920'),
(2157, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:11.494705'),
(2158, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:11.798745'),
(2159, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:12.092419'),
(2160, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:12.387747'),
(2161, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:12.693558'),
(2162, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:12.993970'),
(2163, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:13.291815'),
(2164, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:13.596575'),
(2165, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:13.898805'),
(2166, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:14.193390'),
(2167, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:14.493256'),
(2168, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:14.792862'),
(2169, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:15.091408'),
(2170, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:15.390247'),
(2171, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:15.695872'),
(2172, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:15.990648'),
(2173, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:16.298582'),
(2174, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:16.595059'),
(2175, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:16.893580'),
(2176, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:17.198722'),
(2177, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:17.491739'),
(2178, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:17.794482'),
(2179, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:18.093249'),
(2180, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:18.391730'),
(2181, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:18.697688'),
(2182, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:18.996538'),
(2183, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:19.296236'),
(2184, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:19.593686'),
(2185, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:19.895762'),
(2186, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:20.191495'),
(2187, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:20.492362'),
(2188, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:20.794364'),
(2189, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:21.097776'),
(2190, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:21.392878'),
(2191, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:21.692913'),
(2192, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:21.995967'),
(2193, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:22.292846'),
(2194, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:14:22.592222'),
(2195, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:17:14.102659'),
(2196, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:18:33.418550'),
(2197, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:19:18.677623'),
(2198, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:18.141307'),
(2199, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:32.892940'),
(2200, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:33.905439'),
(2201, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:34.889922'),
(2202, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:35.890869'),
(2203, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:36.889376'),
(2204, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:37.889313'),
(2205, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:38.890653'),
(2206, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:39.906141'),
(2207, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:40.932688'),
(2208, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:41.958239'),
(2209, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:47.617506'),
(2210, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:47.948413'),
(2211, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:48.248368'),
(2212, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:48.598018'),
(2213, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:48.899951'),
(2214, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:49.150356'),
(2215, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:49.408925'),
(2216, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:49.663366'),
(2217, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:49.927519'),
(2218, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:50.185776'),
(2219, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:50.436700'),
(2220, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:50.687029'),
(2221, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:50.935670'),
(2222, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:51.197949'),
(2223, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:51.444935'),
(2224, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:51.696580'),
(2225, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:51.967984'),
(2226, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:52.216281'),
(2227, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:52.459928'),
(2228, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:52.713724'),
(2229, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:52.967000'),
(2230, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:53.222045'),
(2231, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:53.479134'),
(2232, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:53.733789'),
(2233, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:53.988802'),
(2234, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:54.253494'),
(2235, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:54.505789'),
(2236, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:54.756137'),
(2237, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:54.999853'),
(2238, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:55.254147'),
(2239, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:55.507186'),
(2240, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:55.765248'),
(2241, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:56.015001'),
(2242, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:56.262939'),
(2243, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:56.515932'),
(2244, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:56.763486'),
(2245, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:57.013604'),
(2246, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:57.263321'),
(2247, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:57.516428'),
(2248, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:57.822376'),
(2249, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:58.100833'),
(2250, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:58.367567'),
(2251, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:58.615445'),
(2252, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:58.862415'),
(2253, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:59.110266'),
(2254, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:59.371343'),
(2255, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:20:59.657167'),
(2256, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:00.039143'),
(2257, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:00.408504'),
(2258, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:08.682363'),
(2259, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:08.935986'),
(2260, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:09.183677'),
(2261, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:09.435883'),
(2262, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:09.686357'),
(2263, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:09.938214'),
(2264, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:10.192851'),
(2265, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:10.441831'),
(2266, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:10.686181'),
(2267, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:10.933765'),
(2268, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:11.179285'),
(2269, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:11.428042'),
(2270, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:11.677162'),
(2271, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:11.923626'),
(2272, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:12.173619'),
(2273, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:12.423064'),
(2274, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:12.681891'),
(2275, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:12.944996'),
(2276, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:13.211828'),
(2277, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:13.478074'),
(2278, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:13.741563'),
(2279, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:14.006316'),
(2280, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:14.269437'),
(2281, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:14.546235'),
(2282, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:14.808343'),
(2283, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:15.077794'),
(2284, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:15.346887'),
(2285, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:15.607885'),
(2286, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:15.876428'),
(2287, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:16.153859'),
(2288, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:16.421291'),
(2289, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:16.704248'),
(2290, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:16.984706'),
(2291, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:17.278204'),
(2292, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:17.549557'),
(2293, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:17.814306'),
(2294, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:18.083203'),
(2295, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:18.358771'),
(2296, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:18.946064'),
(2297, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:19.229833'),
(2298, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:19.514645'),
(2299, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:19.780800'),
(2300, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:20.046673'),
(2301, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:20.305548'),
(2302, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:20.567985'),
(2303, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:20.862369'),
(2304, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:21.251532'),
(2305, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:21.627396'),
(2306, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:28.995266'),
(2307, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:29.297447'),
(2308, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:29.600380'),
(2309, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:29.899653'),
(2310, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:30.188591'),
(2311, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:30.488612'),
(2312, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:30.791511'),
(2313, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:31.087654'),
(2314, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:31.393186'),
(2315, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:31.689166'),
(2316, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:31.987908'),
(2317, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:32.289983'),
(2318, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:32.587028'),
(2319, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:32.886889'),
(2320, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:33.190114'),
(2321, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:33.489581'),
(2322, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:33.790683'),
(2323, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:34.097550'),
(2324, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:34.399820'),
(2325, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:34.689176'),
(2326, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:34.987924'),
(2327, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:35.287356'),
(2328, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:35.589159'),
(2329, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:35.891734'),
(2330, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:36.189846'),
(2331, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:36.487754'),
(2332, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:36.791670'),
(2333, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:37.085103'),
(2334, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:37.384946'),
(2335, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:37.683694'),
(2336, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:37.984876'),
(2337, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:38.286958'),
(2338, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:38.586528'),
(2339, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:38.886662'),
(2340, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:39.183816'),
(2341, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:39.486204'),
(2342, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:39.787375'),
(2343, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:40.086678'),
(2344, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:40.387495'),
(2345, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:40.685911'),
(2346, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:40.984478'),
(2347, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:41.289395'),
(2348, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:41.587883'),
(2349, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:41.886585'),
(2350, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:42.183401'),
(2351, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:42.486735'),
(2352, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:42.793271'),
(2353, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:43.085058'),
(2354, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:43.388659'),
(2355, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:43.685203'),
(2356, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:43.990904'),
(2357, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:44.283896'),
(2358, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:44.586152'),
(2359, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:44.888502'),
(2360, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:45.190944'),
(2361, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:45.485026'),
(2362, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:45.798512'),
(2363, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:46.085723'),
(2364, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:46.384514'),
(2365, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:46.687170'),
(2366, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:47.006141'),
(2367, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:47.287235'),
(2368, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:47.592177'),
(2369, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:47.886571'),
(2370, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:48.185077'),
(2371, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:48.486203'),
(2372, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:48.783566'),
(2373, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:49.085879'),
(2374, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:49.383057'),
(2375, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:49.684084'),
(2376, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:49.987034'),
(2377, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:50.286301'),
(2378, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:50.589061'),
(2379, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:50.890826'),
(2380, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:51.191961'),
(2381, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:51.488648'),
(2382, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:51.785067'),
(2383, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:52.089791'),
(2384, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:52.397642'),
(2385, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:52.694728'),
(2386, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:52.997906'),
(2387, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:53.286811'),
(2388, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:53.586602'),
(2389, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:53.884367'),
(2390, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:54.185398'),
(2391, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:54.484379'),
(2392, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:54.789536'),
(2393, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:55.092509'),
(2394, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:55.387002'),
(2395, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:55.687972'),
(2396, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:55.989536'),
(2397, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:56.289117'),
(2398, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:56.586577'),
(2399, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:56.883058'),
(2400, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:57.193181'),
(2401, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:57.491713'),
(2402, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:57.787914'),
(2403, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:58.087934'),
(2404, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:58.385604'),
(2405, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:21:58.687054'),
(2406, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:36:14.224253'),
(2407, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:36:56.405396'),
(2408, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:37:09.497949'),
(2409, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:37:57.866251'),
(2410, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:38:39.003450'),
(2411, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:41:51.468061'),
(2412, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:45:53.916264'),
(2413, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:47:55.675258'),
(2414, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:14.804462'),
(2415, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:31.768182'),
(2416, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:32.747566'),
(2417, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:33.748237'),
(2418, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:34.742851'),
(2419, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:35.747447'),
(2420, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:36.755380'),
(2421, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:37.751180'),
(2422, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:38.742363'),
(2423, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:39.745264'),
(2424, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:40.774139'),
(2425, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:49.005996'),
(2426, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:49.294578'),
(2427, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:49.539872'),
(2428, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:49.792555'),
(2429, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:50.058425'),
(2430, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:50.331601'),
(2431, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:50.622882'),
(2432, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:50.904301'),
(2433, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:51.163018'),
(2434, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:51.409294'),
(2435, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:51.671435'),
(2436, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:51.918908'),
(2437, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:52.169246'),
(2438, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:52.410719'),
(2439, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:52.655822'),
(2440, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:52.897128'),
(2441, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:53.143241'),
(2442, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:53.390193'),
(2443, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:53.632014'),
(2444, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:53.893829'),
(2445, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:54.143523'),
(2446, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:54.388280'),
(2447, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:54.635972'),
(2448, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:54.877623'),
(2449, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:55.120068'),
(2450, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:55.365372'),
(2451, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:55.612088'),
(2452, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:55.859650'),
(2453, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:56.102838'),
(2454, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:56.344642'),
(2455, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:56.586019'),
(2456, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:56.833914'),
(2457, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:57.081603'),
(2458, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:57.326613'),
(2459, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:57.568651'),
(2460, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:57.811594'),
(2461, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:58.052316'),
(2462, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:58.298535'),
(2463, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:58.550337'),
(2464, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:58.794441'),
(2465, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:59.037113'),
(2466, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:59.279160'),
(2467, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:59.519221'),
(2468, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:48:59.760153'),
(2469, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:00.003040'),
(2470, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:00.246876'),
(2471, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:00.493214'),
(2472, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:00.773047'),
(2473, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:01.113216'),
(2474, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:01.483388'),
(2475, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:12.046190'),
(2476, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:12.302686'),
(2477, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:12.567139'),
(2478, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:12.845878'),
(2479, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:13.111767'),
(2480, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:13.397445'),
(2481, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:13.702823'),
(2482, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:14.046346'),
(2483, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:14.359367'),
(2484, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:14.622138'),
(2485, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:14.865781'),
(2486, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:15.108207'),
(2487, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:15.346888'),
(2488, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:15.589074'),
(2489, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:15.839276'),
(2490, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:16.093508'),
(2491, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:16.348993'),
(2492, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:16.612114'),
(2493, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:16.875693'),
(2494, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:17.143370'),
(2495, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:17.403065');
INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(2496, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:17.694902'),
(2497, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:17.956545'),
(2498, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:18.222771'),
(2499, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:18.490991'),
(2500, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:18.755028'),
(2501, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:19.026954'),
(2502, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:19.292876'),
(2503, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:19.562697'),
(2504, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:19.823748'),
(2505, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:20.090806'),
(2506, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:20.359129'),
(2507, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:20.627101'),
(2508, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:20.893566'),
(2509, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:21.158589'),
(2510, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:21.427595'),
(2511, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:21.706692'),
(2512, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:21.965210'),
(2513, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:22.220954'),
(2514, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:22.522079'),
(2515, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:22.820701'),
(2516, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:23.107863'),
(2517, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:23.435900'),
(2518, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:23.701768'),
(2519, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:24.002344'),
(2520, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:24.321462'),
(2521, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:24.706240'),
(2522, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:25.117767'),
(2523, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:35.943024'),
(2524, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:36.250462'),
(2525, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:36.559399'),
(2526, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:36.859737'),
(2527, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:37.149828'),
(2528, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:37.491333'),
(2529, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:37.745729'),
(2530, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:38.034614'),
(2531, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:38.355432'),
(2532, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:38.641674'),
(2533, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:38.947549'),
(2534, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:39.245046'),
(2535, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:39.547417'),
(2536, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:39.839750'),
(2537, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:40.136393'),
(2538, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:40.439178'),
(2539, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:40.732957'),
(2540, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:41.039559'),
(2541, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:41.336025'),
(2542, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:41.631352'),
(2543, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:41.938485'),
(2544, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:42.233368'),
(2545, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:42.529795'),
(2546, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:42.831153'),
(2547, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:43.130999'),
(2548, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:43.435251'),
(2549, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:43.731165'),
(2550, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:44.028566'),
(2551, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:44.325110'),
(2552, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:44.626101'),
(2553, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:44.925713'),
(2554, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:45.231179'),
(2555, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:45.521038'),
(2556, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:45.859269'),
(2557, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:46.164859'),
(2558, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:46.481666'),
(2559, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:46.744105'),
(2560, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:47.044562'),
(2561, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:47.365852'),
(2562, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:47.665076'),
(2563, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:48.007601'),
(2564, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:48.298791'),
(2565, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:48.578381'),
(2566, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:48.877384'),
(2567, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:49.169823'),
(2568, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:49.485087'),
(2569, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:49.783597'),
(2570, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:50.083091'),
(2571, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:50.370744'),
(2572, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:50.663431'),
(2573, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:50.962693'),
(2574, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:51.294131'),
(2575, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:51.582817'),
(2576, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:51.870047'),
(2577, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:52.168183'),
(2578, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:52.474716'),
(2579, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:52.770846'),
(2580, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:53.071252'),
(2581, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:53.358816'),
(2582, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:53.674940'),
(2583, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:53.949700'),
(2584, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:54.253107'),
(2585, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:54.560617'),
(2586, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:54.842012'),
(2587, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:55.178080'),
(2588, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:55.455773'),
(2589, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:55.753520'),
(2590, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:56.063566'),
(2591, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:56.346317'),
(2592, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:56.653142'),
(2593, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:56.963188'),
(2594, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:57.253721'),
(2595, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:57.545970'),
(2596, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:57.845648'),
(2597, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:58.144767'),
(2598, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:58.453023'),
(2599, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:58.742599'),
(2600, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:59.050559'),
(2601, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:59.355041'),
(2602, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:59.637293'),
(2603, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:49:59.937311'),
(2604, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:00.245789'),
(2605, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:00.540729'),
(2606, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:00.844283'),
(2607, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:01.143804'),
(2608, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:01.439811'),
(2609, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:01.737178'),
(2610, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:02.037890'),
(2611, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:02.337853'),
(2612, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:02.635554'),
(2613, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:02.933966'),
(2614, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:03.233109'),
(2615, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:03.528122'),
(2616, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:03.850141'),
(2617, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:04.143279'),
(2618, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:04.433660'),
(2619, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:04.728588'),
(2620, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:05.030713'),
(2621, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:05.328689'),
(2622, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:50:05.631555'),
(2623, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:54:12.239080'),
(2624, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:58:26.312413'),
(2625, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 10:58:47.138222'),
(2626, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:00:30.547329'),
(2627, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:00:54.855828'),
(2628, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:13.805100'),
(2629, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:14.795210'),
(2630, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:15.801138'),
(2631, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:16.815809'),
(2632, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:17.795820'),
(2633, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:18.796213'),
(2634, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:19.801537'),
(2635, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:20.800625'),
(2636, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:21.797658'),
(2637, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:22.802875'),
(2638, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:29.826781'),
(2639, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:30.077633'),
(2640, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:30.328566'),
(2641, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:30.581518'),
(2642, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:30.836210'),
(2643, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:31.102820'),
(2644, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:31.375251'),
(2645, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:31.671506'),
(2646, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:31.943840'),
(2647, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:32.219828'),
(2648, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:32.478035'),
(2649, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:32.738721'),
(2650, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:33.003453'),
(2651, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:33.258829'),
(2652, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:33.506627'),
(2653, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:33.765498'),
(2654, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:34.014674'),
(2655, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:34.276270'),
(2656, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:34.525458'),
(2657, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:34.779256'),
(2658, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:35.067927'),
(2659, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:35.624967'),
(2660, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:35.973871'),
(2661, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:36.225725'),
(2662, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:36.480304'),
(2663, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:36.751956'),
(2664, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:37.014038'),
(2665, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:37.271360'),
(2666, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:37.518555'),
(2667, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:37.787148'),
(2668, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:38.038955'),
(2669, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:38.290437'),
(2670, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:38.537499'),
(2671, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:38.794058'),
(2672, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:39.043605'),
(2673, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:39.286990'),
(2674, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:39.540821'),
(2675, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:39.788929'),
(2676, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:40.034418'),
(2677, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:40.296153'),
(2678, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:40.555290'),
(2679, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:40.818020'),
(2680, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:41.071471'),
(2681, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:41.336129'),
(2682, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:41.610659'),
(2683, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:41.884990'),
(2684, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:42.196199'),
(2685, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:42.628237'),
(2686, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:50.857774'),
(2687, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:51.110901'),
(2688, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:51.356178'),
(2689, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:51.604807'),
(2690, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:51.851808'),
(2691, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:52.097712'),
(2692, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:52.343139'),
(2693, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:52.588356'),
(2694, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:52.839894'),
(2695, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:53.088139'),
(2696, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:53.341236'),
(2697, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:53.586273'),
(2698, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:53.833623'),
(2699, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:54.083577'),
(2700, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:54.337507'),
(2701, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:54.600235'),
(2702, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:54.869030'),
(2703, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:55.129070'),
(2704, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:55.396395'),
(2705, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:55.671787'),
(2706, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:55.955108'),
(2707, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:56.229169'),
(2708, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:56.504881'),
(2709, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:56.784014'),
(2710, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:57.063586'),
(2711, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:57.335734'),
(2712, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:57.630026'),
(2713, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:57.912827'),
(2714, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:58.198646'),
(2715, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:58.483996'),
(2716, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:58.787836'),
(2717, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:59.081322'),
(2718, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:59.360092'),
(2719, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:59.645366'),
(2720, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:01:59.932386'),
(2721, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:00.214415'),
(2722, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:00.496395'),
(2723, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:00.775163'),
(2724, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:01.076463'),
(2725, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:01.378620'),
(2726, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:01.663296'),
(2727, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:02.303642'),
(2728, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:02.602807'),
(2729, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:03.313968'),
(2730, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:12.917059'),
(2731, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:13.161370'),
(2732, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:13.418789'),
(2733, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:13.718674'),
(2734, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:14.019222'),
(2735, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:14.318519'),
(2736, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:14.626670'),
(2737, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:14.919787'),
(2738, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:15.216449'),
(2739, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:15.514031'),
(2740, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:15.815513'),
(2741, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:16.117730'),
(2742, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:16.415827'),
(2743, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:16.716644'),
(2744, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:17.015292'),
(2745, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:17.322659'),
(2746, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:17.614214'),
(2747, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:17.918547'),
(2748, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:18.217276'),
(2749, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:18.517557'),
(2750, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:18.816111'),
(2751, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:19.115460'),
(2752, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:19.419826'),
(2753, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:19.716412'),
(2754, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:20.018098'),
(2755, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:20.330405'),
(2756, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:20.638396'),
(2757, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:20.918291'),
(2758, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:21.221021'),
(2759, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:21.515969'),
(2760, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:21.816810'),
(2761, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:22.114730'),
(2762, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:22.416688'),
(2763, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:22.858238'),
(2764, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:23.284904'),
(2765, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:23.530347'),
(2766, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:23.775490'),
(2767, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:24.281994'),
(2768, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:24.534835'),
(2769, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:24.793792'),
(2770, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:25.083326'),
(2771, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:25.355434'),
(2772, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:25.620027'),
(2773, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:25.884118'),
(2774, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:26.164320'),
(2775, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:26.430616'),
(2776, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:26.699592'),
(2777, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:26.972489'),
(2778, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:27.257057'),
(2779, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:27.547319'),
(2780, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:27.842692'),
(2781, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:28.130635'),
(2782, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:28.430394'),
(2783, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:28.726331'),
(2784, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:29.023767'),
(2785, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:29.325282'),
(2786, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:29.626440'),
(2787, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:29.925406'),
(2788, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:30.225754'),
(2789, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:30.530917'),
(2790, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:30.825922'),
(2791, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:31.127839'),
(2792, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:31.422892'),
(2793, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:31.725963'),
(2794, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:32.024730'),
(2795, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:32.325118'),
(2796, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:32.624288'),
(2797, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:32.923710'),
(2798, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:33.227937'),
(2799, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:33.531929'),
(2800, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:33.823609'),
(2801, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:34.132563'),
(2802, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:34.423983'),
(2803, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:34.729871'),
(2804, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:35.022166'),
(2805, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:35.325467'),
(2806, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:35.628436'),
(2807, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:35.941862'),
(2808, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:36.288964'),
(2809, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:36.614304'),
(2810, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:36.886907'),
(2811, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:37.169739'),
(2812, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:37.453494'),
(2813, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:37.752724'),
(2814, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:38.038122'),
(2815, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:38.333484'),
(2816, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:38.633935'),
(2817, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:38.931323'),
(2818, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:39.233397'),
(2819, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:39.531168'),
(2820, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:39.838387'),
(2821, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:40.136255'),
(2822, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:40.444906'),
(2823, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:40.736988'),
(2824, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:41.034374'),
(2825, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:41.337578'),
(2826, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:41.635549'),
(2827, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:41.936909'),
(2828, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:42.238924'),
(2829, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:02:42.542610'),
(2830, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:05:12.596367'),
(2831, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:09:17.176889'),
(2832, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:09:30.991958'),
(2833, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:11.327690'),
(2834, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:27.689125'),
(2835, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:28.643901'),
(2836, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:29.654114'),
(2837, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:30.640537'),
(2838, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:31.638646'),
(2839, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:32.638219'),
(2840, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:33.637381'),
(2841, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:34.640159'),
(2842, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:35.646748'),
(2843, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:36.696934'),
(2844, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:44.861430'),
(2845, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:45.103755'),
(2846, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:45.345592'),
(2847, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:45.599839'),
(2848, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:45.846429'),
(2849, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:46.098899'),
(2850, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:46.349903'),
(2851, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:46.607489'),
(2852, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:46.866042'),
(2853, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:47.121230'),
(2854, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:47.366050'),
(2855, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:47.618680'),
(2856, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:47.863308'),
(2857, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:48.109490'),
(2858, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:48.352086'),
(2859, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:48.605633'),
(2860, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:48.848951'),
(2861, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:49.093200'),
(2862, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:49.337841'),
(2863, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:49.580387'),
(2864, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:49.828415'),
(2865, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:50.084555'),
(2866, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:50.325132'),
(2867, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:50.572751'),
(2868, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:50.816828'),
(2869, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:51.059414'),
(2870, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:51.301780'),
(2871, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:51.545927'),
(2872, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:51.791607'),
(2873, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:52.035927'),
(2874, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:52.278152'),
(2875, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:52.521668'),
(2876, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:52.768017'),
(2877, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:53.013776'),
(2878, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:53.258833');
INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(2879, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:53.500340'),
(2880, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:53.739886'),
(2881, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:53.984687'),
(2882, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:54.230010'),
(2883, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:54.479765'),
(2884, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:54.721144'),
(2885, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:54.963908'),
(2886, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:55.203447'),
(2887, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:55.440653'),
(2888, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:55.682214'),
(2889, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:55.925768'),
(2890, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:56.180303'),
(2891, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:56.455422'),
(2892, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:56.808135'),
(2893, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:11:57.141829'),
(2894, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:04.541587'),
(2895, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:04.821222'),
(2896, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:05.092610'),
(2897, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:05.405453'),
(2898, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:05.681875'),
(2899, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:05.923383'),
(2900, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:06.166054'),
(2901, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:06.417228'),
(2902, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:06.658686'),
(2903, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:06.899718'),
(2904, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:07.140479'),
(2905, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:07.382902'),
(2906, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:07.625664'),
(2907, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:07.874576'),
(2908, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:08.114565'),
(2909, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:08.360159'),
(2910, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:08.608611'),
(2911, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:08.857274'),
(2912, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:09.119304'),
(2913, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:09.384339'),
(2914, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:09.648886'),
(2915, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:09.911664'),
(2916, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:10.190382'),
(2917, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:10.449796'),
(2918, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:10.711038'),
(2919, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:10.970616'),
(2920, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:11.240273'),
(2921, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:11.504387'),
(2922, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:11.765205'),
(2923, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:12.032544'),
(2924, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:12.307761'),
(2925, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:12.566414'),
(2926, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:12.828652'),
(2927, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:13.099705'),
(2928, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:13.363219'),
(2929, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:13.626101'),
(2930, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:13.932534'),
(2931, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:14.217027'),
(2932, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:14.582174'),
(2933, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:14.954747'),
(2934, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:15.221492'),
(2935, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:15.488225'),
(2936, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:15.782187'),
(2937, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:16.073276'),
(2938, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:16.372981'),
(2939, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:16.817135'),
(2940, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:17.190939'),
(2941, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:17.536086'),
(2942, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:27.026032'),
(2943, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:27.288077'),
(2944, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:27.578678'),
(2945, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:27.884795'),
(2946, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:28.190437'),
(2947, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:28.471836'),
(2948, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:28.772033'),
(2949, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:29.071824'),
(2950, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:29.371888'),
(2951, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:29.668364'),
(2952, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:29.972745'),
(2953, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:30.272919'),
(2954, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:30.574798'),
(2955, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:30.870678'),
(2956, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:31.172990'),
(2957, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:31.473027'),
(2958, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:31.773597'),
(2959, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:32.071772'),
(2960, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:32.372890'),
(2961, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:32.677549'),
(2962, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:32.971885'),
(2963, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:33.271691'),
(2964, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:33.573409'),
(2965, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:33.872581'),
(2966, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:34.178463'),
(2967, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:34.484485'),
(2968, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:34.805882'),
(2969, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:35.130384'),
(2970, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:35.406292'),
(2971, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:35.704996'),
(2972, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:35.995191'),
(2973, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:36.283237'),
(2974, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:36.626801'),
(2975, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:36.927410'),
(2976, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:37.183547'),
(2977, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:37.527655'),
(2978, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:37.788055'),
(2979, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:38.078798'),
(2980, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:38.378503'),
(2981, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:38.675911'),
(2982, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:38.977223'),
(2983, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:39.270383'),
(2984, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:39.571603'),
(2985, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:39.871740'),
(2986, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:40.173810'),
(2987, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:40.475065'),
(2988, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:40.775608'),
(2989, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:41.071776'),
(2990, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:41.372238'),
(2991, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:41.671488'),
(2992, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:41.979666'),
(2993, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:42.271413'),
(2994, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:42.592086'),
(2995, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:42.871943'),
(2996, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:43.187978'),
(2997, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:43.488975'),
(2998, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:43.773982'),
(2999, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:44.072645'),
(3000, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:44.371760'),
(3001, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:44.673917'),
(3002, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:45.001005'),
(3003, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:45.276822'),
(3004, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:45.573534'),
(3005, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:45.870578'),
(3006, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:46.176066'),
(3007, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:46.471214'),
(3008, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:46.773524'),
(3009, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:47.081485'),
(3010, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:47.373284'),
(3011, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:47.675244'),
(3012, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:47.972003'),
(3013, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:48.274411'),
(3014, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:48.571927'),
(3015, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:48.872614'),
(3016, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:49.174290'),
(3017, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:49.472057'),
(3018, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:49.772989'),
(3019, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:50.070039'),
(3020, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:50.380400'),
(3021, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:50.684884'),
(3022, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:50.983606'),
(3023, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:51.285665'),
(3024, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:51.572478'),
(3025, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:51.878953'),
(3026, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:52.181525'),
(3027, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:52.487125'),
(3028, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:52.783914'),
(3029, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:53.073458'),
(3030, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:53.381460'),
(3031, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:53.686736'),
(3032, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:53.985205'),
(3033, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:54.283685'),
(3034, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:54.580079'),
(3035, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:54.879998'),
(3036, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:55.192638'),
(3037, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:55.471340'),
(3038, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:55.771802'),
(3039, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:56.071533'),
(3040, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:56.374238'),
(3041, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:12:56.675256'),
(3042, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:17:25.669865'),
(3043, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:21:25.587192'),
(3044, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:25:27.186849'),
(3045, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:27.878942'),
(3046, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:45.356083'),
(3047, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:46.357008'),
(3048, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:47.346649'),
(3049, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:48.346675'),
(3050, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:49.344950'),
(3051, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:50.346287'),
(3052, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:51.379955'),
(3053, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:52.346736'),
(3054, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:53.345771'),
(3055, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:26:54.347269'),
(3056, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:02.494385'),
(3057, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:02.954712'),
(3058, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:03.221002'),
(3059, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:03.490062'),
(3060, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:03.748446'),
(3061, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:04.001143'),
(3062, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:04.274726'),
(3063, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:04.533442'),
(3064, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:04.785181'),
(3065, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:05.036328'),
(3066, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:05.293436'),
(3067, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:05.543810'),
(3068, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:05.792923'),
(3069, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:06.040226'),
(3070, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:06.293394'),
(3071, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:06.542172'),
(3072, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:06.788939'),
(3073, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:07.055270'),
(3074, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:07.312954'),
(3075, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:07.571001'),
(3076, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:07.829808'),
(3077, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:08.095519'),
(3078, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:08.346125'),
(3079, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:08.596582'),
(3080, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:08.843156'),
(3081, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:09.103737'),
(3082, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:09.357473'),
(3083, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:09.625954'),
(3084, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:09.882202'),
(3085, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:10.128363'),
(3086, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:10.380820'),
(3087, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:10.627797'),
(3088, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:10.895430'),
(3089, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:11.156213'),
(3090, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:11.416509'),
(3091, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:11.679173'),
(3092, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:11.928429'),
(3093, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:12.174194'),
(3094, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:12.430693'),
(3095, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:12.681281'),
(3096, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:13.004387'),
(3097, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:13.278889'),
(3098, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:13.539853'),
(3099, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:13.789657'),
(3100, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:14.042766'),
(3101, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:14.318704'),
(3102, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:14.645740'),
(3103, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:15.016258'),
(3104, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:22.654594'),
(3105, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:22.904396'),
(3106, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:23.165916'),
(3107, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:23.429941'),
(3108, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:23.685022'),
(3109, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:23.938110'),
(3110, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:24.186892'),
(3111, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:24.432703'),
(3112, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:24.680003'),
(3113, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:24.927991'),
(3114, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:25.178659'),
(3115, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:25.423848'),
(3116, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:25.679644'),
(3117, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:25.925301'),
(3118, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:26.172698'),
(3119, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:26.453748'),
(3120, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:26.711427'),
(3121, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:26.998175'),
(3122, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:27.272099'),
(3123, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:27.540407'),
(3124, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:27.809324'),
(3125, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:28.107939'),
(3126, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:28.380314'),
(3127, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:28.681402'),
(3128, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:28.975432'),
(3129, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:29.274931'),
(3130, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:29.542869'),
(3131, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:29.802921'),
(3132, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:30.082120'),
(3133, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:30.352715'),
(3134, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:30.609222'),
(3135, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:30.864085'),
(3136, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:31.139164'),
(3137, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:31.431132'),
(3138, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:31.717197'),
(3139, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:31.987270'),
(3140, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:32.265098'),
(3141, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:32.527122'),
(3142, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:32.798046'),
(3143, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:33.065535'),
(3144, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:33.326178'),
(3145, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:33.596774'),
(3146, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:33.874987'),
(3147, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:34.141423'),
(3148, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:34.409305'),
(3149, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:34.670706'),
(3150, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:34.937532'),
(3151, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:35.268976'),
(3152, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:35.646603'),
(3153, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:48.854853'),
(3154, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:49.160891'),
(3155, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:49.444551'),
(3156, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:49.716272'),
(3157, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:49.980342'),
(3158, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:50.288107'),
(3159, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:50.582449'),
(3160, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:50.887374'),
(3161, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:51.203488'),
(3162, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:51.495945'),
(3163, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:51.799816'),
(3164, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:52.107481'),
(3165, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:52.367557'),
(3166, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:52.667587'),
(3167, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:52.968894'),
(3168, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:53.256717'),
(3169, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:53.555188'),
(3170, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:53.855652'),
(3171, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:54.224871'),
(3172, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:54.543174'),
(3173, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:54.804200'),
(3174, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:55.070819'),
(3175, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:55.395115'),
(3176, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:55.695182'),
(3177, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:55.957168'),
(3178, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:56.246346'),
(3179, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:56.548351'),
(3180, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:56.849149'),
(3181, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:57.150424'),
(3182, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:57.452805'),
(3183, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:57.750613'),
(3184, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:58.054917'),
(3185, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:58.358290'),
(3186, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:58.652423'),
(3187, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:58.955693'),
(3188, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:59.247172'),
(3189, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:59.550148'),
(3190, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:27:59.848710'),
(3191, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:00.156526'),
(3192, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:00.456379'),
(3193, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:00.755441'),
(3194, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:01.048335'),
(3195, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:01.346316'),
(3196, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:01.649775'),
(3197, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:01.946057'),
(3198, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:02.248083'),
(3199, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:02.547940'),
(3200, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:02.846473'),
(3201, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:03.147435'),
(3202, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:03.446360'),
(3203, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:03.745800'),
(3204, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:04.046620'),
(3205, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:04.349075'),
(3206, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:04.651148'),
(3207, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:04.952429'),
(3208, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:05.259157'),
(3209, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:05.551426'),
(3210, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:05.852372'),
(3211, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:06.152082'),
(3212, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:06.451840'),
(3213, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:06.752396'),
(3214, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:07.054613'),
(3215, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:07.356362'),
(3216, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:07.656859'),
(3217, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:07.951283'),
(3218, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:08.258585'),
(3219, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:08.558571'),
(3220, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:08.854411'),
(3221, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:09.153135'),
(3222, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:09.455776'),
(3223, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:09.755915'),
(3224, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:10.050694'),
(3225, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:10.352843'),
(3226, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:10.651462'),
(3227, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:10.950952'),
(3228, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:11.273147'),
(3229, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:11.558942'),
(3230, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:11.851692'),
(3231, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:12.149830'),
(3232, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:12.451586'),
(3233, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:12.764566'),
(3234, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:13.051882'),
(3235, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:13.352232'),
(3236, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:13.680304'),
(3237, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:13.955020'),
(3238, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:14.254741'),
(3239, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:14.558076'),
(3240, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:14.854797'),
(3241, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:15.165224'),
(3242, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:15.466304'),
(3243, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:15.797412'),
(3244, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:16.095020'),
(3245, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:16.366982'),
(3246, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:16.650838'),
(3247, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:16.953182'),
(3248, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:17.249578'),
(3249, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:17.550191'),
(3250, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:17.850545'),
(3251, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:18.149660'),
(3252, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:28:18.451343'),
(3253, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:32:48.326764'),
(3254, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:36:34.052349'),
(3255, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:43:16.115858'),
(3256, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:44:01.486849'),
(3257, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 11:44:24.767533'),
(3258, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:23.811978'),
(3259, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:24.822475'),
(3260, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:25.814892'),
(3261, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:26.813468');
INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(3262, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:27.805806'),
(3263, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:28.807270'),
(3264, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:29.825370'),
(3265, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:30.820094'),
(3266, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:31.808901'),
(3267, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:32.806949'),
(3268, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:49.734471'),
(3269, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:49.981527'),
(3270, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:50.227835'),
(3271, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:50.483456'),
(3272, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:50.751190'),
(3273, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:51.009656'),
(3274, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:51.270180'),
(3275, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:51.541708'),
(3276, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:51.804235'),
(3277, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:52.071046'),
(3278, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:52.335823'),
(3279, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:52.598125'),
(3280, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:52.852791'),
(3281, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:53.134828'),
(3282, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:53.398837'),
(3283, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:53.655126'),
(3284, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:53.911106'),
(3285, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:54.171590'),
(3286, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:54.430993'),
(3287, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:54.698609'),
(3288, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:54.992450'),
(3289, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:55.266891'),
(3290, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:55.570032'),
(3291, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:55.877153'),
(3292, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:56.134694'),
(3293, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:56.387793'),
(3294, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:56.646459'),
(3295, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:56.908425'),
(3296, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:57.161486'),
(3297, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:57.422884'),
(3298, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:57.677997'),
(3299, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:57.935734'),
(3300, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:58.188512'),
(3301, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:58.448277'),
(3302, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:58.722191'),
(3303, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:58.973307'),
(3304, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:59.232988'),
(3305, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:59.497179'),
(3306, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:46:59.770546'),
(3307, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:00.045878'),
(3308, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:00.308828'),
(3309, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:00.572798'),
(3310, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:00.830270'),
(3311, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:01.085637'),
(3312, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:01.346224'),
(3313, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:01.611993'),
(3314, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:01.908983'),
(3315, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:14.302231'),
(3316, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:14.564231'),
(3317, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:14.862382'),
(3318, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:15.111285'),
(3319, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:15.354107'),
(3320, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:15.599473'),
(3321, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:15.850031'),
(3322, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:16.115511'),
(3323, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:16.409048'),
(3324, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:16.654897'),
(3325, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:16.899273'),
(3326, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:17.146644'),
(3327, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:17.391996'),
(3328, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:17.637089'),
(3329, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:17.887815'),
(3330, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:18.147123'),
(3331, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:18.415334'),
(3332, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:18.686538'),
(3333, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:18.952118'),
(3334, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:19.224833'),
(3335, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:19.494788'),
(3336, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:19.778138'),
(3337, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:20.045022'),
(3338, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:20.321583'),
(3339, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:20.608200'),
(3340, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:20.889883'),
(3341, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:21.177131'),
(3342, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:21.479560'),
(3343, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:21.780578'),
(3344, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:22.071284'),
(3345, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:22.348912'),
(3346, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:22.645579'),
(3347, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:22.951653'),
(3348, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:23.290241'),
(3349, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:23.599635'),
(3350, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:23.915015'),
(3351, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:24.210295'),
(3352, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:24.508125'),
(3353, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:24.830400'),
(3354, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:25.163358'),
(3355, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:25.483168'),
(3356, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:25.795651'),
(3357, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:26.097233'),
(3358, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:26.414248'),
(3359, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:35.801974'),
(3360, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:36.085447'),
(3361, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:36.374448'),
(3362, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:36.678254'),
(3363, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:36.981306'),
(3364, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:37.286327'),
(3365, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:37.607371'),
(3366, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:37.923792'),
(3367, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:38.199789'),
(3368, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:38.670814'),
(3369, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:38.933275'),
(3370, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:39.197693'),
(3371, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:39.475380'),
(3372, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:39.746082'),
(3373, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:40.021268'),
(3374, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:40.318422'),
(3375, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:40.609068'),
(3376, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:40.908677'),
(3377, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:41.216805'),
(3378, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:41.511563'),
(3379, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:41.811858'),
(3380, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:42.107539'),
(3381, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:42.400969'),
(3382, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:42.724805'),
(3383, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:43.030211'),
(3384, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:43.322535'),
(3385, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:43.654994'),
(3386, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:43.921581'),
(3387, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:44.211218'),
(3388, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:44.539843'),
(3389, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:44.842829'),
(3390, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:45.181342'),
(3391, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:45.471141'),
(3392, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:45.740114'),
(3393, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:46.013952'),
(3394, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:46.319334'),
(3395, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:46.616313'),
(3396, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:46.913885'),
(3397, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:47.215485'),
(3398, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:47.511672'),
(3399, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:47.813423'),
(3400, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:48.108198'),
(3401, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:48.405653'),
(3402, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:48.699394'),
(3403, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:49.009261'),
(3404, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:49.313877'),
(3405, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:49.607478'),
(3406, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:49.893287'),
(3407, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:50.199869'),
(3408, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:50.485606'),
(3409, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:50.796293'),
(3410, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:51.078155'),
(3411, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:51.379864'),
(3412, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:51.675513'),
(3413, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:51.970435'),
(3414, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:52.272919'),
(3415, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:52.577575'),
(3416, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:52.871791'),
(3417, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:53.171052'),
(3418, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:53.471105'),
(3419, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:53.771087'),
(3420, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:54.074082'),
(3421, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:54.370993'),
(3422, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:54.669863'),
(3423, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:54.971730'),
(3424, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:55.269801'),
(3425, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:55.569018'),
(3426, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:55.875833'),
(3427, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:56.172690'),
(3428, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:56.468665'),
(3429, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:56.770911'),
(3430, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:57.070893'),
(3431, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:57.370776'),
(3432, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:57.670759'),
(3433, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:57.974924'),
(3434, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:58.277908'),
(3435, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:58.579355'),
(3436, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:58.875704'),
(3437, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:59.173892'),
(3438, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:59.467241'),
(3439, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:47:59.770813'),
(3440, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:00.070440'),
(3441, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:00.371505'),
(3442, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:00.673341'),
(3443, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:00.972801'),
(3444, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:01.274738'),
(3445, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:01.572311'),
(3446, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:01.875232'),
(3447, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:02.170434'),
(3448, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:02.468746'),
(3449, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:02.772852'),
(3450, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:03.072466'),
(3451, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:03.376241'),
(3452, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:03.672475'),
(3453, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:03.971685'),
(3454, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:04.272515'),
(3455, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:04.570547'),
(3456, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:04.873044'),
(3457, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:05.169795'),
(3458, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:05.466973'),
(3459, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:38.516246'),
(3460, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:39.080182'),
(3461, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:39.678065'),
(3462, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:40.276115'),
(3463, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:40.874727'),
(3464, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:41.476379'),
(3465, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:42.077588'),
(3466, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:42.679483'),
(3467, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:43.275122'),
(3468, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:43.878389'),
(3469, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:44.478617'),
(3470, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:45.089537'),
(3471, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:45.694261'),
(3472, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:46.301265'),
(3473, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:46.893083'),
(3474, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:47.534559'),
(3475, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:48.108907'),
(3476, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:48.679128'),
(3477, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:49.325443'),
(3478, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:49.895397'),
(3479, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:50.476073'),
(3480, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:51.076803'),
(3481, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:51.672668'),
(3482, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:52.276545'),
(3483, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:52.880134'),
(3484, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:53.502541'),
(3485, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:54.075744'),
(3486, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:54.676842'),
(3487, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:55.275590'),
(3488, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:55.873870'),
(3489, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:56.477860'),
(3490, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:57.073673'),
(3491, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:57.679488'),
(3492, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:58.276744'),
(3493, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:58.872507'),
(3494, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:48:59.474437'),
(3495, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:00.105306'),
(3496, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:00.674543'),
(3497, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:01.322096'),
(3498, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:01.889851'),
(3499, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:02.525954'),
(3500, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:03.072367'),
(3501, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:03.674031'),
(3502, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:04.269943'),
(3503, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:04.872842'),
(3504, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:05.471837'),
(3505, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:06.072328'),
(3506, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:06.670743'),
(3507, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:07.272419'),
(3508, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:07.872616'),
(3509, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:18.509204'),
(3510, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:19.094540'),
(3511, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:19.696476'),
(3512, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:20.292814'),
(3513, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:20.893480'),
(3514, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:21.497070'),
(3515, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:22.095691'),
(3516, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:22.695892'),
(3517, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:23.324882'),
(3518, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:23.930321'),
(3519, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:24.505969'),
(3520, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:25.141399'),
(3521, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:25.699473'),
(3522, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:26.296113'),
(3523, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:26.895839'),
(3524, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:27.499469'),
(3525, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:28.094445'),
(3526, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:28.698861'),
(3527, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:29.294343'),
(3528, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:29.894872'),
(3529, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:30.496019'),
(3530, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:31.098524'),
(3531, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:31.694910'),
(3532, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:32.294780'),
(3533, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:32.893468'),
(3534, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:33.492905'),
(3535, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:34.095802'),
(3536, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:34.695848'),
(3537, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:35.301603'),
(3538, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:35.892848'),
(3539, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:36.495051'),
(3540, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:37.123122'),
(3541, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:37.702206'),
(3542, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:38.295281'),
(3543, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:38.893936'),
(3544, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:39.502989'),
(3545, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:40.098116'),
(3546, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:40.700054'),
(3547, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:41.298869'),
(3548, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:41.902151'),
(3549, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:42.495511'),
(3550, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:43.095521'),
(3551, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:43.696673'),
(3552, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:44.295115'),
(3553, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:44.990130'),
(3554, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:45.529602'),
(3555, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:46.165648'),
(3556, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:46.694813'),
(3557, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:47.305769'),
(3558, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:47.897744'),
(3559, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:48.496361'),
(3560, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:49.097383'),
(3561, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:49.696896'),
(3562, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:50.296815'),
(3563, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:50.897919'),
(3564, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:51.499491'),
(3565, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:52.095013'),
(3566, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:52.693027'),
(3567, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:53.297137'),
(3568, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:53.893649'),
(3569, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:54.494456'),
(3570, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:55.099057'),
(3571, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:55.695106'),
(3572, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:56.293709'),
(3573, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:56.895064'),
(3574, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:57.496482'),
(3575, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:58.099456'),
(3576, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:58.694950'),
(3577, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:59.295611'),
(3578, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:49:59.899362'),
(3579, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:00.493046'),
(3580, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:01.089038'),
(3581, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:01.693111'),
(3582, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:02.292973'),
(3583, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:02.915029'),
(3584, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:03.492434'),
(3585, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:04.093367'),
(3586, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:04.691059'),
(3587, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:05.297998'),
(3588, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:05.891347'),
(3589, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:06.490750'),
(3590, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:07.094692'),
(3591, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:07.691925'),
(3592, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:08.295640'),
(3593, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:08.895786'),
(3594, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:09.494666'),
(3595, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:10.091485'),
(3596, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:10.693373'),
(3597, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:11.292618'),
(3598, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:11.892854'),
(3599, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:12.500716'),
(3600, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:13.090935'),
(3601, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:13.692094'),
(3602, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:14.291824'),
(3603, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:14.891921'),
(3604, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:15.493840'),
(3605, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:16.101685'),
(3606, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:16.691473'),
(3607, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:17.293647'),
(3608, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 12:50:17.894081'),
(3609, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-26 14:27:38.474942'),
(3610, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:39.836732'),
(3611, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:40.173775'),
(3612, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:40.508051'),
(3613, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:40.825664'),
(3614, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:41.123521'),
(3615, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:41.434687'),
(3616, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:41.784514'),
(3617, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:42.145793'),
(3618, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:42.521100'),
(3619, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:44.422045'),
(3620, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:44.673125'),
(3621, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:44.928038'),
(3622, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:45.214032'),
(3623, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:45.510435'),
(3624, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:45.832841'),
(3625, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:46.268142'),
(3626, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:46.685192'),
(3627, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:47.059981'),
(3628, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:49.473850'),
(3629, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:49.755654'),
(3630, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:50.005041'),
(3631, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:50.257356'),
(3632, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:50.514980'),
(3633, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:50.789474'),
(3634, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:51.118205'),
(3635, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:51.514045'),
(3636, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:51.883819'),
(3637, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:54.461523'),
(3638, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:54.771205'),
(3639, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:55.071373'),
(3640, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:55.419300'),
(3641, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:55.715057'),
(3642, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:55.983030'),
(3643, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:56.323514'),
(3644, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:56.752408');
INSERT INTO `lichsudangnhapnv` (`Id`, `NhanVienId`, `Email`, `DiaChiIP`, `UserAgent`, `ThanhCong`, `LyDoThatBai`, `ThoiGian`) VALUES
(3645, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:57.224174'),
(3646, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:59.409126'),
(3647, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:59.660118'),
(3648, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:30:59.908857'),
(3649, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:00.174412'),
(3650, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:00.429738'),
(3651, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:00.713314'),
(3652, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:00.994796'),
(3653, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:01.334052'),
(3654, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:01.631875'),
(3655, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:04.497173'),
(3656, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:04.838003'),
(3657, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:05.226075'),
(3658, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:05.879957'),
(3659, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:06.142263'),
(3660, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:06.385305'),
(3661, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:06.660270'),
(3662, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:06.934939'),
(3663, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-26 14:31:07.214486'),
(3664, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-27 13:09:04.705691'),
(3665, NULL, '${milkshop_email}', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 0, 'Email không tồn tại', '2026-11-27 13:10:16.177217'),
(3666, NULL, '${milkshop_email}', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 0, 'Email không tồn tại', '2026-11-27 13:10:55.383821'),
(3667, 1, 'admin@milkshop.local', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 1, NULL, '2026-11-27 15:31:41.218733'),
(3668, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:27:32.025392'),
(3669, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:27:47.203595'),
(3670, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:21.662275'),
(3671, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:21.995235'),
(3672, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:22.411026'),
(3673, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:22.886602'),
(3674, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:23.433608'),
(3675, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:23.785591'),
(3676, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:24.136063'),
(3677, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:24.487972'),
(3678, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:24.800552'),
(3679, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:25.071310'),
(3680, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:25.389869'),
(3681, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:25.670220'),
(3682, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:26.023465'),
(3683, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:26.588032'),
(3684, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:26.876275'),
(3685, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:27.268221'),
(3686, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:27.659949'),
(3687, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:27.975395'),
(3688, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:28.282825'),
(3689, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:28.634362'),
(3690, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:29.129362'),
(3691, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:29.445805'),
(3692, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:30.081070'),
(3693, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:30.389777'),
(3694, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:30.718439'),
(3695, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:31.026290'),
(3696, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:31.382953'),
(3697, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:31.654734'),
(3698, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:31.923239'),
(3699, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:32.175288'),
(3700, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:32.430541'),
(3701, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:32.682078'),
(3702, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:33.030818'),
(3703, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:33.386262'),
(3704, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:33.632462'),
(3705, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:33.882003'),
(3706, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:30:34.153654'),
(3707, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:57.149437'),
(3708, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:57.394506'),
(3709, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:57.640535'),
(3710, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:57.893293'),
(3711, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:58.147398'),
(3712, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:58.390459'),
(3713, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:58.658208'),
(3714, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:58.918453'),
(3715, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:59.182519'),
(3716, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:59.444413'),
(3717, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:59.700005'),
(3718, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:35:59.958171'),
(3719, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:00.216917'),
(3720, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:00.466371'),
(3721, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:00.719690'),
(3722, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:00.971353'),
(3723, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:01.220121'),
(3724, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:01.486133'),
(3725, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:01.846164'),
(3726, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:02.103390'),
(3727, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:02.352511'),
(3728, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:02.612156'),
(3729, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:02.875744'),
(3730, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:03.138352'),
(3731, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:03.392763'),
(3732, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:03.642919'),
(3733, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:03.900113'),
(3734, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:04.159159'),
(3735, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:04.406041'),
(3736, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:04.664971'),
(3737, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:04.923974'),
(3738, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:05.189588'),
(3739, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:05.440020'),
(3740, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:05.718681'),
(3741, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:05.962425'),
(3742, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:06.213596'),
(3743, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:06.458930'),
(3744, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:06.715262'),
(3745, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:06.953502'),
(3746, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:07.206392'),
(3747, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:07.462861'),
(3748, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:07.700814'),
(3749, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:07.938979'),
(3750, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:08.175999'),
(3751, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:08.415914'),
(3752, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:08.660089'),
(3753, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:08.900922'),
(3754, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:09.137842'),
(3755, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:09.376302'),
(3756, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:36:09.615011'),
(3757, 1, 'admin@milkshop.local', '127.0.0.1', 'Apache-HttpClient/4.5.14 (Java/21.0.13.1)', 1, NULL, '2026-11-27 16:37:47.832751');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lichsudiem`
--

CREATE TABLE `lichsudiem` (
  `Id` int(11) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `LoaiGiaoDich` varchar(20) NOT NULL,
  `SoDiem` int(11) NOT NULL,
  `SoDuSauGiaoDich` int(11) NOT NULL,
  `DonHangId` int(11) DEFAULT NULL,
  `MoTa` varchar(500) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lichsuthanhtoan`
--

CREATE TABLE `lichsuthanhtoan` (
  `Id` int(11) NOT NULL,
  `DonHangId` int(11) NOT NULL,
  `PhuongThuc` varchar(30) NOT NULL,
  `SoTien` decimal(18,0) NOT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'pending',
  `MaGiaoDich` varchar(100) DEFAULT NULL,
  `GhiChu` varchar(300) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `lichsuthanhtoan`
--

INSERT INTO `lichsuthanhtoan` (`Id`, `DonHangId`, `PhuongThuc`, `SoTien`, `TrangThai`, `MaGiaoDich`, `GhiChu`, `NgayTao`) VALUES
(1, 1, 'cash', 25000, 'paid', NULL, 'Thanh toán xác nhận tại quầy', '2026-11-25 14:10:36.644000'),
(2, 2, 'bank', 20000, 'paid', NULL, 'Thanh toán xác nhận tại quầy', '2026-11-25 14:10:46.822000'),
(3, 3, 'cash', 25000, 'paid', NULL, 'Thanh toán xác nhận tại quầy', '2026-11-25 14:21:30.212000'),
(4, 4, 'cash', 25000, 'paid', NULL, 'Thanh toán xác nhận tại quầy', '2026-11-25 14:22:30.449000'),
(5, 17, 'cash', 40000, 'paid', NULL, 'Thanh toán xác nhận tại quầy', '2026-11-26 03:38:39.116000'),
(6, 18, 'bank', 35000, 'paid', NULL, 'Thanh toán xác nhận tại quầy', '2026-11-26 03:38:39.154000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lichsutrangthaivanchuyen`
--

CREATE TABLE `lichsutrangthaivanchuyen` (
  `Id` int(11) NOT NULL,
  `DonHangId` int(11) NOT NULL,
  `TrangThai` varchar(50) NOT NULL,
  `MoTa` varchar(500) DEFAULT NULL,
  `ViTri` varchar(200) DEFAULT NULL,
  `ThoiGian` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `loginactivity`
--

CREATE TABLE `loginactivity` (
  `Id` int(11) NOT NULL,
  `UserId` int(11) DEFAULT NULL,
  `Email` varchar(255) NOT NULL,
  `Provider` varchar(20) NOT NULL DEFAULT 'local',
  `Ip` varchar(50) DEFAULT NULL,
  `UserAgent` varchar(500) DEFAULT NULL,
  `DeviceType` varchar(30) DEFAULT NULL,
  `Browser` varchar(50) DEFAULT NULL,
  `Os` varchar(50) DEFAULT NULL,
  `Country` varchar(50) DEFAULT NULL,
  `Success` tinyint(1) NOT NULL,
  `FailReason` varchar(200) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lohang`
--

CREATE TABLE `lohang` (
  `Id` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `ChiTietPhieuNhapId` int(11) NOT NULL,
  `MaLo` varchar(80) NOT NULL,
  `NgaySanXuat` date NOT NULL,
  `HanSuDung` date NOT NULL,
  `SoLuongNhap` int(11) NOT NULL,
  `SoLuongCon` int(11) NOT NULL,
  `GiaNhap` decimal(18,0) NOT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'active',
  `LyDoHuy` varchar(300) DEFAULT NULL,
  `NguoiHuy` varchar(100) DEFAULT NULL,
  `NgayHuy` datetime(6) DEFAULT NULL,
  `SoLuongHuy` int(11) DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `lohang`
--

INSERT INTO `lohang` (`Id`, `SanPhamId`, `ChiTietPhieuNhapId`, `MaLo`, `NgaySanXuat`, `HanSuDung`, `SoLuongNhap`, `SoLuongCon`, `GiaNhap`, `TrangThai`, `LyDoHuy`, `NguoiHuy`, `NgayHuy`, `SoLuongHuy`) VALUES
(1, 17, 1, 'QA-PNK-C5FA2142-L1', '2026-11-24', '2027-01-24', 3, 0, 10000, 'cancelled', NULL, NULL, NULL, NULL),
(2, 17, 2, 'QA-PNK-C5FA2142-L2', '2026-11-24', '2027-02-23', 2, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(3, 19, 3, 'QA-PNK-3DF9AA71-L1', '2026-11-23', '2027-01-24', 1, 0, 10000, 'cancelled', NULL, NULL, NULL, NULL),
(4, 20, 4, 'QA-TK-9A4DB654-5-LO', '2026-11-23', '2026-11-29', 4, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(5, 21, 5, 'QA-TK-1D2F134F-9-LO', '2026-11-23', '2026-11-29', 4, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(6, 22, 6, 'QA-LH-A9168E03-HUY-PHIEU', '2026-11-22', '2026-11-28', 4, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(7, 23, 7, 'QA-LH-318C50B7-CAN-HAN', '2026-11-22', '2026-11-30', 3, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(8, 24, 8, 'QA-LH-D7E87676-CAN-HAN', '2026-11-22', '2026-11-30', 3, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(9, 25, 9, 'QA-LH-B841AB20-HUY-PHIEU', '2026-11-22', '2026-11-28', 4, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(10, 26, 10, 'QA-CB-68994A39-CAN-HAN', '2026-11-22', '2026-11-30', 3, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(11, 28, 11, 'QA-CB-154FCBD5-CAN-HAN', '2026-11-22', '2026-11-30', 3, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(12, 29, 12, 'QA-CB-B24A34C0-DU-TON', '2026-11-22', '2027-01-09', 25, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(13, 30, 13, 'QA-CB-6BCC5E69-CAN-HAN', '2026-11-22', '2026-11-30', 3, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(14, 31, 14, 'QA-CB-29A31CC0-DU-TON', '2026-11-22', '2027-01-09', 25, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(15, 32, 15, 'QA-POS-E52B69E7-POS', '2026-11-22', '2027-01-09', 3, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(16, 33, 16, 'QA-POS-EA87CB20-POS', '2026-11-22', '2027-01-09', 2, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(17, 34, 17, 'QA-POS-3C61C543-POS', '2026-11-22', '2027-01-09', 2, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(18, 35, 18, 'QA-POS-75AC998E-POS', '2026-11-22', '2027-01-09', 2, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(19, 36, 19, 'QA-POS-2E3CF290-POS', '2026-11-22', '2027-01-09', 1, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(20, 37, 20, 'QA-POS-1E797C35-POS', '2026-11-22', '2027-01-09', 1, 0, 12000, 'active', NULL, NULL, NULL, NULL),
(21, 38, 21, 'QA-POS-6AC3410B-POS', '2026-11-22', '2027-01-09', 1, 0, 12000, 'active', NULL, NULL, NULL, NULL),
(22, 39, 22, 'QA-POS-3BF8F9B5-POS', '2026-11-22', '2027-01-09', 1, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(23, 40, 23, 'QA-POS-D8D29A9D-POS', '2026-11-22', '2027-01-09', 1, 0, 12000, 'active', NULL, NULL, NULL, NULL),
(24, 41, 24, 'QA-POS-BE3DD4DA-POS', '2026-11-22', '2027-01-09', 1, 0, 12000, 'active', NULL, NULL, NULL, NULL),
(25, 46, 25, 'QA-PNK-6D482EA9-L1', '2026-11-24', '2027-01-24', 3, 0, 10000, 'cancelled', NULL, NULL, NULL, NULL),
(26, 46, 26, 'QA-PNK-6D482EA9-L2', '2026-11-24', '2027-02-23', 2, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(27, 47, 27, 'QA-PNK-07193FF7-L1', '2026-11-23', '2027-01-24', 1, 0, 10000, 'cancelled', NULL, NULL, NULL, NULL),
(28, 48, 28, 'QA-TK-8AE0B951-A-LO', '2026-11-23', '2026-11-29', 4, 0, 12000, 'cancelled', NULL, NULL, NULL, NULL),
(29, 51, 29, 'QA-PN-${__UUID()}', '2026-01-01', '2027-12-31', 2, 0, 10000, 'cancelled', NULL, NULL, NULL, NULL),
(30, 54, 30, 'QA-POS-${__UUID()}', '2026-01-01', '2027-12-31', 4, 4, 10000, 'active', NULL, NULL, NULL, NULL),
(31, 55, 31, 'QA-POS-${qa_pos_run}', '2026-01-01', '2027-12-31', 4, 4, 10000, 'active', NULL, NULL, NULL, NULL),
(32, 56, 32, 'QA-POS-20261126-A04', '2026-01-01', '2027-12-31', 4, 0, 10000, 'active', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lookbook`
--

CREATE TABLE `lookbook` (
  `Id` int(11) NOT NULL,
  `TieuDe` varchar(200) NOT NULL,
  `TieuDePhu` varchar(200) DEFAULT NULL,
  `MoTa` varchar(1000) DEFAULT NULL,
  `HinhAnh` varchar(500) NOT NULL,
  `LienKet` varchar(500) DEFAULT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'active',
  `ThuTu` int(11) NOT NULL DEFAULT 0,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `VideoUrl` varchar(500) DEFAULT NULL,
  `Season` varchar(50) DEFAULT NULL,
  `Style` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lookbookhotspot`
--

CREATE TABLE `lookbookhotspot` (
  `Id` int(11) NOT NULL,
  `LookbookId` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `ToaDoX` decimal(5,2) NOT NULL,
  `ToaDoY` decimal(5,2) NOT NULL,
  `GhiChu` varchar(255) DEFAULT NULL,
  `ThuTu` int(11) NOT NULL DEFAULT 0,
  `NgayTao` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `magiamgia`
--

CREATE TABLE `magiamgia` (
  `Id` int(11) NOT NULL,
  `MaCoupon` varchar(50) NOT NULL,
  `LoaiGiamGia` varchar(20) NOT NULL DEFAULT 'percent',
  `GiaTri` decimal(18,0) NOT NULL,
  `DonToiThieu` decimal(18,0) DEFAULT NULL,
  `GiamToiDa` decimal(18,0) DEFAULT NULL,
  `SoLuotDung` int(11) NOT NULL DEFAULT 0,
  `DaSuDung` int(11) NOT NULL DEFAULT 0,
  `NgayBatDau` datetime(6) NOT NULL,
  `NgayKetThuc` datetime(6) NOT NULL,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `MoTa` varchar(300) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `menudieuhuong`
--

CREATE TABLE `menudieuhuong` (
  `Id` int(11) NOT NULL,
  `TenMenu` varchar(100) NOT NULL,
  `LienKet` varchar(300) NOT NULL,
  `ViTri` varchar(30) NOT NULL DEFAULT 'header',
  `MenuChaId` int(11) DEFAULT NULL,
  `ThuTu` int(11) NOT NULL DEFAULT 0,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `BieuTuong` varchar(100) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nguoidung`
--

CREATE TABLE `nguoidung` (
  `Id` int(11) NOT NULL,
  `HoTen` varchar(100) NOT NULL,
  `Email` varchar(200) NOT NULL,
  `MatKhauHash` varchar(500) NOT NULL,
  `SoDienThoai` varchar(20) DEFAULT NULL,
  `AnhDaiDien` varchar(500) DEFAULT NULL,
  `VaiTro` varchar(20) NOT NULL DEFAULT 'user',
  `RefreshToken` varchar(500) DEFAULT NULL,
  `HanRefreshToken` datetime(6) DEFAULT NULL,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL,
  `TwoFactorEnabled` tinyint(1) NOT NULL DEFAULT 0,
  `TwoFactorSecret` varchar(100) DEFAULT NULL,
  `SoLanDangNhapSai` int(11) NOT NULL DEFAULT 0,
  `BiKhoaDenLuc` datetime(6) DEFAULT NULL,
  `EmailDaXacThuc` tinyint(1) NOT NULL DEFAULT 0,
  `SDTDaXacThuc` tinyint(1) NOT NULL DEFAULT 0,
  `NhaCungCap` varchar(20) DEFAULT NULL,
  `MaNhaCungCap` varchar(255) DEFAULT NULL,
  `DiemThuong` int(11) NOT NULL DEFAULT 0,
  `CapBac` varchar(20) NOT NULL DEFAULT 'Member',
  `TongChiTieu` decimal(18,0) NOT NULL DEFAULT 0,
  `NgaySinh` date DEFAULT NULL,
  `MaGioiThieu` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nguoidung`
--

INSERT INTO `nguoidung` (`Id`, `HoTen`, `Email`, `MatKhauHash`, `SoDienThoai`, `AnhDaiDien`, `VaiTro`, `RefreshToken`, `HanRefreshToken`, `TrangThai`, `NgayTao`, `NgayCapNhat`, `TwoFactorEnabled`, `TwoFactorSecret`, `SoLanDangNhapSai`, `BiKhoaDenLuc`, `EmailDaXacThuc`, `SDTDaXacThuc`, `NhaCungCap`, `MaNhaCungCap`, `DiemThuong`, `CapBac`, `TongChiTieu`, `NgaySinh`, `MaGioiThieu`) VALUES
(1, 'Khách lẻ', 'pos-guest@milkshop.invalid', 'DISABLED', NULL, NULL, 'pos_guest', NULL, NULL, 0, '2026-11-25 10:06:59.227493', NULL, 0, NULL, 0, NULL, 0, 0, NULL, NULL, 0, 'Member', 0, NULL, NULL),
(3, 'QA Nguyễn Văn An', 'qa-kh-an@example.invalid', 'QA_NO_LOGIN', '0900000001', NULL, 'user', NULL, NULL, 1, '2026-11-25 22:13:50.000000', NULL, 0, NULL, 0, NULL, 0, 0, NULL, NULL, 0, 'Member', 0, NULL, NULL),
(4, 'QA Trần Thị Bình', 'qa-kh-binh@example.invalid', 'QA_NO_LOGIN', '0900000002', NULL, 'user', NULL, NULL, 1, '2026-11-20 22:13:50.000000', NULL, 0, NULL, 0, NULL, 0, 0, NULL, NULL, 0, 'Member', 150000, NULL, NULL),
(5, 'QA Lê Văn Cường', 'qa-kh-cuong@example.invalid', 'QA_NO_LOGIN', '0900000003', NULL, 'user', NULL, NULL, 1, '2026-09-26 22:13:50.000000', NULL, 0, NULL, 0, NULL, 0, 0, NULL, NULL, 0, 'Member', 600000, NULL, NULL),
(6, 'QA Phạm Thị Dung', 'qa-kh-dung@example.invalid', 'QA_NO_LOGIN', '0900000004', NULL, 'user', NULL, NULL, 1, '2026-08-27 22:13:50.000000', NULL, 0, NULL, 0, NULL, 0, 0, NULL, NULL, 0, 'Member', 10000000, NULL, NULL),
(7, 'QA Hoàng Văn Em', 'qa-kh-em@example.invalid', 'QA_NO_LOGIN', '0900000005', NULL, 'user', NULL, NULL, 1, '2025-11-25 22:13:50.000000', NULL, 0, NULL, 0, NULL, 0, 0, NULL, NULL, 0, 'Member', 200000, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhacungcap`
--

CREATE TABLE `nhacungcap` (
  `Id` int(11) NOT NULL,
  `TenNhaCungCap` varchar(255) NOT NULL DEFAULT '',
  `MaNhaCungCap` varchar(50) DEFAULT NULL,
  `NguoiLienHe` varchar(100) DEFAULT NULL,
  `SoDienThoai` varchar(20) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `DiaChi` varchar(500) DEFAULT NULL,
  `MaSoThue` varchar(50) DEFAULT NULL,
  `GhiChu` varchar(500) DEFAULT NULL,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhacungcap`
--

INSERT INTO `nhacungcap` (`Id`, `TenNhaCungCap`, `MaNhaCungCap`, `NguoiLienHe`, `SoDienThoai`, `Email`, `DiaChi`, `MaSoThue`, `GhiChu`, `TrangThai`, `NgayTao`, `NgayCapNhat`) VALUES
(16, 'QA-PNK-C5FA2142 Supplier', 'QA-PNK-C5FA2142', NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-11-25 12:16:31.487000', '2026-11-25 12:16:41.182000'),
(17, 'QA-PNK-3DF9AA71 Supplier', 'QA-PNK-3DF9AA71', NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-11-25 12:18:09.475000', '2026-11-25 12:18:13.850000'),
(31, 'QA-PNK-6D482EA9 Supplier', 'QA-PNK-6D482EA9', NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-11-25 16:46:27.765000', '2026-11-25 16:46:35.766000'),
(32, 'QA-PNK-07193FF7 Supplier', 'QA-PNK-07193FF7', NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-11-25 16:46:42.342000', '2026-11-25 16:46:45.507000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhanvien`
--

CREATE TABLE `nhanvien` (
  `Id` int(11) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `MatKhauHash` varchar(500) NOT NULL,
  `HoTen` varchar(150) NOT NULL,
  `SoDienThoai` varchar(30) DEFAULT NULL,
  `AnhDaiDien` varchar(500) DEFAULT NULL,
  `VaiTroId` int(11) NOT NULL,
  `LaSuperAdmin` tinyint(1) NOT NULL DEFAULT 0,
  `NgaySinh` datetime(6) DEFAULT NULL,
  `GioiTinh` varchar(30) DEFAULT NULL,
  `DiaChi` varchar(500) DEFAULT NULL,
  `NgayVaoLam` datetime(6) DEFAULT NULL,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `LanDangNhapCuoi` datetime(6) DEFAULT NULL,
  `SoLanDangNhapSai` int(11) NOT NULL DEFAULT 0,
  `BiKhoa` tinyint(1) NOT NULL DEFAULT 0,
  `GhiChu` varchar(1000) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhanvien`
--

INSERT INTO `nhanvien` (`Id`, `Email`, `MatKhauHash`, `HoTen`, `SoDienThoai`, `AnhDaiDien`, `VaiTroId`, `LaSuperAdmin`, `NgaySinh`, `GioiTinh`, `DiaChi`, `NgayVaoLam`, `TrangThai`, `LanDangNhapCuoi`, `SoLanDangNhapSai`, `BiKhoa`, `GhiChu`, `NgayTao`, `NgayCapNhat`) VALUES
(1, 'admin@milkshop.local', '$2b$11$xdo6Kp9U2b4lgnGkXlSur.23Yv8xu.YfG6fqY74yD4PgcEGEEOFPC', 'Quản trị MilkShop', NULL, NULL, 1, 1, NULL, NULL, NULL, NULL, 1, '2026-11-27 09:37:47.826000', 0, 0, NULL, '2026-11-25 09:22:51.745583', '2026-11-27 09:37:47.826000'),
(2, 'qa-nv-5f56d083@example.invalid', '$2b$11$ZwfdrRpyKrrMWM4FIAFXAeMvt5i/lAke8oi9n0lQlKn6A0PM/9GoK', 'QA qa-nv-5f56d083', NULL, NULL, 2, 0, NULL, NULL, NULL, '2026-11-25 15:36:42.017000', 0, NULL, 0, 0, NULL, '2026-11-25 15:36:42.017000', NULL),
(3, 'qa-jmeter-nv-20261126-a01@milkshop.invalid', '$2b$11$tl8zurizaVhQIBqvpzeCgeS6628jGIouDFEIKOS9jQC4AguQrB0uy', 'QA JMeter NV A01 Updated', NULL, NULL, 3, 0, NULL, NULL, NULL, NULL, 0, NULL, 0, 0, 'QA update', '2026-11-26 04:17:26.428000', '2026-11-26 04:17:27.173000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhatkyhoatdong`
--

CREATE TABLE `nhatkyhoatdong` (
  `Id` int(11) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `HanhDong` varchar(50) NOT NULL,
  `DoiTuong` varchar(50) NOT NULL,
  `DoiTuongId` int(11) DEFAULT NULL,
  `ChiTiet` varchar(500) DEFAULT NULL,
  `DiaChiIP` varchar(50) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `otpcode`
--

CREATE TABLE `otpcode` (
  `Id` int(11) NOT NULL,
  `Identifier` varchar(255) NOT NULL,
  `Channel` varchar(20) NOT NULL,
  `Purpose` varchar(30) NOT NULL,
  `Code` varchar(10) NOT NULL,
  `ExpiresAt` datetime(6) NOT NULL,
  `VerifiedAt` datetime(6) DEFAULT NULL,
  `AttemptCount` int(11) NOT NULL DEFAULT 0,
  `CreatedAt` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `passwordresettoken`
--

CREATE TABLE `passwordresettoken` (
  `Id` int(11) NOT NULL,
  `UserId` int(11) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Token` varchar(200) NOT NULL,
  `ExpiresAt` datetime(6) NOT NULL,
  `UsedAt` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `pendingregistration`
--

CREATE TABLE `pendingregistration` (
  `Id` int(11) NOT NULL,
  `HoTen` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `SoDienThoai` varchar(50) DEFAULT NULL,
  `MatKhauHash` varchar(255) NOT NULL,
  `TokenHash` char(64) NOT NULL,
  `ExpiresAt` datetime(6) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `UpdatedAt` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phanboloban`
--

CREATE TABLE `phanboloban` (
  `Id` int(11) NOT NULL,
  `ChiTietDonHangId` int(11) NOT NULL,
  `LoHangId` int(11) NOT NULL,
  `SoLuong` int(11) NOT NULL,
  `GiaNhap` decimal(18,0) NOT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `phanboloban`
--

INSERT INTO `phanboloban` (`Id`, `ChiTietDonHangId`, `LoHangId`, `SoLuong`, `GiaNhap`) VALUES
(1, 1, 20, 1, 12000),
(2, 2, 21, 1, 12000),
(3, 3, 23, 1, 12000),
(4, 4, 24, 1, 12000),
(5, 17, 32, 2, 10000),
(6, 18, 32, 2, 10000);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phienxemsanpham`
--

CREATE TABLE `phienxemsanpham` (
  `Id` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `SessionId` varchar(100) NOT NULL,
  `Ip` varchar(50) DEFAULT NULL,
  `LastSeenAt` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phieunhap`
--

CREATE TABLE `phieunhap` (
  `Id` int(11) NOT NULL,
  `MaPhieu` varchar(50) NOT NULL DEFAULT '',
  `NhaCungCapId` int(11) DEFAULT NULL,
  `TenNhaCungCap` varchar(255) DEFAULT NULL,
  `NgayNhap` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NguoiNhap` varchar(100) DEFAULT NULL,
  `TongGiaTri` decimal(18,0) NOT NULL DEFAULT 0,
  `GhiChu` varchar(1000) DEFAULT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'done',
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phieunhap`
--

INSERT INTO `phieunhap` (`Id`, `MaPhieu`, `NhaCungCapId`, `TenNhaCungCap`, `NgayNhap`, `NguoiNhap`, `TongGiaTri`, `GhiChu`, `TrangThai`, `NgayTao`, `NgayCapNhat`) VALUES
(1, 'NHAP-20261125-001', 16, 'QA-PNK-C5FA2142 Supplier', '2026-11-24 17:00:00.000000', 'Quản trị MilkShop', 54000, 'QA-PNK-C5FA2142 QA\n[Đã hủy] QA rollback QA-PNK-C5FA2142', 'cancelled', '2026-11-25 12:16:35.978000', '2026-11-25 12:16:39.806000'),
(2, 'NHAP-20261125-002', 17, 'QA-PNK-3DF9AA71 Supplier', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 10000, 'QA-PNK-3DF9AA71 QA\n[Đã hủy] QA rollback QA-PNK-3DF9AA71', 'cancelled', '2026-11-25 12:18:09.608000', '2026-11-25 12:18:12.121000'),
(3, 'NHAP-20261125-003', NULL, 'QA-TK-9A4DB654-5 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 48000, 'QA-TK-9A4DB654-5\n[Đã hủy] QA rollback QA-TK-9A4DB654-5', 'cancelled', '2026-11-25 12:35:10.152000', '2026-11-25 12:35:12.665000'),
(4, 'NHAP-20261125-004', NULL, 'QA-TK-1D2F134F-9 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 48000, 'QA-TK-1D2F134F-9\n[Đã hủy] QA rollback QA-TK-1D2F134F-9', 'cancelled', '2026-11-25 12:36:22.832000', '2026-11-25 12:36:25.132000'),
(5, 'NHAP-20261125-005', NULL, 'QA-LH-A9168E03 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 48000, 'QA-LH-A9168E03\n[Đã hủy] QA huy phieu QA-LH-A9168E03', 'cancelled', '2026-11-25 13:09:07.956000', '2026-11-25 13:09:09.683000'),
(6, 'NHAP-20261125-006', NULL, 'QA-LH-318C50B7 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 36000, 'QA-LH-318C50B7\n[Đã hủy] QA rollback QA-LH-318C50B7', 'cancelled', '2026-11-25 13:17:19.784000', '2026-11-25 13:17:22.222000'),
(7, 'NHAP-20261125-007', NULL, 'QA-LH-D7E87676 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 36000, 'QA-LH-D7E87676\n[Đã hủy] QA rollback QA-LH-D7E87676', 'cancelled', '2026-11-25 13:20:14.863000', '2026-11-25 13:20:16.744000'),
(8, 'NHAP-20261125-008', NULL, 'QA-LH-B841AB20 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 48000, 'QA-LH-B841AB20\n[Đã hủy] QA huy phieu QA-LH-B841AB20', 'cancelled', '2026-11-25 13:20:23.029000', '2026-11-25 13:20:24.704000'),
(9, 'NHAP-20261125-009', NULL, 'QA-CB-68994A39 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 36000, 'QA-CB-68994A39\n[Đã hủy] QA rollback QA-CB-68994A39', 'cancelled', '2026-11-25 13:37:52.775000', '2026-11-25 13:38:14.405000'),
(10, 'NHAP-20261125-010', NULL, 'QA-CB-154FCBD5 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 36000, 'QA-CB-154FCBD5\n[Đã hủy] QA rollback QA-CB-154FCBD5', 'cancelled', '2026-11-25 13:47:57.636000', '2026-11-25 13:48:03.023000'),
(11, 'NHAP-20261125-011', NULL, 'QA-CB-B24A34C0 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 300000, 'QA-CB-B24A34C0\n[Đã hủy] QA rollback QA-CB-B24A34C0', 'cancelled', '2026-11-25 13:48:14.256000', '2026-11-25 13:48:18.720000'),
(12, 'NHAP-20261125-012', NULL, 'QA-CB-6BCC5E69 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 36000, 'QA-CB-6BCC5E69\n[Đã hủy] QA rollback QA-CB-6BCC5E69', 'cancelled', '2026-11-25 13:51:50.447000', '2026-11-25 13:51:53.932000'),
(13, 'NHAP-20261125-013', NULL, 'QA-CB-29A31CC0 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 300000, 'QA-CB-29A31CC0\n[Đã hủy] QA rollback QA-CB-29A31CC0', 'cancelled', '2026-11-25 13:52:04.094000', '2026-11-25 13:52:06.971000'),
(14, 'NHAP-20261125-014', NULL, 'QA-POS-E52B69E7 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 36000, 'QA-POS-E52B69E7\n[Đã hủy] QA rollback QA-POS-E52B69E7', 'cancelled', '2026-11-25 14:09:42.550000', '2026-11-25 14:09:45.642000'),
(15, 'NHAP-20261125-015', NULL, 'QA-POS-EA87CB20 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 24000, 'QA-POS-EA87CB20\n[Đã hủy] QA rollback QA-POS-EA87CB20', 'cancelled', '2026-11-25 14:09:52.581000', '2026-11-25 14:09:56.667000'),
(16, 'NHAP-20261125-016', NULL, 'QA-POS-3C61C543 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 24000, 'QA-POS-3C61C543\n[Đã hủy] QA rollback QA-POS-3C61C543', 'cancelled', '2026-11-25 14:10:03.788000', '2026-11-25 14:10:07.957000'),
(17, 'NHAP-20261125-017', NULL, 'QA-POS-75AC998E QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 24000, 'QA-POS-75AC998E\n[Đã hủy] QA rollback QA-POS-75AC998E', 'cancelled', '2026-11-25 14:10:14.206000', '2026-11-25 14:10:17.689000'),
(18, 'NHAP-20261125-018', NULL, 'QA-POS-2E3CF290 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 12000, 'QA-POS-2E3CF290\n[Đã hủy] QA rollback QA-POS-2E3CF290', 'cancelled', '2026-11-25 14:10:24.877000', '2026-11-25 14:10:28.283000'),
(19, 'NHAP-20261125-019', NULL, 'QA-POS-1E797C35 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 12000, 'QA-POS-1E797C35', 'done', '2026-11-25 14:10:33.831000', NULL),
(20, 'NHAP-20261125-020', NULL, 'QA-POS-6AC3410B QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 12000, 'QA-POS-6AC3410B', 'done', '2026-11-25 14:10:43.528000', NULL),
(21, 'NHAP-20261125-021', NULL, 'QA-POS-3BF8F9B5 QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 12000, 'QA-POS-3BF8F9B5\n[Đã hủy] QA rollback QA-POS-3BF8F9B5', 'cancelled', '2026-11-25 14:11:01.474000', '2026-11-25 14:11:04.159000'),
(22, 'NHAP-20261125-022', NULL, 'QA-POS-D8D29A9D QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 12000, 'QA-POS-D8D29A9D', 'done', '2026-11-25 14:21:25.671000', NULL),
(23, 'NHAP-20261125-023', NULL, 'QA-POS-BE3DD4DA QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 12000, 'QA-POS-BE3DD4DA', 'done', '2026-11-25 14:22:25.773000', NULL),
(24, 'NHAP-20261125-024', 31, 'QA-PNK-6D482EA9 Supplier', '2026-11-24 17:00:00.000000', 'Quản trị MilkShop', 54000, 'QA-PNK-6D482EA9 QA\n[Đã hủy] QA rollback QA-PNK-6D482EA9', 'cancelled', '2026-11-25 16:46:31.918000', '2026-11-25 16:46:34.795000'),
(25, 'NHAP-20261125-025', 32, 'QA-PNK-07193FF7 Supplier', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 10000, 'QA-PNK-07193FF7 QA\n[Đã hủy] QA rollback QA-PNK-07193FF7', 'cancelled', '2026-11-25 16:46:42.387000', '2026-11-25 16:46:44.242000'),
(26, 'NHAP-20261125-026', NULL, 'QA-TK-8AE0B951-A QA', '2026-11-24 05:00:00.000000', 'Quản trị MilkShop', 48000, 'QA-TK-8AE0B951-A\n[Đã hủy] QA rollback QA-TK-8AE0B951-A', 'cancelled', '2026-11-25 16:49:32.395000', '2026-11-25 16:49:35.157000'),
(27, 'NHAP-20261126-001', NULL, 'QA JMeter', '2026-11-26 02:21:15.376000', 'Quản trị MilkShop', 20000, 'QA JMeter - kiểm thử nhập và hủy\n[Đã hủy] QA JMeter - hoàn lại tồn kho sau kiểm thử', 'cancelled', '2026-11-26 02:21:15.376000', '2026-11-26 02:21:15.407000'),
(28, 'NHAP-20261126-002', NULL, 'QA JMeter', '2026-11-26 03:36:14.273000', 'Quản trị MilkShop', 40000, 'QA JMeter POS', 'done', '2026-11-26 03:36:14.273000', NULL),
(29, 'NHAP-20261126-003', NULL, 'QA JMeter', '2026-11-26 03:37:09.542000', 'Quản trị MilkShop', 40000, 'QA JMeter POS', 'done', '2026-11-26 03:37:09.542000', NULL),
(30, 'NHAP-20261126-004', NULL, 'QA JMeter', '2026-11-26 03:38:39.058000', 'Quản trị MilkShop', 40000, 'QA JMeter POS A04', 'done', '2026-11-26 03:38:39.058000', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quyenhan`
--

CREATE TABLE `quyenhan` (
  `Id` int(11) NOT NULL,
  `MaQuyen` varchar(150) NOT NULL,
  `TenQuyen` varchar(150) NOT NULL,
  `Nhom` varchar(100) NOT NULL,
  `MoTa` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `quyenhan`
--

INSERT INTO `quyenhan` (`Id`, `MaQuyen`, `TenQuyen`, `Nhom`, `MoTa`) VALUES
(1, 'dashboard.view', 'Xem dashboard', 'dashboard', 'Truy cập trang tổng quan'),
(2, 'reports.view', 'Xem báo cáo', 'reports', 'Xem báo cáo doanh thu, top sản phẩm'),
(3, 'products.view', 'Xem sản phẩm', 'products', 'Xem danh sách sản phẩm'),
(4, 'products.create', 'Tạo sản phẩm', 'products', 'Thêm sản phẩm mới'),
(5, 'products.update', 'Sửa sản phẩm', 'products', 'Cập nhật thông tin sản phẩm'),
(6, 'products.delete', 'Xóa sản phẩm', 'products', 'Xóa sản phẩm'),
(7, 'categories.view', 'Xem danh mục', 'categories', 'Xem danh sách danh mục'),
(8, 'categories.manage', 'Quản lý danh mục', 'categories', 'Tạo, sửa và xóa danh mục'),
(9, 'inventory.view', 'Xem tồn kho', 'inventory', 'Xem tồn kho sản phẩm'),
(10, 'inventory.manage', 'Quản lý kho', 'inventory', 'Điều chỉnh tồn kho và tạo phiếu nhập'),
(11, 'inventory.history', 'Xem lịch sử kho', 'inventory', 'Xem lịch sử nhập xuất'),
(12, 'suppliers.view', 'Xem nhà cung cấp', 'suppliers', 'Xem danh sách nhà cung cấp'),
(13, 'suppliers.manage', 'Quản lý nhà cung cấp', 'suppliers', 'Tạo, sửa và xóa nhà cung cấp'),
(14, 'stock_receipts.view', 'Xem phiếu nhập', 'stock_receipts', 'Xem danh sách phiếu nhập'),
(15, 'stock_receipts.create', 'Tạo phiếu nhập', 'stock_receipts', 'Tạo phiếu nhập mới'),
(16, 'stock_receipts.cancel', 'Hủy phiếu nhập', 'stock_receipts', 'Hủy phiếu nhập và rollback tồn kho'),
(17, 'orders.view', 'Xem đơn hàng', 'orders', 'Xem danh sách đơn hàng'),
(18, 'orders.update_status', 'Cập nhật trạng thái đơn', 'orders', 'Đổi trạng thái đơn hàng'),
(19, 'orders.cancel', 'Hủy đơn hàng', 'orders', 'Hủy đơn hàng'),
(20, 'wallet.view', 'Xem ví và rút tiền', 'wallet', 'Xem số dư ví và yêu cầu rút tiền của khách'),
(21, 'wallet.manage', 'Xử lý rút tiền', 'wallet', 'Duyệt, từ chối và xác nhận chuyển khoản yêu cầu rút tiền'),
(22, 'customers.view', 'Xem khách hàng', 'customers', 'Xem danh sách khách hàng'),
(23, 'customers.manage', 'Quản lý khách hàng', 'customers', 'Khóa và mở khách hàng'),
(24, 'banners.manage', 'Quản lý banner', 'marketing', 'Quản lý banner trang chủ'),
(25, 'collections.manage', 'Quản lý bộ sưu tập', 'marketing', 'Quản lý bộ sưu tập sản phẩm'),
(26, 'lookbook.manage', 'Quản lý lookbook', 'marketing', 'Quản lý lookbook'),
(27, 'coupons.manage', 'Quản lý mã giảm giá', 'marketing', 'Quản lý coupon'),
(28, 'promotions.manage', 'Quản lý khuyến mãi', 'marketing', 'Quản lý chương trình khuyến mãi'),
(29, 'flash_sales.manage', 'Quản lý flash sale', 'marketing', 'Quản lý flash sale'),
(30, 'homepage.manage', 'Quản lý trang chủ', 'marketing', 'Quản lý section trang chủ'),
(31, 'pages.manage', 'Quản lý trang tĩnh', 'marketing', 'Quản lý trang nội dung'),
(32, 'menus.manage', 'Quản lý menu', 'marketing', 'Quản lý menu điều hướng'),
(33, 'reviews.view', 'Xem đánh giá', 'reviews', 'Xem đánh giá sản phẩm'),
(34, 'reviews.moderate', 'Duyệt đánh giá', 'reviews', 'Duyệt hoặc từ chối đánh giá'),
(35, 'attributes.manage', 'Quản lý thuộc tính', 'attributes', 'Quản lý size, màu và chất liệu'),
(36, 'settings.view', 'Xem cài đặt', 'settings', 'Xem cài đặt cửa hàng'),
(37, 'settings.manage', 'Quản lý cài đặt', 'settings', 'Thay đổi cài đặt cửa hàng'),
(38, 'staff.view', 'Xem nhân viên', 'staff', 'Xem danh sách nhân viên'),
(39, 'staff.manage', 'Quản lý nhân viên', 'staff', 'Thêm, sửa và khóa nhân viên'),
(40, 'roles.manage', 'Quản lý vai trò', 'staff', 'Cấu hình quyền cho vai trò'),
(41, 'chat.view', 'Xem hội thoại hỗ trợ', 'support', 'Xem inbox và lịch sử chat'),
(42, 'chat.reply', 'Trả lời hội thoại', 'support', 'Nhận phiên và trả lời khách'),
(43, 'chat.manage', 'Quản lý hội thoại', 'support', 'Gán, đóng và quản lý phiên chat');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sanpham`
--

CREATE TABLE `sanpham` (
  `Id` int(11) NOT NULL,
  `TenSanPham` varchar(200) NOT NULL,
  `DanhMucId` int(11) DEFAULT NULL,
  `DanhMuc` varchar(100) NOT NULL,
  `DanhMucPhu` varchar(100) DEFAULT NULL,
  `PhongCach` varchar(100) DEFAULT NULL,
  `NhomTuoi` varchar(50) DEFAULT NULL,
  `GioiTinh` varchar(20) NOT NULL,
  `Gia` decimal(18,0) NOT NULL,
  `GiaCu` decimal(18,0) DEFAULT NULL,
  `TonKho` int(11) NOT NULL DEFAULT 0,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'active',
  `HinhAnh` varchar(500) NOT NULL,
  `DanhSachAnh` longtext DEFAULT NULL,
  `MoTaNgan` varchar(500) DEFAULT NULL,
  `MoTaChiTiet` longtext NOT NULL,
  `MaSanPham` varchar(50) NOT NULL,
  `Slug` varchar(200) DEFAULT NULL,
  `Menu` varchar(100) DEFAULT NULL,
  `BoSuuTapId` int(11) DEFAULT NULL,
  `MetaTitle` varchar(200) DEFAULT NULL,
  `MetaDescription` varchar(500) DEFAULT NULL,
  `LaSanPhamMoi` tinyint(1) NOT NULL DEFAULT 0,
  `DangGiamGia` tinyint(1) NOT NULL DEFAULT 0,
  `BanChayNhat` tinyint(1) NOT NULL DEFAULT 0,
  `DiemDanhGia` float NOT NULL DEFAULT 0,
  `SoLuongDaBan` int(11) NOT NULL DEFAULT 0,
  `DanhSachMau` longtext DEFAULT NULL,
  `DanhSachSize` longtext DEFAULT NULL,
  `BienThe` longtext DEFAULT NULL,
  `ThongSoKyThuat` longtext DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL,
  `SoLuongDaGiu` int(11) NOT NULL DEFAULT 0,
  `VideoUrl` varchar(500) DEFAULT NULL,
  `ThuongHieu` varchar(150) DEFAULT NULL,
  `DungTichMl` int(11) DEFAULT NULL,
  `HuongVi` varchar(100) DEFAULT NULL,
  `DonViTinh` varchar(30) NOT NULL DEFAULT 'Hộp',
  `KhoiLuongG` int(11) DEFAULT NULL,
  `MaVach` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `sanpham`
--

INSERT INTO `sanpham` (`Id`, `TenSanPham`, `DanhMucId`, `DanhMuc`, `DanhMucPhu`, `PhongCach`, `NhomTuoi`, `GioiTinh`, `Gia`, `GiaCu`, `TonKho`, `TrangThai`, `HinhAnh`, `DanhSachAnh`, `MoTaNgan`, `MoTaChiTiet`, `MaSanPham`, `Slug`, `Menu`, `BoSuuTapId`, `MetaTitle`, `MetaDescription`, `LaSanPhamMoi`, `DangGiamGia`, `BanChayNhat`, `DiemDanhGia`, `SoLuongDaBan`, `DanhSachMau`, `DanhSachSize`, `BienThe`, `ThongSoKyThuat`, `NgayTao`, `NgayCapNhat`, `SoLuongDaGiu`, `VideoUrl`, `ThuongHieu`, `DungTichMl`, `HuongVi`, `DonViTinh`, `KhoiLuongG`, `MaVach`) VALUES
(1, 'Sữa tươi mẫu 180ml', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 8500, NULL, 0, 'out-of-stock', '/products/milk-demo.svg', NULL, NULL, 'Sản phẩm mẫu kiểm thử', 'MILK-001', 'sua-tuoi-mau-180ml', NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 02:05:39.637727', NULL, 0, NULL, 'MilkShop Demo', 180, 'Có đường', 'Hộp', NULL, NULL),
(2, 'Sữa bột mẫu 400g', 2, 'Sữa bột', NULL, NULL, NULL, 'Unisex', 135000, NULL, 0, 'out-of-stock', '/products/milk-demo.svg', NULL, NULL, 'Sản phẩm mẫu kiểm thử', 'MILK-002', 'sua-bot-mau-400g', NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 02:05:39.649175', NULL, 0, NULL, 'MilkShop Demo', NULL, 'Nguyên bản', 'Lon', NULL, NULL),
(17, 'QA-PNK-C5FA2142 Product', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'out-of-stock', '/products/milk-demo.svg', NULL, NULL, '', 'QA-PNK-C5FA2142', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 12:16:31.417000', '2026-11-25 12:16:39.806000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(19, 'QA-PNK-3DF9AA71 Product', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'out-of-stock', '/products/milk-demo.svg', NULL, NULL, '', 'QA-PNK-3DF9AA71', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 12:18:09.393000', '2026-11-25 12:18:12.121000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(20, 'QA-TK-9A4DB654-5 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-TK-9A4DB654-5', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 12:35:07.923000', '2026-11-25 12:35:12.831000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(21, 'QA-TK-1D2F134F-9 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-TK-1D2F134F-9', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 12:36:20.150000', '2026-11-25 12:36:28.572000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(22, 'QA-LH-A9168E03 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-LH-A9168E03', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 13:09:07.871000', '2026-11-25 13:09:11.326000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(23, 'QA-LH-318C50B7 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-LH-318C50B7', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 13:17:19.643000', '2026-11-25 13:17:22.325000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(24, 'QA-LH-D7E87676 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-LH-D7E87676', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 13:20:14.777000', '2026-11-25 13:20:16.821000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(25, 'QA-LH-B841AB20 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-LH-B841AB20', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 13:20:22.953000', '2026-11-25 13:20:26.154000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(26, 'QA-CB-68994A39 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-CB-68994A39', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 13:37:52.675000', '2026-11-25 13:38:14.463000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(28, 'QA-CB-154FCBD5 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-CB-154FCBD5', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 13:47:57.540000', '2026-11-25 13:48:03.089000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(29, 'QA-CB-B24A34C0 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-CB-B24A34C0', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 13:48:10.039000', '2026-11-25 13:48:22.046000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(30, 'QA-CB-6BCC5E69 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-CB-6BCC5E69', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 13:51:50.355000', '2026-11-25 13:51:53.986000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(31, 'QA-CB-29A31CC0 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-CB-29A31CC0', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 13:52:00.797000', '2026-11-25 13:52:10.211000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(32, 'QA-POS-E52B69E7 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-POS-E52B69E7', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 14:09:42.438000', '2026-11-25 14:09:45.718000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(33, 'QA-POS-EA87CB20 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-POS-EA87CB20', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 14:09:52.511000', '2026-11-25 14:09:56.746000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(34, 'QA-POS-3C61C543 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-POS-3C61C543', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 14:10:03.677000', '2026-11-25 14:10:08.023000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(35, 'QA-POS-75AC998E QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-POS-75AC998E', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 14:10:14.120000', '2026-11-25 14:10:17.755000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(36, 'QA-POS-2E3CF290 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-POS-2E3CF290', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 14:10:24.805000', '2026-11-25 14:10:28.340000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(37, 'QA-POS-1E797C35 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-POS-1E797C35', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, NULL, NULL, NULL, NULL, '2026-11-25 14:10:33.763000', '2026-11-25 14:10:37.545000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(38, 'QA-POS-6AC3410B QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-POS-6AC3410B', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, NULL, NULL, NULL, NULL, '2026-11-25 14:10:43.476000', '2026-11-25 14:10:47.685000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(39, 'QA-POS-3BF8F9B5 QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-POS-3BF8F9B5', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 14:11:01.430000', '2026-11-25 14:11:04.200000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(40, 'QA-POS-D8D29A9D QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-POS-D8D29A9D', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, NULL, NULL, NULL, NULL, '2026-11-25 14:21:25.377000', '2026-11-25 14:21:33.868000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(41, 'QA-POS-BE3DD4DA QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-POS-BE3DD4DA', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 1, NULL, NULL, NULL, NULL, '2026-11-25 14:22:25.314000', '2026-11-25 14:22:34.489000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(46, 'QA-PNK-6D482EA9 Product', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'out-of-stock', '/products/milk-demo.svg', NULL, NULL, '', 'QA-PNK-6D482EA9', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 16:46:27.727000', '2026-11-25 16:46:34.795000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(47, 'QA-PNK-07193FF7 Product', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'out-of-stock', '/products/milk-demo.svg', NULL, NULL, '', 'QA-PNK-07193FF7', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 16:46:42.305000', '2026-11-25 16:46:44.242000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(48, 'QA-TK-8AE0B951-A QA', 1, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 25000, NULL, 0, 'draft', '/products/milk-demo.svg', NULL, NULL, '', 'QA-TK-8AE0B951-A', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-25 16:49:30.138000', '2026-11-25 16:49:38.080000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(51, 'QA JMeter PN - San pham kiem thu', NULL, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 20000, NULL, 0, 'out-of-stock', '', NULL, NULL, '', 'QA-PN-${__UUID()}', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-26 02:21:15.338000', '2026-11-26 02:21:15.407000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(52, 'QA JMeter TK - San pham kiem thu', NULL, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 20000, NULL, 0, 'out-of-stock', '', NULL, NULL, '', 'QA-TK-${__UUID()}', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-26 02:37:05.091000', '2026-11-26 02:37:05.128000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(53, 'QA JMeter LH - San pham kiem thu', NULL, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 20000, NULL, 0, 'inactive', '', NULL, NULL, '', 'QA-LH-${__time(yyyyMMddHHmmssSSS,qa_lh_run)}', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-26 03:01:27.501000', NULL, 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(54, 'QA JMeter POS - San pham kiem thu', NULL, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 20000, NULL, 4, 'active', '', NULL, NULL, '', 'QA-POS-${__UUID()}', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-26 03:36:14.258000', '2026-11-26 03:36:14.273000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(55, 'QA JMeter POS - San pham kiem thu', NULL, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 20000, NULL, 4, 'active', '', NULL, NULL, '', 'QA-POS-${__time(yyyyMMddHHmmssSSS,qa_pos_run)}', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2026-11-26 03:37:09.530000', '2026-11-26 03:37:09.542000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL),
(56, 'QA JMeter POS - San pham kiem thu A04', NULL, 'Sữa tươi', NULL, NULL, NULL, 'Unisex', 20000, NULL, 0, 'out-of-stock', '', NULL, NULL, '', 'QA-POS-20261126-A04', NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 4, NULL, NULL, NULL, NULL, '2026-11-26 03:38:39.042000', '2026-11-26 03:38:39.154000', 0, NULL, NULL, NULL, NULL, 'Hộp', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sanphamembedding`
--

CREATE TABLE `sanphamembedding` (
  `Id` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `SoChieu` int(11) NOT NULL,
  `Vector` longtext NOT NULL,
  `Model` varchar(200) NOT NULL,
  `NguonHash` varchar(100) NOT NULL,
  `NgayCapNhat` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thongbao`
--

CREATE TABLE `thongbao` (
  `Id` int(11) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `TieuDe` varchar(200) NOT NULL,
  `NoiDung` varchar(500) NOT NULL,
  `LoaiThongBao` varchar(30) NOT NULL DEFAULT 'order',
  `DaDoc` tinyint(1) NOT NULL DEFAULT 0,
  `LienKet` varchar(300) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thuoctinhsanpham`
--

CREATE TABLE `thuoctinhsanpham` (
  `Id` int(11) NOT NULL,
  `TenThuocTinh` varchar(100) NOT NULL,
  `GiaTri` varchar(200) NOT NULL,
  `NhomThuocTinh` varchar(100) DEFAULT NULL,
  `ThuTu` int(11) NOT NULL DEFAULT 0,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `thuoctinhsanpham`
--

INSERT INTO `thuoctinhsanpham` (`Id`, `TenThuocTinh`, `GiaTri`, `NhomThuocTinh`, `ThuTu`, `NgayTao`) VALUES
(1, 'Thã░ãíng hiß╗çu', 'Vinamilk', 'brand', 1, '2026-11-25 10:26:44.100179'),
(2, 'Thã░ãíng hiß╗çu', 'TH true MILK', 'brand', 2, '2026-11-25 10:26:44.100179'),
(3, 'Thã░ãíng hiß╗çu', 'Dutch Lady', 'brand', 3, '2026-11-25 10:26:44.100179'),
(4, 'Dung t├¡ch (ml)', '180', 'volume', 1, '2026-11-25 10:26:44.100179'),
(5, 'Dung t├¡ch (ml)', '1000', 'volume', 2, '2026-11-25 10:26:44.100179'),
(6, 'Khß╗æi lã░ß╗úng (g)', '400', 'weight', 1, '2026-11-25 10:26:44.100179'),
(7, 'Khß╗æi lã░ß╗úng (g)', '900', 'weight', 2, '2026-11-25 10:26:44.100179'),
(8, 'Hã░ãíng vß╗ï', 'Kh├┤ng ─æã░ß╗Øng', 'flavor', 1, '2026-11-25 10:26:44.100179'),
(9, 'Hã░ãíng vß╗ï', 'C├│ ─æã░ß╗Øng', 'flavor', 2, '2026-11-25 10:26:44.100179'),
(10, 'Hã░ãíng vß╗ï', 'D├óu', 'flavor', 3, '2026-11-25 10:26:44.100179'),
(11, '─Éãín vß╗ï t├¡nh', 'Hß╗Öp', 'unit', 1, '2026-11-25 10:26:44.100179'),
(12, '─Éãín vß╗ï t├¡nh', 'Chai', 'unit', 2, '2026-11-25 10:26:44.100179'),
(13, '─Éãín vß╗ï t├¡nh', 'Lon', 'unit', 3, '2026-11-25 10:26:44.100179');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tinnhan`
--

CREATE TABLE `tinnhan` (
  `Id` int(11) NOT NULL,
  `CuocHoiThoaiId` int(11) NOT NULL,
  `LoaiNguoiGui` varchar(20) NOT NULL,
  `NguoiGuiId` int(11) DEFAULT NULL,
  `NoiDung` longtext NOT NULL,
  `LoaiDinhKem` varchar(20) DEFAULT NULL,
  `DinhKemId` varchar(50) DEFAULT NULL,
  `DinhKemJson` longtext DEFAULT NULL,
  `DaDoc` tinyint(1) NOT NULL DEFAULT 0,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tonkhobienthe`
--

CREATE TABLE `tonkhobienthe` (
  `Id` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `KichCo` varchar(20) NOT NULL DEFAULT '',
  `MauSac` varchar(50) NOT NULL DEFAULT '',
  `SoLuong` int(11) NOT NULL DEFAULT 0,
  `SoLuongDaBan` int(11) NOT NULL DEFAULT 0,
  `GiaVonTrungBinh` decimal(18,0) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL,
  `SoLuongDaGiu` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tonkho_lichsu`
--

CREATE TABLE `tonkho_lichsu` (
  `Id` int(11) NOT NULL,
  `SanPhamId` int(11) NOT NULL,
  `TenSanPham` varchar(200) NOT NULL DEFAULT '',
  `LoaiThayDoi` varchar(20) NOT NULL,
  `SoLuong` int(11) NOT NULL,
  `TonKhoTruoc` int(11) NOT NULL,
  `TonKhoSau` int(11) NOT NULL,
  `GhiChu` varchar(300) DEFAULT NULL,
  `NguoiThucHien` varchar(100) DEFAULT NULL,
  `DonHangId` int(11) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tonkho_lichsu`
--

INSERT INTO `tonkho_lichsu` (`Id`, `SanPhamId`, `TenSanPham`, `LoaiThayDoi`, `SoLuong`, `TonKhoTruoc`, `TonKhoSau`, `GhiChu`, `NguoiThucHien`, `DonHangId`, `NgayTao`) VALUES
(1, 17, 'QA-PNK-C5FA2142 Product', 'import', 3, 0, 3, 'Phiếu nhập NHAP-20261125-001', 'Quản trị MilkShop', NULL, '2026-11-25 12:16:35.978000'),
(2, 17, 'QA-PNK-C5FA2142 Product', 'import', 2, 3, 5, 'Phiếu nhập NHAP-20261125-001', 'Quản trị MilkShop', NULL, '2026-11-25 12:16:35.978000'),
(3, 17, 'QA-PNK-C5FA2142 Product', 'export', 3, 5, 2, 'Hủy phiếu nhập NHAP-20261125-001 - Lý do: QA rollback QA-PNK-C5FA2142', 'Quản trị MilkShop', NULL, '2026-11-25 12:16:39.806000'),
(4, 17, 'QA-PNK-C5FA2142 Product', 'export', 2, 2, 0, 'Hủy phiếu nhập NHAP-20261125-001 - Lý do: QA rollback QA-PNK-C5FA2142', 'Quản trị MilkShop', NULL, '2026-11-25 12:16:39.806000'),
(5, 19, 'QA-PNK-3DF9AA71 Product', 'import', 1, 0, 1, 'Phiếu nhập NHAP-20261125-002', 'Quản trị MilkShop', NULL, '2026-11-25 12:18:09.608000'),
(6, 19, 'QA-PNK-3DF9AA71 Product', 'export', 1, 1, 0, 'Hủy phiếu nhập NHAP-20261125-002 - Lý do: QA rollback QA-PNK-3DF9AA71', 'Quản trị MilkShop', NULL, '2026-11-25 12:18:12.121000'),
(7, 20, 'QA-TK-9A4DB654-5 QA', 'import', 4, 0, 4, 'Phiếu nhập NHAP-20261125-003', 'Quản trị MilkShop', NULL, '2026-11-25 12:35:10.152000'),
(8, 20, 'QA-TK-9A4DB654-5 QA', 'export', 4, 4, 0, 'Hủy phiếu nhập NHAP-20261125-003 - Lý do: QA rollback QA-TK-9A4DB654-5', 'Quản trị MilkShop', NULL, '2026-11-25 12:35:12.665000'),
(9, 21, 'QA-TK-1D2F134F-9 QA', 'import', 4, 0, 4, 'Phiếu nhập NHAP-20261125-004', 'Quản trị MilkShop', NULL, '2026-11-25 12:36:22.832000'),
(10, 21, 'QA-TK-1D2F134F-9 QA', 'export', 4, 4, 0, 'Hủy phiếu nhập NHAP-20261125-004 - Lý do: QA rollback QA-TK-1D2F134F-9', 'Quản trị MilkShop', NULL, '2026-11-25 12:36:25.132000'),
(11, 22, 'QA-LH-A9168E03 QA', 'import', 4, 0, 4, 'Phiếu nhập NHAP-20261125-005', 'Quản trị MilkShop', NULL, '2026-11-25 13:09:07.956000'),
(12, 22, 'QA-LH-A9168E03 QA', 'export', 4, 4, 0, 'Hủy phiếu nhập NHAP-20261125-005 - Lý do: QA huy phieu QA-LH-A9168E03', 'Quản trị MilkShop', NULL, '2026-11-25 13:09:09.683000'),
(13, 23, 'QA-LH-318C50B7 QA', 'import', 3, 0, 3, 'Phiếu nhập NHAP-20261125-006', 'Quản trị MilkShop', NULL, '2026-11-25 13:17:19.784000'),
(14, 23, 'QA-LH-318C50B7 QA', 'export', 3, 3, 0, 'Hủy phiếu nhập NHAP-20261125-006 - Lý do: QA rollback QA-LH-318C50B7', 'Quản trị MilkShop', NULL, '2026-11-25 13:17:22.222000'),
(15, 24, 'QA-LH-D7E87676 QA', 'import', 3, 0, 3, 'Phiếu nhập NHAP-20261125-007', 'Quản trị MilkShop', NULL, '2026-11-25 13:20:14.863000'),
(16, 24, 'QA-LH-D7E87676 QA', 'export', 3, 3, 0, 'Hủy phiếu nhập NHAP-20261125-007 - Lý do: QA rollback QA-LH-D7E87676', 'Quản trị MilkShop', NULL, '2026-11-25 13:20:16.744000'),
(17, 25, 'QA-LH-B841AB20 QA', 'import', 4, 0, 4, 'Phiếu nhập NHAP-20261125-008', 'Quản trị MilkShop', NULL, '2026-11-25 13:20:23.029000'),
(18, 25, 'QA-LH-B841AB20 QA', 'export', 4, 4, 0, 'Hủy phiếu nhập NHAP-20261125-008 - Lý do: QA huy phieu QA-LH-B841AB20', 'Quản trị MilkShop', NULL, '2026-11-25 13:20:24.704000'),
(19, 26, 'QA-CB-68994A39 QA', 'import', 3, 0, 3, 'Phiếu nhập NHAP-20261125-009', 'Quản trị MilkShop', NULL, '2026-11-25 13:37:52.775000'),
(20, 26, 'QA-CB-68994A39 QA', 'export', 3, 3, 0, 'Hủy phiếu nhập NHAP-20261125-009 - Lý do: QA rollback QA-CB-68994A39', 'Quản trị MilkShop', NULL, '2026-11-25 13:38:14.405000'),
(21, 28, 'QA-CB-154FCBD5 QA', 'import', 3, 0, 3, 'Phiếu nhập NHAP-20261125-010', 'Quản trị MilkShop', NULL, '2026-11-25 13:47:57.636000'),
(22, 28, 'QA-CB-154FCBD5 QA', 'export', 3, 3, 0, 'Hủy phiếu nhập NHAP-20261125-010 - Lý do: QA rollback QA-CB-154FCBD5', 'Quản trị MilkShop', NULL, '2026-11-25 13:48:03.023000'),
(23, 29, 'QA-CB-B24A34C0 QA', 'import', 25, 0, 25, 'Phiếu nhập NHAP-20261125-011', 'Quản trị MilkShop', NULL, '2026-11-25 13:48:14.256000'),
(24, 29, 'QA-CB-B24A34C0 QA', 'export', 25, 25, 0, 'Hủy phiếu nhập NHAP-20261125-011 - Lý do: QA rollback QA-CB-B24A34C0', 'Quản trị MilkShop', NULL, '2026-11-25 13:48:18.720000'),
(25, 30, 'QA-CB-6BCC5E69 QA', 'import', 3, 0, 3, 'Phiếu nhập NHAP-20261125-012', 'Quản trị MilkShop', NULL, '2026-11-25 13:51:50.447000'),
(26, 30, 'QA-CB-6BCC5E69 QA', 'export', 3, 3, 0, 'Hủy phiếu nhập NHAP-20261125-012 - Lý do: QA rollback QA-CB-6BCC5E69', 'Quản trị MilkShop', NULL, '2026-11-25 13:51:53.932000'),
(27, 31, 'QA-CB-29A31CC0 QA', 'import', 25, 0, 25, 'Phiếu nhập NHAP-20261125-013', 'Quản trị MilkShop', NULL, '2026-11-25 13:52:04.094000'),
(28, 31, 'QA-CB-29A31CC0 QA', 'export', 25, 25, 0, 'Hủy phiếu nhập NHAP-20261125-013 - Lý do: QA rollback QA-CB-29A31CC0', 'Quản trị MilkShop', NULL, '2026-11-25 13:52:06.971000'),
(29, 32, 'QA-POS-E52B69E7 QA', 'import', 3, 0, 3, 'Phiếu nhập NHAP-20261125-014', 'Quản trị MilkShop', NULL, '2026-11-25 14:09:42.550000'),
(30, 32, 'QA-POS-E52B69E7 QA', 'export', 3, 3, 0, 'Hủy phiếu nhập NHAP-20261125-014 - Lý do: QA rollback QA-POS-E52B69E7', 'Quản trị MilkShop', NULL, '2026-11-25 14:09:45.642000'),
(31, 33, 'QA-POS-EA87CB20 QA', 'import', 2, 0, 2, 'Phiếu nhập NHAP-20261125-015', 'Quản trị MilkShop', NULL, '2026-11-25 14:09:52.581000'),
(32, 33, 'QA-POS-EA87CB20 QA', 'export', 2, 2, 0, 'Hủy phiếu nhập NHAP-20261125-015 - Lý do: QA rollback QA-POS-EA87CB20', 'Quản trị MilkShop', NULL, '2026-11-25 14:09:56.667000'),
(33, 34, 'QA-POS-3C61C543 QA', 'import', 2, 0, 2, 'Phiếu nhập NHAP-20261125-016', 'Quản trị MilkShop', NULL, '2026-11-25 14:10:03.788000'),
(34, 34, 'QA-POS-3C61C543 QA', 'export', 2, 2, 0, 'Hủy phiếu nhập NHAP-20261125-016 - Lý do: QA rollback QA-POS-3C61C543', 'Quản trị MilkShop', NULL, '2026-11-25 14:10:07.957000'),
(35, 35, 'QA-POS-75AC998E QA', 'import', 2, 0, 2, 'Phiếu nhập NHAP-20261125-017', 'Quản trị MilkShop', NULL, '2026-11-25 14:10:14.206000'),
(36, 35, 'QA-POS-75AC998E QA', 'export', 2, 2, 0, 'Hủy phiếu nhập NHAP-20261125-017 - Lý do: QA rollback QA-POS-75AC998E', 'Quản trị MilkShop', NULL, '2026-11-25 14:10:17.689000'),
(37, 36, 'QA-POS-2E3CF290 QA', 'import', 1, 0, 1, 'Phiếu nhập NHAP-20261125-018', 'Quản trị MilkShop', NULL, '2026-11-25 14:10:24.877000'),
(38, 36, 'QA-POS-2E3CF290 QA', 'export', 1, 1, 0, 'Hủy phiếu nhập NHAP-20261125-018 - Lý do: QA rollback QA-POS-2E3CF290', 'Quản trị MilkShop', NULL, '2026-11-25 14:10:28.283000'),
(39, 37, 'QA-POS-1E797C35 QA', 'import', 1, 0, 1, 'Phiếu nhập NHAP-20261125-019', 'Quản trị MilkShop', NULL, '2026-11-25 14:10:33.831000'),
(40, 37, 'QA-POS-1E797C35 QA', 'export', 1, 1, 0, 'Bán tại quầy POS-23554ed900cd4f7aa74274c5', 'Quản trị MilkShop', 1, '2026-11-25 14:10:36.644000'),
(41, 38, 'QA-POS-6AC3410B QA', 'import', 1, 0, 1, 'Phiếu nhập NHAP-20261125-020', 'Quản trị MilkShop', NULL, '2026-11-25 14:10:43.528000'),
(42, 38, 'QA-POS-6AC3410B QA', 'export', 1, 1, 0, 'Bán tại quầy POS-952844b986f5495fb150f298', 'Quản trị MilkShop', 2, '2026-11-25 14:10:46.822000'),
(43, 39, 'QA-POS-3BF8F9B5 QA', 'import', 1, 0, 1, 'Phiếu nhập NHAP-20261125-021', 'Quản trị MilkShop', NULL, '2026-11-25 14:11:01.474000'),
(44, 39, 'QA-POS-3BF8F9B5 QA', 'export', 1, 1, 0, 'Hủy phiếu nhập NHAP-20261125-021 - Lý do: QA rollback QA-POS-3BF8F9B5', 'Quản trị MilkShop', NULL, '2026-11-25 14:11:04.159000'),
(45, 40, 'QA-POS-D8D29A9D QA', 'import', 1, 0, 1, 'Phiếu nhập NHAP-20261125-022', 'Quản trị MilkShop', NULL, '2026-11-25 14:21:25.671000'),
(46, 40, 'QA-POS-D8D29A9D QA', 'export', 1, 1, 0, 'Bán tại quầy POS-67b274ba67014552bdfc77ce', 'Quản trị MilkShop', 3, '2026-11-25 14:21:30.212000'),
(47, 41, 'QA-POS-BE3DD4DA QA', 'import', 1, 0, 1, 'Phiếu nhập NHAP-20261125-023', 'Quản trị MilkShop', NULL, '2026-11-25 14:22:25.773000'),
(48, 41, 'QA-POS-BE3DD4DA QA', 'export', 1, 1, 0, 'Bán tại quầy POS-d4150f844f2a47f8b08acf96', 'Quản trị MilkShop', 4, '2026-11-25 14:22:30.449000'),
(49, 46, 'QA-PNK-6D482EA9 Product', 'import', 3, 0, 3, 'Phiếu nhập NHAP-20261125-024', 'Quản trị MilkShop', NULL, '2026-11-25 16:46:31.918000'),
(50, 46, 'QA-PNK-6D482EA9 Product', 'import', 2, 3, 5, 'Phiếu nhập NHAP-20261125-024', 'Quản trị MilkShop', NULL, '2026-11-25 16:46:31.918000'),
(51, 46, 'QA-PNK-6D482EA9 Product', 'export', 3, 5, 2, 'Hủy phiếu nhập NHAP-20261125-024 - Lý do: QA rollback QA-PNK-6D482EA9', 'Quản trị MilkShop', NULL, '2026-11-25 16:46:34.795000'),
(52, 46, 'QA-PNK-6D482EA9 Product', 'export', 2, 2, 0, 'Hủy phiếu nhập NHAP-20261125-024 - Lý do: QA rollback QA-PNK-6D482EA9', 'Quản trị MilkShop', NULL, '2026-11-25 16:46:34.795000'),
(53, 47, 'QA-PNK-07193FF7 Product', 'import', 1, 0, 1, 'Phiếu nhập NHAP-20261125-025', 'Quản trị MilkShop', NULL, '2026-11-25 16:46:42.387000'),
(54, 47, 'QA-PNK-07193FF7 Product', 'export', 1, 1, 0, 'Hủy phiếu nhập NHAP-20261125-025 - Lý do: QA rollback QA-PNK-07193FF7', 'Quản trị MilkShop', NULL, '2026-11-25 16:46:44.242000'),
(55, 48, 'QA-TK-8AE0B951-A QA', 'import', 4, 0, 4, 'Phiếu nhập NHAP-20261125-026', 'Quản trị MilkShop', NULL, '2026-11-25 16:49:32.395000'),
(56, 48, 'QA-TK-8AE0B951-A QA', 'export', 4, 4, 0, 'Hủy phiếu nhập NHAP-20261125-026 - Lý do: QA rollback QA-TK-8AE0B951-A', 'Quản trị MilkShop', NULL, '2026-11-25 16:49:35.157000'),
(57, 51, 'QA JMeter PN - San pham kiem thu', 'import', 2, 0, 2, 'Phiếu nhập NHAP-20261126-001', 'Quản trị MilkShop', NULL, '2026-11-26 02:21:15.376000'),
(58, 51, 'QA JMeter PN - San pham kiem thu', 'export', 2, 2, 0, 'Hủy phiếu nhập NHAP-20261126-001 - Lý do: QA JMeter - hoàn lại tồn kho sau kiểm thử', 'Quản trị MilkShop', NULL, '2026-11-26 02:21:15.407000'),
(59, 52, 'QA JMeter TK - San pham kiem thu', 'import', 10, 0, 10, 'QA JMeter - inventory test', 'Quản trị MilkShop', NULL, '2026-11-26 02:37:05.107000'),
(60, 52, 'QA JMeter TK - San pham kiem thu', 'export', 3, 10, 7, 'QA JMeter - inventory test', 'Quản trị MilkShop', NULL, '2026-11-26 02:37:05.118000'),
(61, 52, 'QA JMeter TK - San pham kiem thu', 'set', 0, 7, 0, 'QA JMeter - inventory test', 'Quản trị MilkShop', NULL, '2026-11-26 02:37:05.128000'),
(62, 54, 'QA JMeter POS - San pham kiem thu', 'import', 4, 0, 4, 'Phiếu nhập NHAP-20261126-002', 'Quản trị MilkShop', NULL, '2026-11-26 03:36:14.273000'),
(63, 55, 'QA JMeter POS - San pham kiem thu', 'import', 4, 0, 4, 'Phiếu nhập NHAP-20261126-003', 'Quản trị MilkShop', NULL, '2026-11-26 03:37:09.542000'),
(64, 56, 'QA JMeter POS - San pham kiem thu A04', 'import', 4, 0, 4, 'Phiếu nhập NHAP-20261126-004', 'Quản trị MilkShop', NULL, '2026-11-26 03:38:39.058000'),
(65, 56, 'QA JMeter POS - San pham kiem thu A04', 'export', 2, 4, 2, 'Bán tại quầy POS-4a78cf3910e54a8fa5aba0aa', 'Quản trị MilkShop', 17, '2026-11-26 03:38:39.116000'),
(66, 56, 'QA JMeter POS - San pham kiem thu A04', 'export', 2, 2, 0, 'Bán tại quầy POS-8cf329c5e6214715bccee000', 'Quản trị MilkShop', 18, '2026-11-26 03:38:39.154000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `trangtinh`
--

CREATE TABLE `trangtinh` (
  `Id` int(11) NOT NULL,
  `TieuDe` varchar(200) NOT NULL,
  `Slug` varchar(200) NOT NULL,
  `NoiDung` longtext NOT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'published',
  `MetaTitle` varchar(200) DEFAULT NULL,
  `MetaDescription` varchar(500) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vaitro`
--

CREATE TABLE `vaitro` (
  `Id` int(11) NOT NULL,
  `TenVaiTro` varchar(100) NOT NULL,
  `MaVaiTro` varchar(100) NOT NULL,
  `MoTa` varchar(500) DEFAULT NULL,
  `LaMacDinh` tinyint(1) NOT NULL DEFAULT 0,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vaitro`
--

INSERT INTO `vaitro` (`Id`, `TenVaiTro`, `MaVaiTro`, `MoTa`, `LaMacDinh`, `TrangThai`, `NgayTao`, `NgayCapNhat`) VALUES
(1, 'Quản trị viên', 'admin', 'Quản trị hệ thống', 1, 1, '2026-11-25 02:05:39.614764', NULL),
(2, 'Nhân viên kho', 'warehouse_manager', 'Nhập hàng và tồn kho', 0, 1, '2026-11-25 02:05:39.614764', NULL),
(3, 'Nhân viên bán hàng', 'sales_staff', 'Đơn hàng và khách hàng', 0, 1, '2026-11-25 02:05:39.614764', NULL),
(5, 'QA Vai tro qa_vt_7858d00c', 'qa_vt_7858d00c', NULL, 0, 0, '2026-11-25 15:47:31.209000', NULL),
(6, 'QA Vai tro qa_vt_bd4a7eb7', 'qa_vt_bd4a7eb7', NULL, 0, 0, '2026-11-25 15:54:41.958000', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vaitro_quyenhan`
--

CREATE TABLE `vaitro_quyenhan` (
  `Id` int(11) NOT NULL,
  `VaiTroId` int(11) NOT NULL,
  `QuyenHanId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vaitro_quyenhan`
--

INSERT INTO `vaitro_quyenhan` (`Id`, `VaiTroId`, `QuyenHanId`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 1, 4),
(5, 1, 5),
(6, 1, 6),
(7, 1, 7),
(8, 1, 8),
(9, 1, 9),
(10, 1, 10),
(11, 1, 11),
(12, 1, 12),
(13, 1, 13),
(14, 1, 14),
(15, 1, 15),
(16, 1, 16),
(17, 1, 17),
(18, 1, 18),
(19, 1, 19),
(20, 1, 20),
(21, 1, 21),
(22, 1, 22),
(23, 1, 23),
(24, 1, 24),
(25, 1, 25),
(26, 1, 26),
(27, 1, 27),
(28, 1, 28),
(29, 1, 29),
(30, 1, 30),
(31, 1, 31),
(32, 1, 32),
(33, 1, 33),
(34, 1, 34),
(35, 1, 35),
(36, 1, 36),
(37, 1, 37),
(38, 1, 38),
(39, 1, 39),
(40, 1, 40),
(41, 1, 41),
(42, 1, 42),
(43, 1, 43),
(44, 2, 1),
(54, 2, 2),
(45, 2, 3),
(46, 2, 9),
(47, 2, 10),
(48, 2, 11),
(49, 2, 12),
(50, 2, 13),
(51, 2, 14),
(52, 2, 15),
(53, 2, 16),
(55, 3, 1),
(66, 3, 2),
(61, 3, 3),
(56, 3, 17),
(57, 3, 18),
(58, 3, 19),
(59, 3, 22),
(60, 3, 23),
(62, 3, 33),
(63, 3, 34),
(64, 3, 41),
(65, 3, 42);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vidientu`
--

CREATE TABLE `vidientu` (
  `Id` int(11) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `SoDuKhaDung` decimal(18,0) NOT NULL DEFAULT 0,
  `SoDuTamGiu` decimal(18,0) NOT NULL DEFAULT 0,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `yeucauruttien`
--

CREATE TABLE `yeucauruttien` (
  `Id` bigint(20) NOT NULL,
  `NguoiDungId` int(11) NOT NULL,
  `ViId` int(11) NOT NULL,
  `SoTien` decimal(18,0) NOT NULL,
  `TenNganHang` varchar(100) NOT NULL,
  `SoTaiKhoan` varchar(64) NOT NULL,
  `ChuTaiKhoan` varchar(150) NOT NULL,
  `TrangThai` varchar(20) NOT NULL DEFAULT 'pending',
  `GhiChuKhach` varchar(300) DEFAULT NULL,
  `GhiChuAdmin` varchar(500) DEFAULT NULL,
  `MaThamChieuNganHang` varchar(100) DEFAULT NULL,
  `NguoiDuyet` varchar(200) DEFAULT NULL,
  `ThoiGianDuyet` datetime(6) DEFAULT NULL,
  `ThoiGianHoanTat` datetime(6) DEFAULT NULL,
  `NgayTao` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `NgayCapNhat` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `bangsize`
--
ALTER TABLE `bangsize`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_BangSize_Loai` (`Loai`);

--
-- Chỉ mục cho bảng `banner`
--
ALTER TABLE `banner`
  ADD PRIMARY KEY (`Id`);

--
-- Chỉ mục cho bảng `bosuutap`
--
ALTER TABLE `bosuutap`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `IX_BoSuuTap_Slug` (`Slug`);

--
-- Chỉ mục cho bảng `canhbaotonkho`
--
ALTER TABLE `canhbaotonkho`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_CanhBao_SanPham` (`SanPhamId`);

--
-- Chỉ mục cho bảng `cauhinhcuahang`
--
ALTER TABLE `cauhinhcuahang`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_CauHinh_Ma` (`MaCauHinh`);

--
-- Chỉ mục cho bảng `cauhinhtrangchu`
--
ALTER TABLE `cauhinhtrangchu`
  ADD PRIMARY KEY (`Id`);

--
-- Chỉ mục cho bảng `cauhoisanpham`
--
ALTER TABLE `cauhoisanpham`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_QA_SanPhamId` (`SanPhamId`);

--
-- Chỉ mục cho bảng `chitietdonhang`
--
ALTER TABLE `chitietdonhang`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_CTDH_SanPham` (`SanPhamId`),
  ADD KEY `IX_CTDH_DonHang` (`DonHangId`);

--
-- Chỉ mục cho bảng `chitietflashsale`
--
ALTER TABLE `chitietflashsale`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_CTFS_FlashSale` (`FlashSaleId`),
  ADD KEY `FK_CTFS_SanPham` (`SanPhamId`);

--
-- Chỉ mục cho bảng `chitietphieunhap`
--
ALTER TABLE `chitietphieunhap`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_ChiTietPhieuNhap_PhieuNhapId` (`PhieuNhapId`),
  ADD KEY `IX_ChiTietPhieuNhap_SanPhamId` (`SanPhamId`);

--
-- Chỉ mục cho bảng `cuochoithoai`
--
ALTER TABLE `cuochoithoai`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_CuocHoiThoai_TrangThai_ThoiGianTinCuoi` (`TrangThai`,`ThoiGianTinCuoi`),
  ADD KEY `IX_CuocHoiThoai_NguoiDungId` (`NguoiDungId`),
  ADD KEY `IX_CuocHoiThoai_MaKhachVangLai` (`MaKhachVangLai`);

--
-- Chỉ mục cho bảng `dangkynewsletter`
--
ALTER TABLE `dangkynewsletter`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `IX_Newsletter_Email` (`Email`);

--
-- Chỉ mục cho bảng `danhgia`
--
ALTER TABLE `danhgia`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_DanhGia_NguoiDung` (`NguoiDungId`),
  ADD KEY `FK_DanhGia_DonHang` (`DonHangId`),
  ADD KEY `IX_DanhGia_SanPham` (`SanPhamId`),
  ADD KEY `IX_DanhGia_TrangThai` (`TrangThai`);

--
-- Chỉ mục cho bảng `danhmuc`
--
ALTER TABLE `danhmuc`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `IX_DanhMuc_Slug` (`Slug`),
  ADD KEY `FK_DanhMuc_Cha` (`DanhMucChaId`);

--
-- Chỉ mục cho bảng `danhsachyeuthich`
--
ALTER TABLE `danhsachyeuthich`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_YeuThich` (`NguoiDungId`,`SanPhamId`),
  ADD KEY `FK_YeuThich_SanPham` (`SanPhamId`);

--
-- Chỉ mục cho bảng `diachi`
--
ALTER TABLE `diachi`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_DiaChi_NguoiDung` (`NguoiDungId`);

--
-- Chỉ mục cho bảng `donhang`
--
ALTER TABLE `donhang`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_DonHang_MaDH` (`MaDonHang`),
  ADD UNIQUE KEY `UQ_DonHang_MaYeuCauPOS` (`MaYeuCauPOS`),
  ADD KEY `IX_DonHang_NguoiDung` (`NguoiDungId`),
  ADD KEY `IX_DonHang_TrangThai` (`TrangThai`),
  ADD KEY `IX_DonHang_NgayTao` (`NgayTao`),
  ADD KEY `IX_DonHang_MaDH` (`MaDonHang`);

--
-- Chỉ mục cho bảng `emailverificationtoken`
--
ALTER TABLE `emailverificationtoken`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `IX_EVT_Token` (`Token`);

--
-- Chỉ mục cho bảng `flashsale`
--
ALTER TABLE `flashsale`
  ADD PRIMARY KEY (`Id`);

--
-- Chỉ mục cho bảng `giaodichvi`
--
ALTER TABLE `giaodichvi`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_GiaoDichVi_Idempotency` (`NguoiDungId`,`Loai`,`ThamChieuLoai`,`ThamChieuId`),
  ADD KEY `FK_GiaoDichVi_Vi` (`ViId`),
  ADD KEY `IX_GiaoDichVi_NguoiDung_NgayTao` (`NguoiDungId`,`NgayTao`),
  ADD KEY `IX_GiaoDichVi_ThamChieu` (`ThamChieuLoai`,`ThamChieuId`);

--
-- Chỉ mục cho bảng `giohang`
--
ALTER TABLE `giohang`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_GioHang_SanPham` (`SanPhamId`),
  ADD KEY `IX_GioHang_NguoiDung` (`NguoiDungId`);

--
-- Chỉ mục cho bảng `gioithieu`
--
ALTER TABLE `gioithieu`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_GioiThieu_NguoiMoi` (`NguoiMoiId`),
  ADD KEY `IX_GioiThieu_NguoiGT` (`NguoiGioiThieuId`,`TrangThai`);

--
-- Chỉ mục cho bảng `homepageblock`
--
ALTER TABLE `homepageblock`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_HomepageBlock_Type` (`BlockType`,`TrangThai`,`ThuTu`);

--
-- Chỉ mục cho bảng `khuyenmai`
--
ALTER TABLE `khuyenmai`
  ADD PRIMARY KEY (`Id`);

--
-- Chỉ mục cho bảng `lichsudangnhapnv`
--
ALTER TABLE `lichsudangnhapnv`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_LichSuDangNhapNV_NhanVienId` (`NhanVienId`);

--
-- Chỉ mục cho bảng `lichsudiem`
--
ALTER TABLE `lichsudiem`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_LichSuDiem_NguoiDungId` (`NguoiDungId`);

--
-- Chỉ mục cho bảng `lichsuthanhtoan`
--
ALTER TABLE `lichsuthanhtoan`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_ThanhToan_DonHang` (`DonHangId`);

--
-- Chỉ mục cho bảng `lichsutrangthaivanchuyen`
--
ALTER TABLE `lichsutrangthaivanchuyen`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_LSTTVC_DonHangId` (`DonHangId`);

--
-- Chỉ mục cho bảng `loginactivity`
--
ALTER TABLE `loginactivity`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_LoginActivity_UserId` (`UserId`),
  ADD KEY `IX_LoginActivity_Email` (`Email`);

--
-- Chỉ mục cho bảng `lohang`
--
ALTER TABLE `lohang`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `ChiTietPhieuNhapId` (`ChiTietPhieuNhapId`),
  ADD KEY `IX_LoHang_FEFO` (`SanPhamId`,`TrangThai`,`HanSuDung`,`Id`);

--
-- Chỉ mục cho bảng `lookbook`
--
ALTER TABLE `lookbook`
  ADD PRIMARY KEY (`Id`);

--
-- Chỉ mục cho bảng `lookbookhotspot`
--
ALTER TABLE `lookbookhotspot`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_LookbookHotspot_SanPham` (`SanPhamId`),
  ADD KEY `IX_LookbookHotspot_Lookbook` (`LookbookId`);

--
-- Chỉ mục cho bảng `magiamgia`
--
ALTER TABLE `magiamgia`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_MaGiamGia_Ma` (`MaCoupon`);

--
-- Chỉ mục cho bảng `menudieuhuong`
--
ALTER TABLE `menudieuhuong`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_Menu_Cha` (`MenuChaId`);

--
-- Chỉ mục cho bảng `nguoidung`
--
ALTER TABLE `nguoidung`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_NguoiDung_Email` (`Email`),
  ADD UNIQUE KEY `UX_NguoiDung_MaGioiThieu` (`MaGioiThieu`),
  ADD KEY `IX_NguoiDung_Email` (`Email`),
  ADD KEY `IX_NguoiDung_VaiTro` (`VaiTro`);

--
-- Chỉ mục cho bảng `nhacungcap`
--
ALTER TABLE `nhacungcap`
  ADD PRIMARY KEY (`Id`);

--
-- Chỉ mục cho bảng `nhanvien`
--
ALTER TABLE `nhanvien`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_NhanVien_Email` (`Email`),
  ADD KEY `FK_NhanVien_VaiTro` (`VaiTroId`);

--
-- Chỉ mục cho bảng `nhatkyhoatdong`
--
ALTER TABLE `nhatkyhoatdong`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_NhatKy_NguoiDung` (`NguoiDungId`),
  ADD KEY `IX_NhatKy_NgayTao` (`NgayTao`),
  ADD KEY `IX_NhatKy_DoiTuong` (`DoiTuong`,`DoiTuongId`);

--
-- Chỉ mục cho bảng `otpcode`
--
ALTER TABLE `otpcode`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_OtpCode_Identifier` (`Identifier`,`Purpose`);

--
-- Chỉ mục cho bảng `passwordresettoken`
--
ALTER TABLE `passwordresettoken`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `IX_PRT_Token` (`Token`),
  ADD KEY `IX_PRT_UserId` (`UserId`);

--
-- Chỉ mục cho bảng `pendingregistration`
--
ALTER TABLE `pendingregistration`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UX_PendingRegistration_Email` (`Email`),
  ADD UNIQUE KEY `UX_PendingRegistration_TokenHash` (`TokenHash`);

--
-- Chỉ mục cho bảng `phanboloban`
--
ALTER TABLE `phanboloban`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_PhanBoLoBan` (`ChiTietDonHangId`,`LoHangId`),
  ADD KEY `FK_PhanBoLoBan_Lo` (`LoHangId`);

--
-- Chỉ mục cho bảng `phienxemsanpham`
--
ALTER TABLE `phienxemsanpham`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `IX_PhienXem_SP_Session` (`SanPhamId`,`SessionId`),
  ADD KEY `IX_PhienXem_LastSeen` (`LastSeenAt`);

--
-- Chỉ mục cho bảng `phieunhap`
--
ALTER TABLE `phieunhap`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `IX_PhieuNhap_MaPhieu` (`MaPhieu`),
  ADD KEY `IX_PhieuNhap_NgayNhap` (`NgayNhap`);

--
-- Chỉ mục cho bảng `quyenhan`
--
ALTER TABLE `quyenhan`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_QuyenHan_MaQuyen` (`MaQuyen`);

--
-- Chỉ mục cho bảng `sanpham`
--
ALTER TABLE `sanpham`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_SanPham_MaSP` (`MaSanPham`),
  ADD UNIQUE KEY `IX_SanPham_Slug` (`Slug`),
  ADD UNIQUE KEY `UQ_SanPham_MaVach` (`MaVach`),
  ADD KEY `FK_SanPham_DanhMuc` (`DanhMucId`),
  ADD KEY `FK_SanPham_BoSuuTap` (`BoSuuTapId`),
  ADD KEY `IX_SanPham_TrangThai` (`TrangThai`),
  ADD KEY `IX_SanPham_DanhMuc` (`DanhMuc`),
  ADD KEY `IX_SanPham_GioiTinh` (`GioiTinh`),
  ADD KEY `IX_SanPham_Gia` (`Gia`),
  ADD KEY `IX_SanPham_SoLuongDaBan` (`SoLuongDaBan`);

--
-- Chỉ mục cho bảng `sanphamembedding`
--
ALTER TABLE `sanphamembedding`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `IX_SanPhamEmbedding_SanPhamId` (`SanPhamId`);

--
-- Chỉ mục cho bảng `thongbao`
--
ALTER TABLE `thongbao`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_ThongBao_NguoiDung` (`NguoiDungId`,`DaDoc`);

--
-- Chỉ mục cho bảng `thuoctinhsanpham`
--
ALTER TABLE `thuoctinhsanpham`
  ADD PRIMARY KEY (`Id`);

--
-- Chỉ mục cho bảng `tinnhan`
--
ALTER TABLE `tinnhan`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_TinNhan_CuocHoiThoaiId` (`CuocHoiThoaiId`,`Id`);

--
-- Chỉ mục cho bảng `tonkhobienthe`
--
ALTER TABLE `tonkhobienthe`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `IX_TonKhoBienThe_Variant` (`SanPhamId`,`KichCo`,`MauSac`),
  ADD KEY `IX_TonKhoBienThe_SanPhamId` (`SanPhamId`);

--
-- Chỉ mục cho bảng `tonkho_lichsu`
--
ALTER TABLE `tonkho_lichsu`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_TonKho_DonHang` (`DonHangId`),
  ADD KEY `IX_TonKho_SanPham` (`SanPhamId`),
  ADD KEY `IX_TonKho_NgayTao` (`NgayTao`);

--
-- Chỉ mục cho bảng `trangtinh`
--
ALTER TABLE `trangtinh`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_TrangTinh_Slug` (`Slug`);

--
-- Chỉ mục cho bảng `vaitro`
--
ALTER TABLE `vaitro`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_VaiTro_MaVaiTro` (`MaVaiTro`);

--
-- Chỉ mục cho bảng `vaitro_quyenhan`
--
ALTER TABLE `vaitro_quyenhan`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_VaiTro_QuyenHan` (`VaiTroId`,`QuyenHanId`),
  ADD KEY `FK_VTQH_QuyenHan` (`QuyenHanId`);

--
-- Chỉ mục cho bảng `vidientu`
--
ALTER TABLE `vidientu`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UQ_ViDienTu_NguoiDung` (`NguoiDungId`);

--
-- Chỉ mục cho bảng `yeucauruttien`
--
ALTER TABLE `yeucauruttien`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `FK_YeuCauRutTien_Vi` (`ViId`),
  ADD KEY `IX_YeuCauRutTien_NguoiDung_TrangThai` (`NguoiDungId`,`TrangThai`),
  ADD KEY `IX_YeuCauRutTien_TrangThai_NgayTao` (`TrangThai`,`NgayTao`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `bangsize`
--
ALTER TABLE `bangsize`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `banner`
--
ALTER TABLE `banner`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `bosuutap`
--
ALTER TABLE `bosuutap`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `canhbaotonkho`
--
ALTER TABLE `canhbaotonkho`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `cauhinhcuahang`
--
ALTER TABLE `cauhinhcuahang`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `cauhinhtrangchu`
--
ALTER TABLE `cauhinhtrangchu`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `cauhoisanpham`
--
ALTER TABLE `cauhoisanpham`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `chitietdonhang`
--
ALTER TABLE `chitietdonhang`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT cho bảng `chitietflashsale`
--
ALTER TABLE `chitietflashsale`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `chitietphieunhap`
--
ALTER TABLE `chitietphieunhap`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT cho bảng `cuochoithoai`
--
ALTER TABLE `cuochoithoai`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `dangkynewsletter`
--
ALTER TABLE `dangkynewsletter`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `danhgia`
--
ALTER TABLE `danhgia`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `danhmuc`
--
ALTER TABLE `danhmuc`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT cho bảng `danhsachyeuthich`
--
ALTER TABLE `danhsachyeuthich`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `diachi`
--
ALTER TABLE `diachi`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `donhang`
--
ALTER TABLE `donhang`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT cho bảng `emailverificationtoken`
--
ALTER TABLE `emailverificationtoken`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `flashsale`
--
ALTER TABLE `flashsale`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `giaodichvi`
--
ALTER TABLE `giaodichvi`
  MODIFY `Id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `giohang`
--
ALTER TABLE `giohang`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `gioithieu`
--
ALTER TABLE `gioithieu`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `homepageblock`
--
ALTER TABLE `homepageblock`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `khuyenmai`
--
ALTER TABLE `khuyenmai`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `lichsudangnhapnv`
--
ALTER TABLE `lichsudangnhapnv`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3758;

--
-- AUTO_INCREMENT cho bảng `lichsudiem`
--
ALTER TABLE `lichsudiem`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `lichsuthanhtoan`
--
ALTER TABLE `lichsuthanhtoan`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `lichsutrangthaivanchuyen`
--
ALTER TABLE `lichsutrangthaivanchuyen`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `loginactivity`
--
ALTER TABLE `loginactivity`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `lohang`
--
ALTER TABLE `lohang`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `lookbook`
--
ALTER TABLE `lookbook`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `lookbookhotspot`
--
ALTER TABLE `lookbookhotspot`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `magiamgia`
--
ALTER TABLE `magiamgia`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `menudieuhuong`
--
ALTER TABLE `menudieuhuong`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nguoidung`
--
ALTER TABLE `nguoidung`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `nhacungcap`
--
ALTER TABLE `nhacungcap`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT cho bảng `nhanvien`
--
ALTER TABLE `nhanvien`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `nhatkyhoatdong`
--
ALTER TABLE `nhatkyhoatdong`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `otpcode`
--
ALTER TABLE `otpcode`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `passwordresettoken`
--
ALTER TABLE `passwordresettoken`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `pendingregistration`
--
ALTER TABLE `pendingregistration`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `phanboloban`
--
ALTER TABLE `phanboloban`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `phienxemsanpham`
--
ALTER TABLE `phienxemsanpham`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `phieunhap`
--
ALTER TABLE `phieunhap`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT cho bảng `quyenhan`
--
ALTER TABLE `quyenhan`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT cho bảng `sanpham`
--
ALTER TABLE `sanpham`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT cho bảng `sanphamembedding`
--
ALTER TABLE `sanphamembedding`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `thongbao`
--
ALTER TABLE `thongbao`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `thuoctinhsanpham`
--
ALTER TABLE `thuoctinhsanpham`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT cho bảng `tinnhan`
--
ALTER TABLE `tinnhan`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `tonkhobienthe`
--
ALTER TABLE `tonkhobienthe`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `tonkho_lichsu`
--
ALTER TABLE `tonkho_lichsu`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT cho bảng `trangtinh`
--
ALTER TABLE `trangtinh`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `vaitro`
--
ALTER TABLE `vaitro`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `vaitro_quyenhan`
--
ALTER TABLE `vaitro_quyenhan`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT cho bảng `vidientu`
--
ALTER TABLE `vidientu`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `yeucauruttien`
--
ALTER TABLE `yeucauruttien`
  MODIFY `Id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `canhbaotonkho`
--
ALTER TABLE `canhbaotonkho`
  ADD CONSTRAINT `FK_CanhBao_SanPham` FOREIGN KEY (`SanPhamId`) REFERENCES `sanpham` (`Id`);

--
-- Các ràng buộc cho bảng `chitietdonhang`
--
ALTER TABLE `chitietdonhang`
  ADD CONSTRAINT `FK_CTDH_DonHang` FOREIGN KEY (`DonHangId`) REFERENCES `donhang` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_CTDH_SanPham` FOREIGN KEY (`SanPhamId`) REFERENCES `sanpham` (`Id`);

--
-- Các ràng buộc cho bảng `chitietflashsale`
--
ALTER TABLE `chitietflashsale`
  ADD CONSTRAINT `FK_CTFS_FlashSale` FOREIGN KEY (`FlashSaleId`) REFERENCES `flashsale` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_CTFS_SanPham` FOREIGN KEY (`SanPhamId`) REFERENCES `sanpham` (`Id`);

--
-- Các ràng buộc cho bảng `chitietphieunhap`
--
ALTER TABLE `chitietphieunhap`
  ADD CONSTRAINT `FK_ChiTietPhieuNhap_PhieuNhap` FOREIGN KEY (`PhieuNhapId`) REFERENCES `phieunhap` (`Id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `danhgia`
--
ALTER TABLE `danhgia`
  ADD CONSTRAINT `FK_DanhGia_DonHang` FOREIGN KEY (`DonHangId`) REFERENCES `donhang` (`Id`),
  ADD CONSTRAINT `FK_DanhGia_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`),
  ADD CONSTRAINT `FK_DanhGia_SanPham` FOREIGN KEY (`SanPhamId`) REFERENCES `sanpham` (`Id`);

--
-- Các ràng buộc cho bảng `danhmuc`
--
ALTER TABLE `danhmuc`
  ADD CONSTRAINT `FK_DanhMuc_Cha` FOREIGN KEY (`DanhMucChaId`) REFERENCES `danhmuc` (`Id`);

--
-- Các ràng buộc cho bảng `danhsachyeuthich`
--
ALTER TABLE `danhsachyeuthich`
  ADD CONSTRAINT `FK_YeuThich_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`),
  ADD CONSTRAINT `FK_YeuThich_SanPham` FOREIGN KEY (`SanPhamId`) REFERENCES `sanpham` (`Id`);

--
-- Các ràng buộc cho bảng `diachi`
--
ALTER TABLE `diachi`
  ADD CONSTRAINT `FK_DiaChi_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`);

--
-- Các ràng buộc cho bảng `donhang`
--
ALTER TABLE `donhang`
  ADD CONSTRAINT `FK_DonHang_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`);

--
-- Các ràng buộc cho bảng `giaodichvi`
--
ALTER TABLE `giaodichvi`
  ADD CONSTRAINT `FK_GiaoDichVi_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`),
  ADD CONSTRAINT `FK_GiaoDichVi_Vi` FOREIGN KEY (`ViId`) REFERENCES `vidientu` (`Id`);

--
-- Các ràng buộc cho bảng `giohang`
--
ALTER TABLE `giohang`
  ADD CONSTRAINT `FK_GioHang_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`),
  ADD CONSTRAINT `FK_GioHang_SanPham` FOREIGN KEY (`SanPhamId`) REFERENCES `sanpham` (`Id`);

--
-- Các ràng buộc cho bảng `gioithieu`
--
ALTER TABLE `gioithieu`
  ADD CONSTRAINT `FK_GioiThieu_NguoiGT` FOREIGN KEY (`NguoiGioiThieuId`) REFERENCES `nguoidung` (`Id`),
  ADD CONSTRAINT `FK_GioiThieu_NguoiMoi` FOREIGN KEY (`NguoiMoiId`) REFERENCES `nguoidung` (`Id`);

--
-- Các ràng buộc cho bảng `lichsudangnhapnv`
--
ALTER TABLE `lichsudangnhapnv`
  ADD CONSTRAINT `FK_LichSuDangNhapNV_NhanVien` FOREIGN KEY (`NhanVienId`) REFERENCES `nhanvien` (`Id`);

--
-- Các ràng buộc cho bảng `lichsudiem`
--
ALTER TABLE `lichsudiem`
  ADD CONSTRAINT `FK_LichSuDiem_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`);

--
-- Các ràng buộc cho bảng `lichsuthanhtoan`
--
ALTER TABLE `lichsuthanhtoan`
  ADD CONSTRAINT `FK_ThanhToan_DonHang` FOREIGN KEY (`DonHangId`) REFERENCES `donhang` (`Id`);

--
-- Các ràng buộc cho bảng `lichsutrangthaivanchuyen`
--
ALTER TABLE `lichsutrangthaivanchuyen`
  ADD CONSTRAINT `FK_LSTTVC_DonHang` FOREIGN KEY (`DonHangId`) REFERENCES `donhang` (`Id`);

--
-- Các ràng buộc cho bảng `lohang`
--
ALTER TABLE `lohang`
  ADD CONSTRAINT `FK_LoHang_ChiTiet` FOREIGN KEY (`ChiTietPhieuNhapId`) REFERENCES `chitietphieunhap` (`Id`),
  ADD CONSTRAINT `FK_LoHang_SP` FOREIGN KEY (`SanPhamId`) REFERENCES `sanpham` (`Id`);

--
-- Các ràng buộc cho bảng `lookbookhotspot`
--
ALTER TABLE `lookbookhotspot`
  ADD CONSTRAINT `FK_LookbookHotspot_Lookbook` FOREIGN KEY (`LookbookId`) REFERENCES `lookbook` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_LookbookHotspot_SanPham` FOREIGN KEY (`SanPhamId`) REFERENCES `sanpham` (`Id`);

--
-- Các ràng buộc cho bảng `menudieuhuong`
--
ALTER TABLE `menudieuhuong`
  ADD CONSTRAINT `FK_Menu_Cha` FOREIGN KEY (`MenuChaId`) REFERENCES `menudieuhuong` (`Id`);

--
-- Các ràng buộc cho bảng `nhanvien`
--
ALTER TABLE `nhanvien`
  ADD CONSTRAINT `FK_NhanVien_VaiTro` FOREIGN KEY (`VaiTroId`) REFERENCES `vaitro` (`Id`);

--
-- Các ràng buộc cho bảng `nhatkyhoatdong`
--
ALTER TABLE `nhatkyhoatdong`
  ADD CONSTRAINT `FK_NhatKy_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`);

--
-- Các ràng buộc cho bảng `passwordresettoken`
--
ALTER TABLE `passwordresettoken`
  ADD CONSTRAINT `FK_PRT_NguoiDung` FOREIGN KEY (`UserId`) REFERENCES `nguoidung` (`Id`);

--
-- Các ràng buộc cho bảng `phanboloban`
--
ALTER TABLE `phanboloban`
  ADD CONSTRAINT `FK_PhanBoLoBan_CTDH` FOREIGN KEY (`ChiTietDonHangId`) REFERENCES `chitietdonhang` (`Id`),
  ADD CONSTRAINT `FK_PhanBoLoBan_Lo` FOREIGN KEY (`LoHangId`) REFERENCES `lohang` (`Id`);

--
-- Các ràng buộc cho bảng `sanpham`
--
ALTER TABLE `sanpham`
  ADD CONSTRAINT `FK_SanPham_BoSuuTap` FOREIGN KEY (`BoSuuTapId`) REFERENCES `bosuutap` (`Id`),
  ADD CONSTRAINT `FK_SanPham_DanhMuc` FOREIGN KEY (`DanhMucId`) REFERENCES `danhmuc` (`Id`);

--
-- Các ràng buộc cho bảng `sanphamembedding`
--
ALTER TABLE `sanphamembedding`
  ADD CONSTRAINT `FK_SanPhamEmbedding_SanPham` FOREIGN KEY (`SanPhamId`) REFERENCES `sanpham` (`Id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `thongbao`
--
ALTER TABLE `thongbao`
  ADD CONSTRAINT `FK_ThongBao_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`);

--
-- Các ràng buộc cho bảng `tinnhan`
--
ALTER TABLE `tinnhan`
  ADD CONSTRAINT `FK_TinNhan_CuocHoiThoai` FOREIGN KEY (`CuocHoiThoaiId`) REFERENCES `cuochoithoai` (`Id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `tonkho_lichsu`
--
ALTER TABLE `tonkho_lichsu`
  ADD CONSTRAINT `FK_TonKho_DonHang` FOREIGN KEY (`DonHangId`) REFERENCES `donhang` (`Id`),
  ADD CONSTRAINT `FK_TonKho_SanPham` FOREIGN KEY (`SanPhamId`) REFERENCES `sanpham` (`Id`);

--
-- Các ràng buộc cho bảng `vaitro_quyenhan`
--
ALTER TABLE `vaitro_quyenhan`
  ADD CONSTRAINT `FK_VTQH_QuyenHan` FOREIGN KEY (`QuyenHanId`) REFERENCES `quyenhan` (`Id`),
  ADD CONSTRAINT `FK_VTQH_VaiTro` FOREIGN KEY (`VaiTroId`) REFERENCES `vaitro` (`Id`);

--
-- Các ràng buộc cho bảng `vidientu`
--
ALTER TABLE `vidientu`
  ADD CONSTRAINT `FK_ViDienTu_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`);

--
-- Các ràng buộc cho bảng `yeucauruttien`
--
ALTER TABLE `yeucauruttien`
  ADD CONSTRAINT `FK_YeuCauRutTien_NguoiDung` FOREIGN KEY (`NguoiDungId`) REFERENCES `nguoidung` (`Id`),
  ADD CONSTRAINT `FK_YeuCauRutTien_Vi` FOREIGN KEY (`ViId`) REFERENCES `vidientu` (`Id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
