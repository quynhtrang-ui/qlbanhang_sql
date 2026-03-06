---------TẠO DATABASE VÀ CÁC BẢNG------------
CREATE DATABASE QLBH

CREATE TABLE HOADON (
    "MaHD" varchar(20) NOT NULL,
    "MaKH" varchar(20) NOT NULL,
    "NgayLapHD" date
CONSTRAINT "PK_HOADON" PRIMARY KEY CLUSTERED ("MaHD"))

CREATE TABLE KHACHHANG (
    "MaKH" varchar(20) NOT NULL,
    "TenKH" nvarchar(50),
    "DiaChi" nvarchar(100),
    "DienThoai" varchar(20),
    "Email" text,
    "LoaiKH" varchar(20),
CONSTRAINT "PK_KHACHHANG" PRIMARY KEY CLUSTERED ("MaKH"),
CONSTRAINT "PK_KHACHHANG_HOADON" FOREIGN KEY ("MaKH") REFERENCES "HOADON" ("MaKH"))

CREATE TABLE CHITIETHD (
    "MaHD" varchar(20) NOT NULL,
    "MaH" varchar(20) NOT NULL,
    "SoLuong" numeric,
CONSTRAINT "PK_CHITIETHD" PRIMARY KEY CLUSTERED ("MaHD"),
CONSTRAINT "PK_CHITIETHD_HOADON" FOREIGN KEY ("MaHD") REFERENCES "HOADON" ("MaHD"))

CREATE TABLE HANGHOA (
    "MaH" varchar(20) NOT NULL,
    "TenH" nvarchar(50),
    "DonViTinh" varchar(20),
    "DonGia" money,
CONSTRAINT "PK_HANGHOA" PRIMARY KEY CLUSTERED ("MaH"),
CONSTRAINT "PK_HANGHOA_CHITIETHD" FOREIGN KEY ("MaH") REFERENCES "CHITIETHD" ("MaH"))

--------------THÊM DỮ LIỆU------------
INSERT KHACHHANG (MaKH,TenKH,DiaChi,DienThoai,Email,LoaiKH) VALUES ('KH001',N'Nguyễn Thị Mai Chi',N'Quy Nhơn','09762234445','maichi@gmail.com','VIP')
INSERT KHACHHANG (MaKH,TenKH,DiaChi,DienThoai,Email,LoaiKH) VALUES ('KH002',N'Phan Thị Thanh',N'Quy Nhơn','0987665555',' ','TV')
INSERT KHACHHANG (MaKH,TenKH,DiaChi,DienThoai,Email,LoaiKH) VALUES ('KH003',N'Trân Văn Toàn',N'Tuy Phước','0987665557','toanvan@gmail.com','TV')
INSERT KHACHHANG (MaKH,TenKH,DiaChi,DienThoai,Email,LoaiKH) VALUES ('KH004',N'Trần Văn Ẩn',N'Quy Nhơn','0987658785',' ','VIP')

INSERT HOADON (MaHD, MaKH, NgayLapHD) VALUES ('001','KH001','01/02/2018')
INSERT HOADON (MaHD, MaKH, NgayLapHD) VALUES ('002','KH001','02/03/2018')
INSERT HOADON (MaHD, MaKH, NgayLapHD) VALUES ('003','KH002','01/02/2018')
INSERT HOADON (MaHD, MaKH, NgayLapHD) VALUES ('004','KH002','01/03/2018')
INSERT HOADON (MaHD, MaKH, NgayLapHD) VALUES ('005','KH003','02/03/2018')
INSERT HOADON (MaHD, MaKH, NgayLapHD) VALUES ('006','KH004','02/05/2018')
INSERT HOADON (MaHD, MaKH, NgayLapHD) VALUES ('007','KH003','03/05/2018')
INSERT HOADON (MaHD, MaKH, NgayLapHD) VALUES ('008','KH003','04/05/2018')

INSERT HANGHOA (MaH,TenH,DonViTinh,DonGia) VALUES ('H001',N'Sữa đặc ông thọ','lon',23000)
INSERT HANGHOA (MaH,TenH,DonViTinh,DonGia) VALUES ('H002',N'Kẹo dẻo Hồng Hà','goi',80000)
INSERT HANGHOA (MaH,TenH,DonViTinh,DonGia) VALUES ('H003',N'Bánh xốp quy Kinh đô','hop',120000)
INSERT HANGHOA (MaH,TenH,DonViTinh,DonGia) VALUES ('H004',N'Bánh quy LuXy','hop',150000)
INSERT HANGHOA (MaH,TenH,DonViTinh,DonGia) VALUES ('H005',N'Đường trắng quy hòa','goi',20000)
INSERT HANGHOA (MaH,TenH,DonViTinh,DonGia) VALUES ('H006',N'Bánh LuXy Sài Gòn','hop',100000)
INSERT HANGHOA (MaH,TenH,DonViTinh,DonGia) VALUES ('H007',N'Sữa tươi TH TrueMilk','loc',30000)

INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('001','H001',1)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('001','H002',3)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('002','H003',12)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('002','H004',2)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('003','H001',7)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('003','H004',5)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('004','H001',12)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('005','H003',20)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('005','H005',19)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('006','H007',20)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('006','H003',45)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('007','H002',60)
INSERT CHITIETHD (MaHD,MaH,SoLuong) VALUES ('007','H007',35)

------DẠNG 1: CÂU LỆNH TRUY VẤN CÓ ĐIỀU KIỆN--------
/*Bài số 1:  
1. Cho biết danh sách gồm MaKH, TenKH, DiaChi, Sdt của khách hàng thành viên. */
SELECT MaKH, TenKH, DiaChi, DienThoai
FROM KHACHHANG
WHERE LoaiKH ='TV'
--2. Cho biết danh sách gồm MaKH, TenKH, DiaChi, Sdt của khách hàng ở Quy Nhơn. 
SELECT MaKH, TenKH, DiaChi, DienThoai
FROM KHACHHANG
WHERE DiaChi = N'Quy Nhơn'
--3. Cho biết danh sách gồm MaKH, TenKH, DiaChi, Sdt của khách hàng VIP ở Quy Nhơn. 
SELECT MaKH, TenKH, DiaChi, DienThoai
FROM KHACHHANG
WHERE DiaChi = N'Quy Nhơn' AND LoaiKH ='VIP'
--4. Cho biết số lượng hoá đơn xuất vào tháng 5.
SELECT COUNT(*) AS SoLuongHD
FROM HOADON
WHERE MONTH(NgayLapHD) = 5
--5. Cho biết danh sách các mặt hàng có giá bán từ 20 nghìn đến 50 nghìn. 
SELECT TenH
FROM HANGHOA
WHERE DonGia BETWEEN 20000 AND 50000
--6. Cho biết MaHD, MaH, SoLuong có số lượng bán >10.
SELECT *
FROM CHITIETHD
WHERE SoLuong > 10

/* Kết nối 2 hay nhiều bảng
7. Cho biết MaHD, MaH, TenH, DonGia, SoLuong, ThanhTien của hoá đơn 001. */
SELECT a.MaHD, b.MaH, TenH, DonGia, SoLuong, DonGia*SoLuong AS ThanhTien
FROM CHITIETHD a 
INNER JOIN HANGHOA b ON a.MaH = b.MaH
WHERE a.MaHD ='001'
--8. Cho biết MaHD, MaH, TenH, DonGia, SoLuong, ThanhTien có Thành tiền từ 1 triệu đến 2 triệu. 
SELECT a.MaHD, b.MaH, TenH, DonGia, SoLuong, DonGia*SoLuong AS ThanhTien
FROM CHITIETHD a 
INNER JOIN HANGHOA b ON a.MaH = b.MaH
WHERE DonGia*SoLuong BETWEEN 1000000 AND 2000000
--9. Cho biết thông tin khách hàng không mua hàng vào tháng 6. 
SELECT *
FROM KhachHang
WHERE MaKH NOT IN (SELECT DISTINCT MaKH FROM HOADON WHERE MONTH(NgayLapHD) = 6 )
--10. Cho biết MaHD, NgayLapHD, MaH, TenH, DonGia, SoLuong, ThanhTien bán vào tháng 6 
SELECT a.MaHD, NgayLapHD, b.MaH, TenH, DonGia, SoLuong, DonGia*SoLuong AS ThanhTien
FROM CHITIETHD a 
INNER JOIN HANGHOA b ON a.MaH = b.MaH
INNER JOIN HOADON c ON a.MaHD=c.MaHD
WHERE MONTH(NgayLapHD) = 6
--11. Cho biết danh sách các mặt hàng đã bán được. 
SELECT DISTINCT CHITIETHD.MaH, TenH
FROM HANGHOA INNER JOIN CHITIETHD ON HANGHOA.MaH=CHITIETHD.MaH


------DẠNG 2: CÂU LỆNH TRUY VẤN CÓ PHÂN NHÓM--------
--1. Cho biết MaKH, TenKH, Tổng Thành tiền của từng khách hàng. 
SELECT KHACHHANG.MaKH, TenKH, SUM(DonGia*SoLuong) AS Total
FROM CHITIETHD INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
               INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
               INNER JOIN KHACHHANG ON HOADON.MaKH = KHACHHANG.MaKH
