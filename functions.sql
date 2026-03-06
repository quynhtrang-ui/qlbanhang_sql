--DẠNG 1: HÀM
--1. Viết hàm TACHHODEM dùng để tách họ đệm từ chuỗi Họ tên. Chẳng hạn: Nguyễn Thị Thuỳ -> Nguyễn Thị 
CREATE FUNCTION TACHHODEM (@ht nvarchar(100))
RETURNS nvarchar(100)
AS BEGIN 
    DECLARE @hodem nvarchar(100)
    DECLARE @l int = LEN(@ht) - CHARINDEX(' ', REVERSE(@ht))
    SET @hodem = LEFT(@ht, @l)   
    RETURN @hodem
END
--Gọi hàm
SELECT dbo.TACHHODEM(N'Lê Quỳnh Trang')

--2. Viết hàm TACHHO dùng để tách họ từ chuỗi Họ tên,  Chẳng hạn: Nguyễn Thị Thuỳ -> Nguyễn 
CREATE FUNCTION TACHHO (@ht nvarchar(100))
RETURNS nvarchar(100)
AS BEGIN 
    DECLARE @ho nvarchar(10)   
    DECLARE @vitri int = CHARINDEX(' ', @ht)
    IF @vitri > 0
        SET @ho = LEFT(@ht, @vitri - 1)
    ELSE
        SET @ho = @ht  
    RETURN @ho
END
--Gọi hàm
SELECT dbo.TACHHO(N'Lê Quỳnh Trang')

--3. Viết hàm đọc số có 3 chữ số thành chữ tương ứng  
CREATE FUNCTION docso(@so int)
RETURNS nvarchar(100)
AS
BEGIN
    DECLARE @ketqua NVARCHAR(100)
    DECLARE @tram int, @chuc int, @dvi int
    SET @tram = @So / 100
    SET @chuc = (@So % 100) / 10
    SET @dvi = @So % 10
    SET @ketqua = ''
    SET @ketqua = @ketqua +
        CASE @tram
            WHEN 1 THEN N'Một trăm'
            WHEN 2 THEN N'Hai trăm'
            WHEN 3 THEN N'Ba trăm'
            WHEN 4 THEN N'Bốn trăm'
            WHEN 5 THEN N'Năm trăm'
            WHEN 6 THEN N'Sáu trăm'
            WHEN 7 THEN N'Bảy trăm'
            WHEN 8 THEN N'Tám trăm'
            WHEN 9 THEN N'Chín trăm'
            ELSE ''
        END
    SET @ketqua = @ketqua +
        CASE 
            WHEN @chuc = 0 AND @dvi > 0 THEN N' lẻ'
            WHEN @chuc = 1 THEN N' mười'
            WHEN @chuc > 1 THEN N' ' +
                CASE @chuc
                    WHEN 2 THEN N'Hai mươi'
                    WHEN 3 THEN N'Ba mươi'
                    WHEN 4 THEN N'Bốn mươi'
                    WHEN 5 THEN N'Năm mươi'
                    WHEN 6 THEN N'Sáu mươi'
                    WHEN 7 THEN N'Bảy mươi'
                    WHEN 8 THEN N'Tám mươi'
                    WHEN 9 THEN N'Chín mươi'
                    ELSE ''
                END
            ELSE ''
        END
    SET @ketqua = @ketqua +
        CASE @dvi
            WHEN 1 THEN N' một'
            WHEN 2 THEN N' hai'
            WHEN 3 THEN N' ba'
            WHEN 4 THEN N' bốn'
            WHEN 5 THEN N' năm'
            WHEN 6 THEN N' sáu'
            WHEN 7 THEN N' bảy'
            WHEN 8 THEN N' tám'
            WHEN 9 THEN N' chín'
            ELSE ''
        END
    RETURN LTRIM(@ketqua) 
END
--Gọi hàm
SELECT dbo.docso(509)
SELECT dbo.docso(253)

