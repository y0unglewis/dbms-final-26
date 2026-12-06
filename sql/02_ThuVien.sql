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