GROUP BY KHACHHANG.MaKH, TenKH
--2. Cho biết MaKH, TenKH, Tổng Thành tiền của khách hàng VIP. 
SELECT KHACHHANG.MaKH, TenKH, SUM(DonGia*SoLuong) AS Total
FROM CHITIETHD INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
               INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
               INNER JOIN KHACHHANG ON HOADON.MaKH = KHACHHANG.MaKH
WHERE LoaiKH = 'VIP'
GROUP BY KHACHHANG.MaKH, TenKH
--3. Cho biết MaKH, TenKH, Tổng Thành tiền của từng khách hàng có Tổng thành tiền mua được >=20 triệu. 
SELECT KHACHHANG.MaKH, TenKH, SUM(DonGia*SoLuong) AS Total
FROM CHITIETHD INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
               INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
               INNER JOIN KHACHHANG ON HOADON.MaKH = KHACHHANG.MaKH
GROUP BY KHACHHANG.MaKH, TenKH HAVING SUM(DonGia*SoLuong) >= 20000000
--4. Cho biết MaH, TenH, Tổng số lượng của từng mặt hàng. 
SELECT HANGHOA.MaH, TenH, SUM(SoLuong) AS Total
FROM CHITIETHD INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
GROUP BY HANGHOA.MaH, TenH
--5. Cho biết MaHD, Tổng thành tiền của những hoá đơn có tổng thành tiền lớn hơn 5 triệu. 
SELECT MaHD, SUM(DonGia*SoLuong) AS TotalSales
FROM CHITIETHD INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
GROUP BY MaHD HAVING SUM(DonGia*SoLuong) > 5000000
--6. Cho biết hoá đơn bán ít nhất hai mặt hàng H001 và H002 
SELECT MaHD
FROM CHITIETHD
WHERE MaH IN ('H001','H002')
GROUP BY MaHD HAVING COUNT(DISTINCT MaH) = 2
--7. Cho biết MaKH mua tất các các mặt hàng bánh. 
SELECT DISTINCT HOADON.MaKH
FROM HOADON INNER JOIN CHITIETHD ON HOADON.MaHD = CHITIETHD.MaHD
            INNER JOIN HANGHOA ON CHITIETHD.MaH = HANGHOA.MaH
WHERE HANGHOA.TenH LIKE N'Bánh%'
GROUP BY HOADON.MaKH
--8. Đếm số hoá đơn của mỗi khách hàng. 
SELECT KHACHHANG.MaKH, TenKH, COUNT(MaHD) AS TongHD
FROM HOADON INNER JOIN KHACHHANG ON HOADON.MaKH=KHACHHANG.MaKH
GROUP BY KHACHHANG.MaKH, TenKH
--9. Cho biết Cho biết MaHD, Tổng thành tiền, Khuyến mãi 5% cho những hoá đơn có tổng thành tiền lớn hơn 500 nghìn.
SELECT MaHD, SUM(DonGia*SoLuong) AS TongThanhTien,
CASE 
        WHEN SUM(DonGia * SoLuong) > 500000 THEN SUM(DonGia * SoLuong) * 0.95 
        ELSE SUM(DonGia * SoLuong) 
END AS KhuyenMai
FROM CHITIETHD INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
GROUP BY MaHD 
--10. Cho biết thông tin khách hàng VIP có tổng thành tiến trong năm 2018 nhỏ hơn 20 triệu. 
SELECT KHACHHANG.MaKH, TenKH, DienThoai, SUM(DonGia*SoLuong) AS TotalSales 
FROM CHITIETHD INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
               INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
               INNER JOIN KHACHHANG ON HOADON.MaKH = KHACHHANG.MaKH
WHERE LoaiKH = 'VIP' AND YEAR(NgayLapHD) = '2018'
GROUP BY KHACHHANG.MaKH, TenKH, DienThoai HAVING SUM(DonGia*SoLuong) < 20000000
--11. Cho biết hoá đơn có tổng trị giá lớn nhất gồm các thông tin: Số hoá đơn, ngày bán, tên khách hàng, địa chỉ khách hàng, tổng trị giá của hoá đơn. 
SELECT TOP 1
    CHITIETHD.MaHD, NgayLapHD, TenKH, DiaChi, SUM(DonGia*SoLuong) AS TongTriGia
FROM CHITIETHD INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
               INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
               INNER JOIN KHACHHANG ON HOADON.MaKH=KHACHHANG.MaKH
GROUP BY CHITIETHD.MaHD, NgayLapHD, TenKH, DiaChi
ORDER BY TongTriGia DESC 
--12. Cho biết hoá đơn có tổng trị giá lớn nhất trong tháng 5/2018 gồm các thông tin: Số hoá đơn, ngày, tên khách hàng, địa chỉ khách hàng, tổng trị giá của hoá đơn. 
SELECT TOP 1
    CHITIETHD.MaHD, NgayLapHD, TenKH, DiaChi, SUM(DonGia*SoLuong) AS TongTriGia