--4. Viết hàm đọc số có 12 chữ số thành chữ tương ứng. 
CREATE FUNCTION dbo.DOC12SO (@num bigint)
RETURNS nvarchar(500)
AS BEGIN
    DECLARE @result nvarchar(500) = ''
    DECLARE @billion int, @million int, @thousand int, @hundred int
    SET @billion = @num / 1000000000
    SET @million = (@num % 1000000000) / 1000000
    SET @thousand = (@num % 1000000) / 1000
    SET @hundred = @num % 1000
    IF @billion > 0
        SET @result = dbo.DOC12SO(@billion) + N' tỷ '
    IF @million > 0
        SET @result = @result + dbo.DOC12SO(@million) + N' triệu '
    IF @thousand > 0
        SET @result = @result + dbo.DOC12SO(@thousand) + N' nghìn '
    IF @hundred > 0
        SET @result = @result + dbo.DOC12SO(@hundred)
    RETURN LTRIM(RTRIM(@result))
END
--Gọi hàm
SELECT dbo.DocSo12So(123456789012) 
SELECT dbo.DocSo12So(100200300400) 

--5. Viết hàm tính doanh thu cuả năm chỉ định 
USE QLBH
GO

CREATE FUNCTION Doanhthunam (@nam int)
RETURNS DECIMAL(18, 2)
AS BEGIN
    DECLARE @doanhthu DECIMAL(18, 2)
    SELECT @doanhthu = SUM(SoLuong*DonGia)
    FROM CHITIETHD INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
                   INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
    WHERE YEAR(NgayLapHD) = @Nam
    RETURN ISNULL(@doanhthu, 0)
END
--Gọi hàm
SELECT dbo.Doanhthunam(2018) as Doanhthu

--6. Viết  hàm tính doanh thu cuả tháng chỉ định 
USE QLBH 
GO

CREATE FUNCTION Doanhthuthang (@thang int)
RETURNS DECIMAL(18, 2)
AS BEGIN
    DECLARE @doanhthu DECIMAL(18, 2)
    SELECT @doanhthu = SUM(SoLuong*DonGia)
    FROM CHITIETHD INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
                   INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
    WHERE MONTH(NgayLapHD) = @thang
    RETURN ISNULL(@doanhthu, 0)
END
--Gọi hàm
SELECT dbo.Doanhthuthang(3)
SELECT dbo.Doanhthuthang(5)

--7. Viết hàm tính doanh thu của khách hàng chỉ định 
USE QLBH
GO

CREATE FUNCTION customerstotalsales (@makh varchar(20))
RETURNS DECIMAL(18, 2)
AS BEGIN
    DECLARE @doanhthu DECIMAL(18, 2)
    SELECT @doanhthu = SUM(SoLuong*DonGia)
    FROM CHITIETHD INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
                   INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
                INNER JOIN KHACHHANG ON KHACHHANG.MaKH = HOADON.MaKH
    WHERE KHACHHANG.MaKH=@makh
    RETURN ISNULL(@doanhthu, 0)
END 
--Gọi hàm
SELECT dbo.customerstotalsales('KH001')
SELECT dbo.customerstotalsales('KH003')

--8. Viết hàm tính tổng số lượng bán được cho từng mặt hàng chỉ định và tháng chỉ định, nếu tháng không nhập vào tức là tính tất cả các tháng. 
USE QLBH
GO

CREATE FUNCTION SoLuongBan (@mah varchar(20), @thang int = NULL )
RETURNS int
AS BEGIN
    DECLARE @tongsl int
    SELECT @tongsl = SUM(SoLuong)
    FROM CHITIETHD INNER JOIN HOADON ON CHITIETHD.MaHD = HOADON.MaHD
    WHERE MaH = @mah AND MONTH(NgayLapHD) = @thang
     RETURN ISNULL(@tongsl, 0)
END
--Gọi hàm
SELECT dbo.SoLuongBan('H001',2)
SELECT dbo.SoLuongBan('H003',5)


---DẠNG 2: THỦ TỤC
--1.Hiển thị danh các khách hàng đã mua hàng trong ngày chỉ định (ngày là tham số truyền vào) 
USE QLBH
GO

