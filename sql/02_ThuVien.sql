-- Bài 4, 5: lược đồ thư viện thứ nhất.
IF DB_ID(N'DBMS26_ThuVien') IS NULL CREATE DATABASE DBMS26_ThuVien;
GO
USE DBMS26_ThuVien;
GO
IF OBJECT_ID('dbo.DocGia','U') IS NULL
BEGIN
    CREATE TABLE DocGia(ma_DocGia INT PRIMARY KEY, ho NVARCHAR(30), tenlot NVARCHAR(40), ten NVARCHAR(30), ngaysinh DATE);
    CREATE TABLE Nguoilon(ma_DocGia INT PRIMARY KEY REFERENCES DocGia, sonha NVARCHAR(20), duong NVARCHAR(80), quan NVARCHAR(50), dienthoai VARCHAR(15), han_sd DATE);
    CREATE TABLE Treem(ma_DocGia INT PRIMARY KEY REFERENCES DocGia, ma_DocGia_nguoilon INT NOT NULL REFERENCES Nguoilon);
    CREATE TABLE Tuasach(ma_tuasach INT PRIMARY KEY, tuasach NVARCHAR(150) NOT NULL, tacgia NVARCHAR(100), tomtat NVARCHAR(500));
    CREATE TABLE Dausach(isbn VARCHAR(20) PRIMARY KEY, ma_tuasach INT NOT NULL REFERENCES Tuasach, ngonngu NVARCHAR(30), bia NVARCHAR(30), trangthai VARCHAR(3) NOT NULL CHECK(trangthai IN ('yes','no')));
    CREATE TABLE Cuonsach(isbn VARCHAR(20) REFERENCES Dausach, ma_cuonsach INT, tinhtrang VARCHAR(3) NOT NULL CHECK(tinhtrang IN ('yes','no')), PRIMARY KEY(isbn,ma_cuonsach));
    CREATE TABLE DangKy(isbn VARCHAR(20) REFERENCES Dausach, ma_DocGia INT REFERENCES DocGia, ngay_dk DATE, ghichu NVARCHAR(200), PRIMARY KEY(isbn,ma_DocGia));
    CREATE TABLE Muon(isbn VARCHAR(20),ma_cuonsach INT,ma_DocGia INT NOT NULL REFERENCES DocGia,ngay_muon DATE NOT NULL,ngay_hethan DATE NOT NULL,CHECK(ngay_hethan>=ngay_muon),PRIMARY KEY(isbn,ma_cuonsach),FOREIGN KEY(isbn,ma_cuonsach) REFERENCES Cuonsach);
    CREATE TABLE QuaTrinhMuon(isbn VARCHAR(20),ma_cuonsach INT,ngay_muon DATE,ma_DocGia INT REFERENCES DocGia,ngay_hethan DATE,ngay_tra DATE,tien_muon DECIMAL(12,2),tien_datra DECIMAL(12,2),tien_datcoc DECIMAL(12,2),ghichu NVARCHAR(200),PRIMARY KEY(isbn,ma_cuonsach,ngay_muon),FOREIGN KEY(isbn,ma_cuonsach) REFERENCES Cuonsach);
    INSERT DocGia VALUES(1,N'Nguyễn',N'Văn',N'An','19800101'),(2,N'Trần',N'Thị',N'Bình','19900101'),(3,N'Nguyễn',N'Minh',N'Chi','20150101'),(4,N'Lê',N'Văn',N'Dũng','19950101');
    INSERT Nguoilon VALUES(1,N'1',N'Võ Văn Ngân',N'Thủ Đức','0900000001',DATEADD(year,1,GETDATE())),(2,N'2',N'Đường A',N'Thủ Đức','0900000002',DATEADD(year,1,GETDATE())),(4,N'4',N'Đường B',N'Thủ Đức','0900000004',DATEADD(year,1,GETDATE()));
    INSERT Treem VALUES(3,1);
    INSERT Tuasach VALUES(1,N'Nhập môn SQL',N'Tác giả A',N'Dữ liệu mẫu'),(2,N'Lập trình C#',N'Tác giả B',N'Dữ liệu mẫu'),(3,N'Thuật toán',N'Tác giả C',N'Dữ liệu mẫu');
    INSERT Dausach VALUES('ISBN01',1,N'Việt',N'Mềm','yes'),('ISBN02',2,N'Việt',N'Cứng','no'),('ISBN03',3,N'Việt',N'Mềm','yes');
    INSERT Cuonsach VALUES('ISBN01',1,'no'),('ISBN01',2,'yes'),('ISBN02',1,'no'),('ISBN02',2,'no'),('ISBN03',1,'yes'),('ISBN03',2,'yes');
    INSERT Muon VALUES('ISBN01',1,1,DATEADD(day,-40,GETDATE()),DATEADD(day,-20,GETDATE())),('ISBN02',1,3,DATEADD(day,-2,GETDATE()),DATEADD(day,12,GETDATE())),('ISBN02',2,2,DATEADD(day,-3,GETDATE()),DATEADD(day,10,GETDATE()));