FROM CHITIETHD INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
               INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
               INNER JOIN KHACHHANG ON HOADON.MaKH=KHACHHANG.MaKH
WHERE MONTH(NgayLapHD) = '5'
GROUP BY CHITIETHD.MaHD, NgayLapHD, TenKH, DiaChi
ORDER BY TongTriGia DESC 
--13. Cho biết hoá đơn có tổng trị giá nhỏ nhất gồm các thông tin: Số hoá đơn, ngày, tên khách hàng, địa chỉ khách hàng, tổng trị giá của hoá đơn. 
SELECT TOP 1
    CHITIETHD.MaHD, NgayLapHD, TenKH, DiaChi, SUM(DonGia*SoLuong) AS TongTriGia
FROM CHITIETHD INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
               INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
               INNER JOIN KHACHHANG ON HOADON.MaKH=KHACHHANG.MaKH
GROUP BY CHITIETHD.MaHD, NgayLapHD, TenKH, DiaChi
ORDER BY TongTriGia ASC 
--14. Cho biết các thông tin của khách hàng có số lượng hoá đơn mua hàng nhiều nhất. 
SELECT TOP 1
    CHITIETHD.MaHD, NgayLapHD, TenKH, DiaChi, COUNT(CHITIETHD.MaHD) AS SoHD
FROM CHITIETHD INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
               INNER JOIN KHACHHANG ON HOADON.MaKH=KHACHHANG.MaKH
GROUP BY CHITIETHD.MaHD, NgayLapHD, TenKH, DiaChi
ORDER BY SoHD DESC  
--15. Cho biết các thông tin của khách hàng có số lượng hàng mua nhiều nhất. 
SELECT TOP 1
    CHITIETHD.MaHD, NgayLapHD, TenKH, DiaChi, SUM(SoLuong) AS SoLuongH
FROM CHITIETHD INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
               INNER JOIN KHACHHANG ON HOADON.MaKH=KHACHHANG.MaKH
GROUP BY CHITIETHD.MaHD, NgayLapHD, TenKH, DiaChi
ORDER BY SoLuongH DESC
--16. Cho biết các thông tin về các mặt hàng mà được bán trong nhiều hoá đơn nhất.
SELECT HANGHOA.MaH, TenH, DonViTinh, COUNT(DISTINCT MaHD) AS SLHD
FROM HANGHOA INNER JOIN CHITIETHD ON HANGHOA.MaH=CHITIETHD.MaH
GROUP BY HANGHOA.MaH, TenH, DonViTinh
ORDER BY SLHD DESC  
--17. Cho biết các thông tin về các mặt hàng mà được bán nhiều nhất.
SELECT HANGHOA.MaH, TenH, DonViTinh, SUM(SoLuong) AS slban
FROM HANGHOA INNER JOIN CHITIETHD ON HANGHOA.MaH=CHITIETHD.MaH
GROUP BY HANGHOA.MaH, TenH, DonViTinh
ORDER BY slban DESC  


-------DẠNG 3: CÂU LỆNH TRUY VẤN VỚI CÂU TRÚC LỒNG NHAU-------
--1. Cho biết MaH, TenH chưa được bán. 
SELECT MaH, TenH
FROM HANGHOA
WHERE MaH NOT IN (SELECT MaH FROM CHITIETHD)
--2. Cho biết thông tin khách hàng chưa mua hàng vào tháng 5 
SELECT MaKH, TenKh, DiaChi, DienThoai
FROM KHACHHANG
WHERE MaKH NOT IN 
(SELECT MaKH FROM HOADON WHERE MONTH(NgayLapHD)=5)
--3. Cho biết thông tin mặt hàng chưa được bán vào tháng 2. 
SELECT MaH, TenH, DonViTinh
FROM HANGHOA
WHERE MaH NOT IN (SELECT DISTINCT MaH FROM CHITIETHD CTHD
        INNER JOIN HOADON HD ON CTHD.MaHD = HD.MaHD
        WHERE MONTH(HD.NgayLapHD) = 2 )
--4. Cho biết TenKH có mua mặt hàng BÁNH.
SELECT DISTINCT TenKH
FROM KHACHHANG a INNER JOIN HOADON b ON a.MaKH=b.MaKH
                INNER JOIN CHITIETHD c ON b.MaHD=c.MaHD
                INNER JOIN HANGHOA d ON c.MaH=d.MaH
WHERE d.TenH LIKE N'Bánh%'
