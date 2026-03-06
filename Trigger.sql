USE QLBH
GO
--1. Thực hiện việc kiểm tra rằng buộc khoá ngoại ở bảng HOADON và CHITIETHD. 
CREATE TRIGGER trg_CheckForeignKey
ON CHITIETHD
AFTER INSERT
AS BEGIN
    IF NOT EXISTS (SELECT 1 FROM HOADON
                    WHERE HOADON.MaHD IN (SELECT MaHD FROM INSERTED)) 
    BEGIN
        RAISERROR ('Khóa ngoại không tồn tại trong bảng HOADON.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END


--2. Không cho phép cascade delete trong các rằng buộc khoá ngoại. Ví dụ không cho phép xoá các CTHOADON nào có SOHD còn trong bảng HOADON. 
USE QLBH 
GO 

CREATE TRIGGER trg_CascadeDelete
ON HOADON 
INSTEAD OF DELETE
AS BEGIN
    IF EXISTS (SELECT 1 FROM DELETED d JOIN CHITIETHD c ON d.MaHD = c.MaHD)
    BEGIN
        RAISERROR ('Không thể xóa HOADON vì vẫn còn liên kết với CHITIETHD.', 16, 1)
        ROLLBACK TRANSACTION;
    END
    ELSE BEGIN
        DELETE FROM HOADON
        WHERE MaHD IN (SELECT MaHD FROM DELETED);
    END
END


--3. Không cho phép user nhập vào hai mặt hàng có cùng tên. 
USE QLBH 
GO 

CREATE TRIGGER trg_DuplicateName
ON HANGHOA
AFTER INSERT 
AS BEGIN
    IF EXISTS (SELECT 1 FROM HANGHOA m JOIN INSERTED i ON m.TenH = i.TenH)
    BEGIN
        PRINT N'Không thể nhập mặt hàng với tên trùng lặp' 
        ROLLBACK TRANSACTION
    END
    ELSE
    BEGIN
        INSERT INTO HANGHOA 
        SELECT MaH, TenH, DonViTinh, DonGia
        FROM INSERTED;
    END
END


--4. Khi user đặt hàng thì KHUYENMAI là 5% nếu SL >100, 10% nếu SL >500. 
USE QLBH 
GO 

CREATE TRIGGER trg_Discount
ON CHITIETHD
AFTER INSERT 
AS BEGIN
    INSERT INTO DONHANG (SoLuong, KhuyenMai)
    SELECT SoLuong,
        CASE 
            WHEN SoLuong > 500 THEN 10  
            WHEN SoLuong > 100 THEN 5   
            ELSE 0                 
        END AS KhuyenMai
    FROM INSERTED;
END


--5. Không cho phép user xoá một lúc nhiều hơn một mặt hàng. 
USE QLBH 
GO 

CREATE TRIGGER trg_MultipleDeletes
ON HANGHOA
FOR DELETE
AS BEGIN
    IF (SELECT COUNT(*) FROM DELETED) > 1
    BEGIN
        PRINT N'Không thể xóa nhiều hơn một mặt hàng cùng lúc.'
        ROLLBACK TRANSACTION
    END
    ELSE
    BEGIN
        DELETE FROM HANGHOA
        WHERE MaH IN (SELECT MaH FROM DELETED);
    END
END


--6. Chỉ bán mặt hàng BÁNH với số lượng là bội số của 10.
USE QLBH
GO 

CREATE TRIGGER trg_CheckMultiple
ON HANGHOA
AFTER INSERT
AS BEGIN
    IF EXISTS (SELECT 1 FROM INSERTED WHERE TenH LIKE N'Bánh%' AND DonGia % 10 <> 0)
    BEGIN
        PRINT N'Số lượng mặt hàng "BÁNH" phải là bội số của 10'
        ROLLBACK TRANSACTION
    END
    ELSE
    BEGIN
        INSERT INTO HANGHOA (TenH)
        SELECT TenH
        FROM INSERTED
    END
END
