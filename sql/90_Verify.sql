-- Chạy SAU 01–06, BaiTap/Bai01–Bai10 và 07 trên CSDL mẫu mới. THROW làm sqlcmd -b trả mã lỗi.
-- Các test chỉ đọc hoặc rollback; không thay đổi dữ liệu mẫu.
USE DBMS26_Utility;
GO
IF (SELECT COUNT(*) FROM dbo.fn_Fibonacci(93))<>93 THROW 52001,'Fibonacci count',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_Fibonacci(93) WHERE ViTri=92 AND GiaTri=7540113804746346429) THROW 52001,'Fibonacci F92',1;
IF EXISTS(SELECT 1 FROM dbo.fn_Fibonacci(0)) OR EXISTS(SELECT 1 FROM dbo.fn_Fibonacci(94)) THROW 52001,'Fibonacci bounds',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_GiaiPTBac2(1,-3,2) WHERE X1=2 AND X2=1) THROW 52002,'Quadratic roots',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_GiaiPTBac2(1,2,1) WHERE X1=-1 AND X2=-1) THROW 52002,'Double root',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_GiaiPTBac2(1,0,1) WHERE X1 IS NULL AND X2 IS NULL AND ThongBao=N'Vô nghiệm thực') THROW 52002,'Negative delta',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_GiaiPTBac2(0,2,-4) WHERE X1=2 AND X2 IS NULL) THROW 52002,'Linear case',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_GiaiPTBac2(0,0,0) WHERE ThongBao=N'Vô số nghiệm') THROW 52002,'Infinite roots',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_GiaiPTBac2(0,0,1) WHERE ThongBao=N'Vô nghiệm') THROW 52002,'No solution',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_GiaiPTBac2(1,0.000001,0) WHERE ThongBao=N'Hai nghiệm phân biệt') THROW 52002,'Small positive delta',1;
IF dbo.fn_TinhTuoi(2006)<>YEAR(GETDATE())-2006 OR dbo.fn_TinhTuoi(YEAR(GETDATE())+1) IS NOT NULL OR dbo.fn_TinhTuoi(0) IS NOT NULL THROW 52003,'Age',1;
PRINT 'PASS 1-3';
GO
USE DBMS26_ThuVien;
GO
EXEC dbo.sp_ThongtinDocGia 1;
EXEC dbo.sp_ThongtinDocGia 3;
EXEC dbo.sp_ThongtinDocGia 9999;
DECLARE @books TABLE(isbn VARCHAR(20),ma_tuasach INT,ngonngu NVARCHAR(30),bia NVARCHAR(30),trangthai VARCHAR(3),tuasach NVARCHAR(150),tacgia NVARCHAR(100),tomtat NVARCHAR(500),SoLuongChuaMuon INT);
INSERT @books EXEC dbo.sp_ThongtinDausach 'ISBN02';
IF NOT EXISTS(SELECT 1 FROM @books WHERE SoLuongChuaMuon=0) THROW 52004,'4b zero available',1;
DELETE @books;
INSERT @books EXEC dbo.sp_ThongtinDausach 'ISBN01';
IF NOT EXISTS(SELECT 1 FROM @books WHERE SoLuongChuaMuon=1) THROW 52004,'4b one available',1;
DECLARE @readers TABLE(ma_DocGia INT,ho NVARCHAR(30),tenlot NVARCHAR(40),ten NVARCHAR(30),ngaysinh DATE,sonha NVARCHAR(20),duong NVARCHAR(80),quan NVARCHAR(50),dienthoai VARCHAR(15),han_sd DATE);
INSERT @readers EXEC dbo.sp_ThongtinNguoilonDangmuon;
IF (SELECT COUNT(*) FROM @readers)<>9 OR EXISTS(SELECT 1 FROM @readers WHERE ma_DocGia IN (4,110)) THROW 52004,'4c',1;
DELETE @readers;
INSERT @readers EXEC dbo.sp_ThongtinNguoilonQuahan;
IF (SELECT COUNT(*) FROM @readers WHERE ma_DocGia BETWEEN 101 AND 107)<>3 OR EXISTS(SELECT 1 FROM @readers WHERE ma_DocGia BETWEEN 101 AND 104) OR (SELECT COUNT(*) FROM @readers WHERE ma_DocGia BETWEEN 105 AND 107)<>3 THROW 52004,'4d',1;
EXEC dbo.sp_DocGiaCoTreEmMuon; -- kỳ vọng người lớn 1 và trẻ 3
PRINT 'PASS 4 (4a/4e review output)';
GO
BEGIN TRAN;
DELETE FROM Muon WHERE isbn='ISBN02';
IF EXISTS(SELECT 1 FROM Cuonsach WHERE isbn='ISBN02' AND tinhtrang<>'yes') THROW 52005,'5a multirow',1;
IF NOT EXISTS(SELECT 1 FROM Dausach WHERE isbn='ISBN02' AND trangthai='yes') THROW 52005,'5c cascade',1;
ROLLBACK;
BEGIN TRAN;
INSERT Muon VALUES('ISBN03',1,1,GETDATE(),DATEADD(day,14,GETDATE())),('ISBN03',2,2,GETDATE(),DATEADD(day,14,GETDATE()));
IF EXISTS(SELECT 1 FROM Cuonsach WHERE isbn='ISBN03' AND tinhtrang<>'no') THROW 52005,'5b multirow',1;
IF NOT EXISTS(SELECT 1 FROM Dausach WHERE isbn='ISBN03' AND trangthai='no') THROW 52005,'5c all borrowed',1;
ROLLBACK;
EXEC dbo.demo_5a;
EXEC dbo.demo_5b;
EXEC dbo.demo_5c;
EXEC dbo.demo_5d; -- kiểm tra Messages có PRINT tiếng Việt
IF EXISTS(SELECT 1 FROM Tuasach WHERE ma_tuasach=999) THROW 52005,'5d rollback',1;
PRINT 'PASS 5 (PRINT review output)';
GO
USE DBMS26_ThongKeThuVien;
GO
IF (SELECT COUNT(*) FROM dbo.fn_6a())<>300 OR NOT EXISTS(SELECT 1 FROM dbo.fn_6a() WHERE MaSach=2 AND SoTacGia=2) THROW 52006,'6a',1;
IF (SELECT COUNT(*) FROM dbo.fn_6b())<>2 OR NOT EXISTS(SELECT 1 FROM dbo.fn_6b() WHERE MaDG=1 AND SoCuon=5) THROW 52006,'6b',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_6c() WHERE MaNXB=1 AND SoDauSach=100) OR NOT EXISTS(SELECT 1 FROM dbo.fn_6c() WHERE MaNXB=3 AND SoDauSach=0) THROW 52006,'6c',1;
IF (SELECT COUNT(*) FROM dbo.fn_6d())<>2 OR NOT EXISTS(SELECT 1 FROM dbo.fn_6d() WHERE MaNXB=1) THROW 52006,'6d',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_6e() WHERE MaNXB=1 AND SoTacGia=2) THROW 52006,'6e',1;
IF (SELECT COUNT(*) FROM dbo.fn_6f())<>2 OR NOT EXISTS(SELECT 1 FROM dbo.fn_6f() WHERE MaSach=2 AND SoTacGia=2) THROW 52006,'6f',1;
PRINT 'PASS 6';
GO
USE DBMS26_DeAn;
GO
IF dbo.fn_71('5')<>33333.33 OR dbo.fn_71('2') IS NOT NULL THROW 52007,'7.1',1;
IF dbo.fn_72('001')<>1350 OR dbo.fn_72('007')<>0 OR dbo.fn_72('999') IS NOT NULL THROW 52007,'7.2',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_73() WHERE MAPHG='5' AND LuongTrungBinh=33333.33) THROW 52007,'7.3',1;
IF EXISTS(SELECT 1 FROM (VALUES(0,0),(29,0),(30,500),(60,500),(61,1000),(99,1000),(100,1200),(149,1200),(150,1600)) v(Gio,Tien) WHERE dbo.fn_74(v.Gio)<>v.Tien) THROW 52007,'7.4',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_75() WHERE MAPHG='5' AND TongSoDuAn=2) THROW 52007,'7.5',1;
IF EXISTS(SELECT * FROM dbo.fn_76_Inline() EXCEPT SELECT * FROM dbo.fn_76_Multi()) OR EXISTS(SELECT * FROM dbo.fn_76_Multi() EXCEPT SELECT * FROM dbo.fn_76_Inline()) THROW 52007,'7.6 mismatch',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_76_Inline() WHERE MaNV='001' AND NguoiThan=2 AND TongLuongTB=33333.33) THROW 52007,'7.6',1;
IF (SELECT COUNT(*) FROM dbo.fn_81())<>3 THROW 52008,'8.1',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_82() WHERE MAPHG='5' AND SoNhanVien=2) THROW 52008,'8.2',1;
IF (SELECT COUNT(*) FROM dbo.fn_83())<>2 OR NOT EXISTS(SELECT 1 FROM dbo.fn_83() WHERE MAPHG='5' AND SoNhanVien=3) THROW 52008,'8.3',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_84() WHERE MAPHG='5' AND SoNhanVienNam=2) THROW 52008,'8.4',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_85() WHERE MADA='04' AND SoNhanVienPhong5=0) THROW 52008,'8.5',1;
PRINT 'PASS 7-8';
GO
USE DBMS26_Gara;
GO
IF (SELECT COUNT(*) FROM dbo.fn_91())<>5 OR EXISTS(SELECT 1 FROM dbo.fn_91() WHERE MaTho=1) THROW 52009,'9.1',1;
IF (SELECT COUNT(*) FROM dbo.fn_92())<>2 OR NOT EXISTS(SELECT 1 FROM dbo.fn_92() WHERE SoHD=1 AND ConThieu=150) THROW 52009,'9.2',1;
IF (SELECT COUNT(*) FROM dbo.fn_93())<>1 OR NOT EXISTS(SELECT 1 FROM dbo.fn_93() WHERE SoHD=1) THROW 52009,'9.3',1;
IF (SELECT COUNT(*) FROM dbo.fn_94())<>3 THROW 52009,'9.4 ties',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_95() WHERE MaTho=2 AND TongTriGia=500) THROW 52009,'9.5',1;
BEGIN TRAN;
UPDATE CHITIET_HD SET TriGiaCV=150 WHERE SoHD=1 AND MaCV=1;
IF NOT EXISTS(SELECT 1 FROM HOPDONG WHERE SoHD=1 AND TriGiaHD=350) THROW 52009,'9 total trigger',1;
ROLLBACK;
DECLARE @Rejected BIT=0;
BEGIN TRY
    INSERT PHIEUTHU VALUES(999,'20021101',1,1,N'Test',1);
