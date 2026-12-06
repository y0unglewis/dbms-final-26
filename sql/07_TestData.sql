-- Bổ sung dữ liệu vấn đáp. Chạy sau 01–06 và BaiTap/Bai01–Bai10. Không DROP/DELETE dữ liệu cũ.
-- Mã 101+ (và các mã riêng ghi trong hướng dẫn) dành cho fixture.
-- Mỗi database có transaction riêng; chạy lại không nhân bản fixture.
USE DBMS26_ThuVien;
GO
SET XACT_ABORT ON;
BEGIN TRAN;
IF NOT EXISTS(SELECT 1 FROM DocGia WHERE ma_DocGia=101)
BEGIN
    INSERT DocGia(ma_DocGia,ho,tenlot,ten,ngaysinh)
    SELECT v.id,N'Độc giả',N'Kiểm thử',CONCAT(N'DG',v.id),CASE WHEN v.id IN (108,109,111) THEN '20150101' ELSE '19850101' END
    FROM (VALUES(101),(102),(103),(104),(105),(106),(107),(108),(109),(110),(111)) v(id);
    INSERT Nguoilon
    SELECT ma_DocGia,N'10',N'Đường mẫu',N'Thủ Đức',CONCAT('0900000',ma_DocGia),DATEADD(year,1,GETDATE())
    FROM DocGia WHERE ma_DocGia IN (101,102,103,104,105,106,107,110);
    INSERT Treem VALUES(108,101),(109,110),(111,102);
    INSERT Tuasach VALUES(101,N'Sách kiểm thử ngày hạn',N'Tác giả mẫu',N'Biên quá hạn'),(102,N'Sách chưa có bản in',N'Tác giả mẫu',N'Không có cuốn'),(103,N'Sách còn đủ',N'Tác giả mẫu',N'Để thử trigger');
    INSERT Dausach VALUES('TEST101',101,N'Việt',N'Mềm','yes'),('TEST102',102,N'Việt',N'Mềm','no'),('TEST103',103,N'Việt',N'Mềm','yes');
    INSERT Cuonsach SELECT 'TEST101',v.id,'yes' FROM (VALUES(101),(102),(103),(104),(105),(106),(107),(108),(109)) v(id);
    INSERT Cuonsach VALUES('TEST103',1,'yes'),('TEST103',2,'yes'),('TEST103',3,'yes');
    -- âm = chưa đến hạn; 0 = hôm nay; 13/14/15 = biên.
    INSERT Muon
    SELECT 'TEST101',v.id,v.id,DATEADD(day,-45,CONVERT(date,GETDATE())),DATEADD(day,-v.quahan,CONVERT(date,GETDATE()))
    FROM (VALUES(101,-5),(102,0),(103,1),(104,13),(105,14),(106,15),(107,30),(108,-5),(109,-5)) v(id,quahan);
    INSERT DangKy VALUES('TEST101',110,GETDATE(),N'Đăng ký chưa mượn');
    INSERT QuaTrinhMuon VALUES('TEST103',1,DATEADD(day,-30,GETDATE()),110,DATEADD(day,-16,GETDATE()),DATEADD(day,-20,GETDATE()),0,0,0,N'Đã trả');
END;
-- Giữ bộ ngày tương đối đúng tại ngày chạy lại (chỉ 9 lượt mượn fixture).
UPDATE m SET ngay_muon=DATEADD(day,-45,CONVERT(date,GETDATE())),ngay_hethan=DATEADD(day,-v.quahan,CONVERT(date,GETDATE()))
FROM Muon m JOIN (VALUES(101,-5),(102,0),(103,1),(104,13),(105,14),(106,15),(107,30),(108,-5),(109,-5)) v(id,quahan)
ON m.ma_DocGia=v.id AND m.ma_cuonsach=v.id WHERE m.isbn='TEST101';
COMMIT;
GO
USE DBMS26_ThongKeThuVien;
GO
SET XACT_ABORT ON;
BEGIN TRAN;
IF NOT EXISTS(SELECT 1 FROM NXB WHERE MaNXB=4)
BEGIN
    INSERT NXB VALUES(4,N'NXB kiểm thử 101',N'TP HCM','0900000104');
    DECLARE @i INT=201;
    WHILE @i<=301
    BEGIN
        INSERT DauSach VALUES(@i,CONCAT(N'Sách kiểm thử ',@i),4);
        SET @i=@i+1;
    END;
    INSERT TacGia VALUES(201,N'Hemingway'),(201,N'Tác giả D'),(202,N'Tác giả D'),(203,N'Tác giả E');
    INSERT DocGia VALUES(11,N'Độc giả đúng 4 cuốn',N'TP HCM','0900000111'),(12,N'Độc giả đúng 6 cuốn',N'TP HCM','0900000112'),(13,N'Độc giả mượn lặp',N'TP HCM','0900000113');
    SET @i=201;
    WHILE @i<=211
    BEGIN
        INSERT CuonSach VALUES(@i,@i,N'Test');
        INSERT Muon VALUES(@i,CASE WHEN @i<=204 THEN 11 WHEN @i<=210 THEN 12 ELSE 13 END,'20260101','20260105');
        SET @i=@i+1;
    END;
    -- 5 lượt nhưng chỉ một cuốn vật lý.
    INSERT Muon VALUES(211,13,'20260201','20260205'),(211,13,'20260301','20260305'),(211,13,'20260401','20260405'),(211,13,'20260501',NULL);
