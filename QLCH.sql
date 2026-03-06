--1.Tạo cơ sở dữ liệu
CREATE DATABASE QLCH

CREATE TABLE KHACH (
    "Ma_khach" varchar(6) NOT NULL,
    "Ten_khach" nvarchar(50),
    "Diachi_kh" nvarchar(50),
CONSTRAINT "PK_KHACH" PRIMARY KEY CLUSTERED ("Ma_khach"))

CREATE TABLE HANG(
    "Ma_hang" varchar(6) NOT NULL,
    "Ten_hang" nvarchar(30),
    "Mota_hang" nvarchar(30),
    "Don_vi" varchar(10),
CONSTRAINT "PK_HANG" PRIMARY KEY CLUSTERED ("Ma_hang"))

CREATE TABLE DONHANG(
    "So_don" varchar(6) NOT NULL,
    "Ma_khach" varchar(6),
    "Ngay_don" date,
CONSTRAINT "PK_DONHANG" PRIMARY KEY CLUSTERED ("So_don"),
CONSTRAINT "PK_DONHANG_KHACH" FOREIGN KEY ("Ma_khach") REFERENCES "KHACH" ("Ma_khach"))

CREATE TABLE DONGDON(
    "So_don" varchar(6) NOT NULL,
    "Ma_hang" varchar(6),
    "So_luongd" numeric,
CONSTRAINT "PK_DONGDON" PRIMARY KEY CLUSTERED ("So_don"),
CONSTRAINT "PK_DONGDON_DONHANG" FOREIGN KEY ("So_don") REFERENCES "DONHANG" ("So_don"))

CREATE TABLE PHIEUGIAO(
    "So_phieu" varchar(6) NOT NULL,
    "Ma_khach" varchar(6),
    "Ngay_giao" date,
    "Noi_giao" nvarchar(30),
    "Tong_tien" float,
CONSTRAINT "PK_PHIEUGIAO" PRIMARY KEY CLUSTERED ("So_phieu"))

CREATE TABLE DONGPHIEU(
    "So_phieu" varchar(6) NOT NULL,
    "Ma_hang" varchar(6),
    "Don_gia" float,
    "So_luonggi" float,
CONSTRAINT "PK_DONGPHIEU" PRIMARY KEY CLUSTERED ("So_phieu"))

/*2. Sửa đổi cấu trúc
1). Thêm một thuộc tính
Trong bảng KHACH, thêm một thuộc tính SoThich nhằm lưu vào bảng KHACH sở thích của khách hàng.*/
ALTER TABLE KHACH
ADD SoThich text
--Trong bảng HANG, thêm hai thuộc tính là NoiCungCap và NoiSanXuat  nhằm lưu vào bảng HANG thông tin về nơi cung cấp hàng hóa đó và nơi sản xuất chúng.
ALTER TABLE HANG 
ADD NoiCungCap text
ALTER TABLE HANG
ADD NoiSanXuat text
/*2). Thay đổi thuộc tính
Trong bảng KHACH, thay đổi kiểu dữ liệu cho trường SoThich, từ kiểu Text thành kiểu Memo. */
ALTER TABLE KHACH
ADD Column SoThich Memo
--Trong bảng HANG, thay đổi kiểu dữ liệu cho trường NoiCungCap, từ kiểu Text thành kiểu Number.
ALTER TABLE HANG
ADD Column NoiCungCap number
/*3). Xóa một thuộc tính
Trong bảng HANG, hãy xóa 2 thuộc tính NoiCungCap và NoiSanXuat. */
ALTER TABLE HANG
DROP Column NoiCungCap
ALTER TABLE HANG
DROP Column NoiSanXuat
--Trong bảng KHACH, hãy xóa  thuộc tính SoThich.
ALTER TABLE KHACH
DROP Column SoThich


/*II. Quản trị dữ liệu
1. Thêm giá trị các dòng của bảng */
INSERT INTO KHACH VALUES ('K001',N'Đào Minh Thư',N'Đại học Quốc Gia')
INSERT INTO KHACH VALUES ('K002',N'Nguyễn Liên Dung',N'BNC')
INSERT INTO KHACH VALUES ('K003',N'Phạm Hoàng Nhung',N'Đại học Thủy Lợi')

INSERT INTO DONHANG VALUES ('DH001','K001','22/3/2002')
INSERT INTO DONHANG VALUES ('DH002','K001','13/7/2003')
INSERT INTO DONHANG VALUES ('DH003','K002','24/12/2002')