CREATE PROCEDURE HienThiTheoNgay @ngay datetime
AS BEGIN
    SELECT DISTINCT KHACHHANG.MaKH, TenKH, DiaChi, DienThoai
    FROM KHACHHANG
    INNER JOIN HOADON ON KHACHHANG.MaKH = HOADON.MaKH
    WHERE NgayLapHD = @ngay
END
-- Gọi thủ tục
EXEC HienThiTheoNgay'2018-02-01'

--2. Hiển thị danh sách 5 khách hàng  có tổng trị giá các đơn hàng lớn nhất. 
USE QLBH
GO 

CREATE PROCEDURE Top5KhachHang
AS BEGIN
    SELECT TOP 5 KHACHHANG.MaKH, TenKH, SUM(SoLuong * DonGia) AS TongTriGia
     FROM CHITIETHD INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
                    INNER JOIN HOADON ON CHITIETHD.MaHD=HOADON.MaHD
                    INNER JOIN KHACHHANG ON KHACHHANG.MaKH = HOADON.MaKH
    GROUP BY KHACHHANG.MaKH, TenKH
    ORDER BY TongTriGia DESC
END
-- Gọi thủ tục
EXEC Top5KhachHang

--3. Hiển thị danh sách 10 mặt hàng có số lượng bán lớn nhất. 
USE QLBH
GO 

CREATE PROCEDURE Top10MaHang 
AS BEGIN
    SELECT TOP 10 HANGHOA.MaH, TenH, SUM(SoLuong) AS SoLuongBan
    FROM HANGHOA INNER JOIN CHITIETHD ON HANGHOA.MaH=CHITIETHD.MaH
    GROUP BY HANGHOA.MaH, TenH
    ORDER BY SoLuongBan DESC
END
-- Gọi thủ tục
EXEC Top10MaHang

--4. Cập nhật cột Khuyến mãi như sau: Khuyến mãi 5% thành tiền nếu SoLuong >10, 10% thành tiền nếu SoLuong >50. 
USE QLBH 
GO

CREATE PROCEDURE KhuyenMai
AS BEGIN
    UPDATE CHITIETHD
    SET KhuyenMai= CASE 
                        WHEN SoLuong > 50 THEN (DonGia * SoLuong) * 0.1
                        WHEN SoLuong > 10 THEN (DonGia * SoLuong) * 0.05
                        ELSE 0
                   END
    FROM CHITIETHD
    INNER JOIN HANGHOA ON CHITIETHD.MaH = HANGHOA.MaH;
END
-- Gọi thủ tục
EXEC KhuyenMai
SELECT * FROM CHITIETHD

--5. Tính trị giá cho mỗi hoá đơn. 
CREATE PROCEDURE TinhTriGiaHoaDon
AS BEGIN
    UPDATE HOADON
    SET TriGia = (SELECT SUM(DonGia * SoLuong) FROM CHITIETHD
                INNER JOIN HANGHOA ON CHITIETHD.MaH=HANGHOA.MaH
                WHERE CHITIETHD.MaHD = HOADON.MaHD)
END
--Gọi thủ tục
EXEC TinhTriGiaHoaDon
SELECT * FROM HOADON

--6. Cập nhật cho cột Loại khách hàng: là VIP nếu tổng thành tiền trong năm lớn hơn hoặc bằng 20 triệu.
USE QLBH
GO

CREATE PROCEDURE LoaiKhachHang
AS BEGIN
    UPDATE KHACHHANG
    SET LoaiKH = 'VIP'
    WHERE KHACHHANG.MaKH IN (SELECT MaKH 
                            FROM HOADON INNER JOIN CHITIETHD ON HOADON.MaHD = CHITIETHD.MaHD
                                        INNER JOIN HANGHOA ON CHITIETHD.MaH = HANGHOA.MaH
                            WHERE YEAR(NgayLapHD) = 2018
                            GROUP BY MaKH HAVING SUM(DonGia * SoLuong) >= 20000000)
END
--Gọi thủ tục
EXEC LoaiKhachHang
SELECT * FROM KHACHHANG