END TRY BEGIN CATCH
    IF ERROR_NUMBER()=51023 SET @Rejected=1;
    ELSE THROW;
END CATCH;
IF @Rejected=0 THROW 52009,'9 payment date',1;
PRINT 'PASS 9';
GO
USE DBMS26_Thi;
GO
DECLARE @Rejected BIT=0;
BEGIN TRY
    INSERT PC_COI_THI VALUES('GV01',1,'20261210','08:00','A01');
END TRY BEGIN CATCH
    IF ERROR_NUMBER()=51031 SET @Rejected=1; ELSE THROW;
END CATCH;
IF @Rejected=0 THROW 52010,'10.1a',1;
SET @Rejected=0;
BEGIN TRY
    INSERT BUOITHI VALUES(1,'20261220','08:00','TEST','TIN',90);
END TRY BEGIN CATCH
    IF ERROR_NUMBER()=51032 SET @Rejected=1; ELSE THROW;
END CATCH;
IF @Rejected=0 THROW 52010,'10.1b',1;
SET @Rejected=0;
BEGIN TRY
    INSERT BUOITHI VALUES(1,'20261220','08:00','TEST','TOAN',120);
END TRY BEGIN CATCH
    IF ERROR_NUMBER()=51032 SET @Rejected=1; ELSE THROW;