END;
COMMIT;
GO
USE DBMS26_DeAn;
GO
SET XACT_ABORT ON;
BEGIN TRAN;
IF NOT EXISTS(SELECT 1 FROM PHONGBAN WHERE MAPHG='6')
BEGIN
    INSERT PHONGBAN VALUES('6',N'Test đúng 2 nhân viên',NULL,NULL),('7',N'Test lương TB đúng 30000',NULL,NULL),('8',N'Test lương cao không có nam',NULL,NULL),('9',N'Test không có lương trên 25000',NULL,NULL);
    INSERT NHANVIEN(MANV,HONV,TENLOT,TENNV,NGSINH,DCHI,PHAI,LUONG,MA_NQL,PHG)
    SELECT v.id,N'Nhân viên',N'Kiểm thử',v.id,'19900101',N'TP HCM',v.phai,v.luong,NULL,v.phg
    FROM (VALUES
        ('101',N'Nam',25000,'6'),('102',N'Nữ',35000,'6'),
        ('103',N'Nam',20000,'7'),('104',N'Nữ',30000,'7'),('105',N'Nam',40000,'7'),
        ('106',N'Nữ',31000,'8'),('107',N'Nữ',32000,'8'),('108',N'Nữ',33000,'8'),
        ('109',N'Nam',24999,'9'),('110',N'Nữ',25000,'9'),('111',N'Nam',20000,'9')
    ) v(id,phai,luong,phg);
    INSERT DEAN VALUES('11',N'Test đúng 2 nhân viên','HCM','6'),('12',N'Test đúng 1 nhân viên','HCM','7'),('13',N'Test hơn 2 nhân viên','HCM','8');
    -- Nhân viên 101 không tham gia; 102 tham gia 0 giờ.
    INSERT PHANCONG VALUES('102','11',0,20),('103','11',30,20),('104','12',60,20),
      ('105','13',60.01,20),('106','13',99,20),('107','13',149,20),('108','13',150,20),
      ('109','13',151,20),('110','13',99.99,20),('111','13',100,20);
    INSERT THANNHAN VALUES('103',N'Người thân test','20150101',N'Nữ',N'Con');
END;
COMMIT;
GO
USE DBMS26_Gara;
GO
SET XACT_ABORT ON;
BEGIN TRAN;
IF NOT EXISTS(SELECT 1 FROM THO WHERE MaTho=5)
BEGIN
    INSERT THO VALUES(5,N'Thợ test A',3,5),(6,N'Thợ test B',3,5),(7,N'Thợ test C',3,5);
    INSERT HOPDONG VALUES(5,'20030101',1,'XE05',0,'20030115','20030114'),(6,'20030101',1,'XE06',0,'20030115','20030114'),(7,'20030101',2,'XE07',0,'20030115',NULL);
    INSERT CHITIET_HD VALUES(5,1,100,5,20),(6,1,200,6,40),(7,1,150,7,30);
    INSERT PHIEUTHU VALUES(5,'20030110',5,1,N'Khách test',120),(6,'20030105',6,1,N'Khách test',100),(7,'20030115',6,1,N'Khách test',100),(8,'20030110',7,2,N'Khách test',150);
END;
COMMIT;
GO
USE DBMS26_Thi;
GO
SET XACT_ABORT ON;
BEGIN TRAN;
IF NOT EXISTS(SELECT 1 FROM MHOC WHERE MAMH='T29')
BEGIN
    INSERT MHOC VALUES('T29',N'Môn 29 tiết',29),('T31',N'Môn 31 tiết',31),('T44',N'Môn 44 tiết',44),('T46',N'Môn 46 tiết',46);
    INSERT GV VALUES('GV06',N'Giáo viên cả hai kỳ','T46'),('GV07',N'Giáo viên chưa coi thi','T44');
    INSERT BUOITHI VALUES(1,'20261215','08:00','T29','T29',90),(1,'20261215','09:00','T31','T31',90),(2,'20270115','08:00','T44','T44',90),(2,'20270115','09:00','T46','T46',150);
    INSERT PC_COI_THI VALUES('GV06',1,'20261215','08:00','T29'),('GV06',2,'20270115','08:00','T44'),('GV01',2,'20270115','09:00','T46');
END;
COMMIT;
GO
PRINT 'EXTRA FIXTURES READY';
GO