--2.Thêm giá trị cho 1 số thuộc tính
INSERT INTO KHACH VALUES ('K004',N'Trịnh Hồng Cường',' ')
INSERT INTO KHACH VALUES ('K005',N'Nguyễn Văn Hải',N'Đại học Thủy Lợi')

INSERT INTO HANG VALUES ('H001',N'Hoa loa kèn',N'Hoa trắng, to',N'Bông')
INSERT INTO HANG VALUES ('H002',N'Hoa hồng',N'Nhiều màu, to',N'Bông')
INSERT INTO HANG VALUES ('H003',N'Hoa lan',' ',N'Cành')

/*3.Xoá hàng
Xóa một hàng có ma_hang = ‘H001’ trong bảng HANG. */ 
DELETE FROM HANG WHERE Ma_hang='H001'
--Xóa tất cả các khách hàng có Diachi_kh = ‘Đại học Thủy Lợi ‘ trong bảng KHACH.  
DELETE FROM KHACH WHERE Diachi_kh=N'Đại học Thủy Lợi'
--Xóa khách hàng có tên là Trịnh Hồng Cường.
DELETE FROM KHACH WHERE Ten_khach=N'Trịnh Hồng Cường'

/*4. Sửa đổi giá trị của một hàng. - 
Sửa đổi địa chỉ của khách hàng thành địa chỉ mới là Đại học Quốc Gia với ma_khach là K002. */
UPDATE KHACH 
SET Diachi_kh=N'Đại học Quốc Gia' 
Where Ma_khach='K002'
--Sửa đổi tất cả các tên hàng là “Hoa lan” thành “Hoa phong lan” và mô tả hàng là “Hàng nhập khẩu từ Đà Lạt” 
UPDATE HANG
SET Ten_hang =N'Hoa phong lan', Mota_hang=N'Hàng nhập khẩu từ Đà Lạt'
Where Ten_hang=N'Hoa lan'