END;
GO
CREATE OR ALTER PROCEDURE dbo.sp_ThongtinDocGia @ma_DocGia INT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS(SELECT 1 FROM Nguoilon WHERE ma_DocGia=@ma_DocGia)
        SELECT d.*,n.sonha,n.duong,n.quan,n.dienthoai,n.han_sd FROM DocGia d JOIN Nguoilon n ON d.ma_DocGia=n.ma_DocGia WHERE d.ma_DocGia=@ma_DocGia;
    ELSE IF EXISTS(SELECT 1 FROM Treem WHERE ma_DocGia=@ma_DocGia)
        SELECT d.*,t.ma_DocGia_nguoilon FROM DocGia d JOIN Treem t ON d.ma_DocGia=t.ma_DocGia WHERE d.ma_DocGia=@ma_DocGia;
    ELSE SELECT N'Không tìm thấy độc giả hợp lệ' AS ThongBao;
END;
GO
CREATE OR ALTER PROCEDURE dbo.sp_ThongtinDausach @isbn VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT d.*,t.tuasach,t.tacgia,t.tomtat,
        (SELECT COUNT(*) FROM Cuonsach c WHERE c.isbn=d.isbn AND c.tinhtrang='yes') AS SoLuongChuaMuon
    FROM Dausach d JOIN Tuasach t ON d.ma_tuasach=t.ma_tuasach WHERE d.isbn=@isbn;
END;
GO
CREATE OR ALTER PROCEDURE dbo.sp_ThongtinNguoilonDangmuon
AS
SELECT d.*,n.sonha,n.duong,n.quan,n.dienthoai,n.han_sd
FROM DocGia d JOIN Nguoilon n ON d.ma_DocGia=n.ma_DocGia
WHERE EXISTS(SELECT 1 FROM Muon m WHERE m.ma_DocGia=d.ma_DocGia);
GO
CREATE OR ALTER PROCEDURE dbo.sp_ThongtinNguoilonQuahan
AS
SELECT d.*,n.sonha,n.duong,n.quan,n.dienthoai,n.han_sd
FROM DocGia d JOIN Nguoilon n ON d.ma_DocGia=n.ma_DocGia
WHERE EXISTS(SELECT 1 FROM Muon m WHERE m.ma_DocGia=d.ma_DocGia AND DATEDIFF(day,m.ngay_hethan,GETDATE())>=14);
GO
CREATE OR ALTER PROCEDURE dbo.sp_DocGiaCoTreEmMuon
AS
SELECT d.*,n.sonha,n.duong,n.quan,n.dienthoai,n.han_sd,t.ma_DocGia AS MaTreEm, e.ten AS TenTreEm
FROM DocGia d JOIN Nguoilon n ON d.ma_DocGia=n.ma_DocGia
JOIN Treem t ON t.ma_DocGia_nguoilon=d.ma_DocGia JOIN DocGia e ON e.ma_DocGia=t.ma_DocGia
WHERE EXISTS(SELECT 1 FROM Muon m WHERE m.ma_DocGia=d.ma_DocGia)
AND EXISTS(SELECT 1 FROM Muon m WHERE m.ma_DocGia=t.ma_DocGia);
GO
CREATE OR ALTER TRIGGER dbo.tg_delMuon ON dbo.Muon AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE c SET tinhtrang='yes' FROM Cuonsach c JOIN deleted d ON c.isbn=d.isbn AND c.ma_cuonsach=d.ma_cuonsach;
    PRINT N'Đã trả sách, cập nhật tình trạng yes';