END CATCH;
IF @Rejected=0 THROW 52010,'10.1c',1;
EXEC dbo.demo_101 'a',1;
EXEC dbo.demo_101 'b',1;
EXEC dbo.demo_101 'c',1;
IF (SELECT COUNT(*) FROM dbo.fn_102a())<>3 THROW 52010,'10.2a',1;
IF (SELECT COUNT(*) FROM dbo.fn_102b())<>4 THROW 52010,'10.2b',1;
IF (SELECT COUNT(*) FROM dbo.fn_102c())<>3 THROW 52010,'10.2c',1;
IF (SELECT COUNT(*) FROM dbo.fn_102d())<>1 THROW 52010,'10.2d',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_102e() WHERE MAGV='GV01' AND MonCoiThi='TOAN') THROW 52010,'10.2e',1;
PRINT 'PASS 10';
GO
PRINT 'ALL SQL ASSERTIONS PASSED';
GO

-- Bổ sung assertions theo mã cố định của fixture vấn đáp.
USE DBMS26_Utility;
GO
IF EXISTS(SELECT 1 FROM dbo.fn_Fibonacci(-1)) OR EXISTS(SELECT 1 FROM dbo.fn_Fibonacci(NULL)) OR (SELECT COUNT(*) FROM dbo.fn_Fibonacci(1))<>1 OR (SELECT COUNT(*) FROM dbo.fn_Fibonacci(2))<>2 THROW 52101,'Fibonacci additional boundaries',1;
IF dbo.fn_TinhTuoi(YEAR(GETDATE()))<>0 OR dbo.fn_TinhTuoi(-1) IS NOT NULL OR dbo.fn_TinhTuoi(NULL) IS NOT NULL THROW 52103,'Age additional boundaries',1;
GO
USE DBMS26_ThuVien;
GO
DECLARE @pairs TABLE(ma_DocGia INT,ho NVARCHAR(30),tenlot NVARCHAR(40),ten NVARCHAR(30),ngaysinh DATE,sonha NVARCHAR(20),duong NVARCHAR(80),quan NVARCHAR(50),dienthoai VARCHAR(15),han_sd DATE,MaTreEm INT,TenTreEm NVARCHAR(30));
INSERT @pairs EXEC dbo.sp_DocGiaCoTreEmMuon;
IF (SELECT COUNT(*) FROM @pairs)<>2 OR NOT EXISTS(SELECT 1 FROM @pairs WHERE ma_DocGia=101 AND MaTreEm=108) OR EXISTS(SELECT 1 FROM @pairs WHERE ma_DocGia IN (102,110)) THROW 52104,'4e both vs one borrowing',1;
DECLARE @books TABLE(isbn VARCHAR(20),ma_tuasach INT,ngonngu NVARCHAR(30),bia NVARCHAR(30),trangthai VARCHAR(3),tuasach NVARCHAR(150),tacgia NVARCHAR(100),tomtat NVARCHAR(500),SoLuongChuaMuon INT);
INSERT @books EXEC dbo.sp_ThongtinDausach 'TEST102';
IF NOT EXISTS(SELECT 1 FROM @books WHERE SoLuongChuaMuon=0) THROW 52104,'4b no physical copy',1;
DELETE @books;
INSERT @books EXEC dbo.sp_ThongtinDausach 'TEST103';
IF NOT EXISTS(SELECT 1 FROM @books WHERE SoLuongChuaMuon=3) THROW 52104,'4b all copies available',1;
BEGIN TRAN;
UPDATE Cuonsach SET tinhtrang='no' WHERE isbn='TEST103' AND ma_cuonsach=1;
IF NOT EXISTS(SELECT 1 FROM Dausach WHERE isbn='TEST103' AND trangthai='yes') THROW 52105,'5c one borrowed, others available',1;
UPDATE Cuonsach SET tinhtrang='no' WHERE isbn='TEST103';
IF NOT EXISTS(SELECT 1 FROM Dausach WHERE isbn='TEST103' AND trangthai='no') THROW 52105,'5c none available',1;
UPDATE Cuonsach SET tinhtrang='yes' WHERE isbn='TEST103' AND ma_cuonsach=1;
IF NOT EXISTS(SELECT 1 FROM Dausach WHERE isbn='TEST103' AND trangthai='yes') THROW 52105,'5c restored availability',1;
ROLLBACK;
GO
USE DBMS26_ThongKeThuVien;
GO
IF NOT EXISTS(SELECT 1 FROM dbo.fn_6c() WHERE MaNXB=2 AND SoDauSach=99) OR NOT EXISTS(SELECT 1 FROM dbo.fn_6c() WHERE MaNXB=4 AND SoDauSach=101) OR NOT EXISTS(SELECT 1 FROM dbo.fn_6d() WHERE MaNXB=4) OR EXISTS(SELECT 1 FROM dbo.fn_6d() WHERE MaNXB IN (2,3)) THROW 52106,'NXB threshold',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_6b() WHERE MaDG=12 AND SoCuon=6) OR EXISTS(SELECT 1 FROM dbo.fn_6b() WHERE MaDG IN (11,13)) THROW 52106,'Readers 4/6/repeated',1;
IF NOT EXISTS(SELECT 1 FROM dbo.fn_6e() WHERE MaNXB=4 AND SoTacGia=3) OR EXISTS(SELECT 1 FROM dbo.fn_6f() WHERE MaSach=201) THROW 52106,'Authors distinct and different reader',1;
GO
USE DBMS26_DeAn;
GO
IF EXISTS(SELECT 1 FROM (VALUES('101',0),('102',0),('103',500),('104',500),('105',1000),('106',1000),('107',1200),('108',1600),('109',1600),('110',1000),('111',1200)) v(id,tien) OUTER APPLY(SELECT SUM(THOIGIAN) AS Gio FROM PHANCONG p WHERE p.MANVIEN=v.id) a WHERE dbo.fn_74(COALESCE(a.Gio,0))<>v.tien) THROW 52107,'Bonus by employee boundary',1;
IF EXISTS(SELECT 1 FROM dbo.fn_81() WHERE MADA IN ('11','12')) OR NOT EXISTS(SELECT 1 FROM dbo.fn_81() WHERE MADA='13' AND SoNhanVien=7) THROW 52108,'Project count boundary',1;
IF EXISTS(SELECT 1 FROM dbo.fn_82() WHERE MAPHG='6') OR NOT EXISTS(SELECT 1 FROM dbo.fn_82() WHERE MAPHG='9' AND SoNhanVien=0) THROW 52108,'Department count and zero qualifying',1;
IF EXISTS(SELECT 1 FROM dbo.fn_83() WHERE MAPHG='7') OR NOT EXISTS(SELECT 1 FROM dbo.fn_84() WHERE MAPHG='8' AND SoNhanVienNam=0) THROW 52108,'Average threshold and no men',1;
GO
USE DBMS26_Gara;
GO
IF EXISTS(SELECT 1 FROM dbo.fn_92() WHERE SoHD IN (5,6,7)) OR NOT EXISTS(SELECT 1 FROM dbo.fn_91() WHERE MaTho=5) OR EXISTS(SELECT 1 FROM dbo.fn_91() WHERE MaTho=7) THROW 52109,'Gara payment and active contract',1;
GO
USE DBMS26_Thi;
GO
IF NOT EXISTS(SELECT 1 FROM dbo.fn_102a() WHERE MAGV='GV06') OR EXISTS(SELECT 1 FROM dbo.fn_102a() WHERE MAGV='GV07') OR NOT EXISTS(SELECT 1 FROM dbo.fn_102b() WHERE MAGV='GV06') OR NOT EXISTS(SELECT 1 FROM dbo.fn_102c() WHERE MAGV='GV07') THROW 52110,'Exam boundaries',1;
DECLARE @Rejected BIT=0;
BEGIN TRY
    UPDATE GV SET MAMH='T29' WHERE MAGV='GV06';
END TRY BEGIN CATCH
    IF ERROR_NUMBER()=51031 SET @Rejected=1; ELSE THROW;
END CATCH;
IF @Rejected=0 THROW 52110,'Update teacher restriction',1;
SET @Rejected=0;
BEGIN TRY
    UPDATE MHOC SET SOTIET=45 WHERE MAMH='T44';
END TRY BEGIN CATCH
    IF ERROR_NUMBER()=51032 SET @Rejected=1; ELSE THROW;
END CATCH;
IF @Rejected=0 THROW 52110,'Update subject restriction',1;
SET @Rejected=0;
BEGIN TRY
    UPDATE BUOITHI SET TGTHI=120 WHERE MAMH='T46';
END TRY BEGIN CATCH
    IF ERROR_NUMBER()=51032 SET @Rejected=1; ELSE THROW;
END CATCH;
IF @Rejected=0 THROW 52110,'Update exam duration restriction',1;
PRINT 'ALL EXTRA FIXTURE ASSERTIONS PASSED';
GO