/*III. Truy vấn dữ liệu
1. Xem toàn bộ nội dung của bảng KHACH */
SELECT *
FROM KHACH
--2. Xem toàn bộ nội dung của bảng HANG. 
SELECT *
FROM HANG
--3. Xem toàn bộ nội dung của bảng DONHANG. 
SELECT *
FROM DONHANG
--4. Đưa ra Tên và Địa chỉ của tất cả các Khách hàng trong bảng KHACH. 
SELECT Ten_khach, Diachi_kh
FROM KHACH
--5. Đưa ra Tên hàng, Mô tả hàng và Đơn vị tính của tất cả các mặt hàng trong bảng HANG. 
SELECT Ten_hang, Mota_hang, Don_vi
FROM HANG
--6. Đưa ra tất cả các đơn vị tính dùng để tính hàng hóa.
SELECT DISTINCT Don_vi
FROM HANG 
--7. Đưa ra tất cả các tên hàng trong bảng HANG. 
SELECT DISTINCT Ten_hang
FROM HANG
--8. Đưa ra tất cả các địa chỉ của khách hàng. 
SELECT DISTINCT Diachi_kh
FROM KHACH
--9. Đưa ra so_phieu, ma_hang, don_gia, soluonggi và Thành tiền (don_gia*so_luong) của tất cả các  hàng trong bảng DONGPHIEU. 
SELECT So_phieu, Ma_hang, Don_gia, So_luonggi, (don_gia * So_luonggi) AS Thanh_tien
FROM DONGPHIEU
--10. Đưa ra so_phieu, ma_hang, don_gia, soluonggi và Thành tiền (don_gia*so_luong), sử dụng bí danh la thanh_tien của tất cả các  hàng trong bảng DONGPHIEU . 
SELECT So_phieu, Ma_hang, Don_gia, So_luonggi, (don_gia * So_luonggi) AS Thanh_tien
FROM DONGPHIEU
--11. Đưa ra tất cả giá trị của bảng HANG theo thứ tự giảm dần của ma_hang. 
SELECT *
FROM HANG
ORDER BY Ma_hang DESC
--12. Đưa ra tất cả các giá trị của bảng PHIEUGIAO theo thứ tự tăng dần (giảm dần) của tổng tiền (tong_tien). 
SELECT *
FROM PHIEUGIAO 
ORDER BY Tong_tien ASC 
--13. Đưa ra tất cả các khách hàng có địa chỉ là Đại học Quốc Gia trong bảng KHACH. 
SELECT Ma_khach,Ten_khach
FROM KHACH
WHERE Diachi_kh = N'Đại học Quốc Gia'
--14. Đưa ra So_phieu, Ma_khach trong bảng PHIEUGIAO với điều kiện Tong_ tien>=100.000, và sắp xếp theo điều kiện giảm dần của Tong_tien. 
SELECT So_phieu, Ma_khach
FROM PHIEUGIAO
WHERE Tong_tien >=100.000 
ORDER BY Tong_tien DESC 
--15. Đưa ra ten_hang, mota_hang của những hàng hóa có don_vi được tính theo bông trong bảng HANG.  
SELECT Ten_hang, mota_hang
FROM HANG
WHERE Don_vi = N'Bông'
--16.Đưa ra danh sách các bản ghi bao gồm so_phieu, ma_khach, ngay_giao trong bảng PHIEUGIAO với điều kiện Noi_giao là Hà Nội và Tong_tien>50.000. 
SELECT So_phieu, Ma_khach, Ngay_giao
FROM PHIEUGIAO
WHERE Noi_giao = N'Hà Nội' AND Tong_tien >50.000
--17. Đưa ra danh sách các bản ghi bao gồm Ma_khach, Ten_khach  trong bảng  KHACH với điều kiện địa chỉ của khách ở Đại học Quốc Gia hoặc Đại học Thủy Lợi. 
SELECT Ma_khach, Ten_khach
FROM KHACH
WHERE Diachi_kh IN (N'Đại học Quốc Gia',N'Đại học Thủy Lợi')
--18. Đưa ra những mặt hàng trong bảng HANG có đơn vị tính là Bông, Cành hoặc Bó. 
SELECT Ten_hang
FROM HANG
WHERE Don_vi IN (N'Bông',N'Cành',N'Bó')
--19. Đưa ra danh sách những khách hàng (Ma_khach, Tong _tien) nằm trong bảng PHIEUGIAO có Noi_giao nằm trong số các địa điểm sau:  Hà Nội, Hồ Chí Minh, Hải Phòng. 
SELECT Ma_khach, Tong_tien
FROM PHIEUGIAO
WHERE Noi_giao IN (N'Hà Nội',N'Hồ Chí Minh',N'Hải Phòng')
--20. Đưa ra tất cả những thông tin trong bảng PHIEUGIAO với điều kiện tong_tien nằm trong khoảng từ 100.000 đến 500.000.
SELECT *
FROM PHIEUGIAO
WHERE Tong_tien BETWEEN 100.000 AND 500.000
--21. Đưa ra ma_kh, ten_kh trong bảng KHACH của những khách hàng có họ là Nguyễn. 
SELECT Ma_khach, Ten_khach
FROM KHACH
WHERE Ten_Khach LIKE 'Nguyễn%'
--22. Đếm số lần mua hàng của khách hàng có ma_kh là K001 trong bảng PHIEUGIAO. Thuộc tính mới này được đặt tên là SoLanMua. 
SELECT Ma_khach, COUNT(*) AS SoLanMua
FROM PHIEUGIAO
WHERE Ma_khach = 'K001'
GROUP BY Ma_khach
--23. Tính tổng tiền trung bình của mỗi PHIEUGIAO. Thuộc tính mới này được đặt tên là TrungBinhPG. 
SELECT So_phieu, AVG(Tong_tien) AS TrungBinhPG
FROM PHIEUGIAO
GROUP BY So_phieu
--24. Tính tổng tiền trong bảng PHIEUGIAO của những khách hàng có ma_khach = ‘K002’.
SELECT Ma_Khach, SUM(Tong_Tien) AS TongTien
FROM PHIEUGIAO
WHERE Ma_khach = 'K002'
GROUP BY Ma_khach
--25.Tính tổng số các khách hàng trong bảng KHACH có địa chỉ (diachi_KH) là Đại học Thủy Lợi. 
SELECT COUNT(*) AS SoKhachHang
FROM KHACH
WHERE Diachi_kh = N'Đại học Thủy Lợi'
--26.Đưa ra ma_khach, ngay_giao, noi_giao trong bảng PHIEUGIAO có tong_tien thanh toán lớn nhất.
SELECT Ma_khach, Ngay_giao, Noi_giao
FROM PHIEUGIAO
WHERE Tong_tien = (SELECT MAX(Tong_Tien) FROM PHIEUGIAO)
--27.  Đưa ra ma_khach, ngay_giao, noi_giao trong bảng PHIEUGIAO có tong_tien thanh toán nhỏ nhất.
SELECT Ma_khach, Ngay_giao, Noi_giao
FROM PHIEUGIAO
WHERE Tong_tien = (SELECT MIN(Tong_tien) FROM PHIEUGIAO)



