END;
GO
CREATE OR ALTER TRIGGER dbo.tg_insMuon ON dbo.Muon AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS(SELECT 1 FROM inserted i JOIN Cuonsach c ON c.isbn=i.isbn AND c.ma_cuonsach=i.ma_cuonsach WHERE c.tinhtrang<>'yes')
        THROW 51001,N'Cuốn sách không còn sẵn để mượn',1;
    UPDATE c SET tinhtrang='no' FROM Cuonsach c JOIN inserted i ON c.isbn=i.isbn AND c.ma_cuonsach=i.ma_cuonsach;
    PRINT N'Đã mượn sách, cập nhật tình trạng no';
END;
GO
CREATE OR ALTER TRIGGER dbo.tg_updCuonSach ON dbo.Cuonsach AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(tinhtrang)
    BEGIN
        UPDATE d SET trangthai=CASE WHEN EXISTS(SELECT 1 FROM Cuonsach c WHERE c.isbn=d.isbn AND c.tinhtrang='yes') THEN 'yes' ELSE 'no' END
        FROM Dausach d WHERE EXISTS(SELECT 1 FROM inserted i WHERE i.isbn=d.isbn);
        PRINT N'Đã cập nhật trạng thái đầu sách';
    END;
END;
GO
CREATE OR ALTER TRIGGER dbo.tg_InfThongBao ON dbo.Tuasach AFTER INSERT,UPDATE
AS
BEGIN
    IF EXISTS(SELECT 1 FROM inserted)
        PRINT N'Đã thêm mới tựa sách';
END;
GO
-- Các thủ tục kiểm thử trigger: trả kết quả và rollback, giữ dữ liệu mẫu.
CREATE OR ALTER PROCEDURE dbo.demo_5a
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRAN;
    BEGIN TRY
        DELETE FROM Muon WHERE isbn='ISBN02' AND ma_cuonsach=1;
        SELECT c.*,d.trangthai FROM Cuonsach c JOIN Dausach d ON d.isbn=c.isbn WHERE c.isbn='ISBN02';
        ROLLBACK;
    END TRY BEGIN CATCH IF @@TRANCOUNT>0 ROLLBACK; THROW; END CATCH;
END;
GO
CREATE OR ALTER PROCEDURE dbo.demo_5b
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRAN;
    BEGIN TRY
        INSERT Muon VALUES('ISBN01',2,1,GETDATE(),DATEADD(day,14,GETDATE()));
        SELECT c.*,d.trangthai FROM Cuonsach c JOIN Dausach d ON d.isbn=c.isbn WHERE c.isbn='ISBN01';
        ROLLBACK;
    END TRY BEGIN CATCH IF @@TRANCOUNT>0 ROLLBACK; THROW; END CATCH;
END;
GO
CREATE OR ALTER PROCEDURE dbo.demo_5c
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRAN;
    BEGIN TRY
        UPDATE Cuonsach SET tinhtrang='no' WHERE isbn='ISBN03';
        SELECT c.*,d.trangthai FROM Cuonsach c JOIN Dausach d ON d.isbn=c.isbn WHERE c.isbn='ISBN03';
        ROLLBACK;
    END TRY BEGIN CATCH IF @@TRANCOUNT>0 ROLLBACK; THROW; END CATCH;
END;
GO
CREATE OR ALTER PROCEDURE dbo.demo_5d
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRAN;
    BEGIN TRY
        INSERT Tuasach VALUES(999,N'Tựa sách thử',N'Tác giả thử',N'Test');
        UPDATE Tuasach SET tacgia=N'Tác giả đã sửa' WHERE ma_tuasach=999;
        UPDATE Tuasach SET tuasach=N'Tựa sách đã sửa' WHERE ma_tuasach=999;
        SELECT * FROM Tuasach WHERE ma_tuasach=999;
        ROLLBACK;
    END TRY BEGIN CATCH IF @@TRANCOUNT>0 ROLLBACK; THROW; END CATCH;
END;
GO
