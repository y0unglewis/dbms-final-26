-- Bài 5 — Trigger_ThuVien
-- Chạy script tạo CSDL tương ứng trước nếu chưa có.
USE DBMS26_ThuVien;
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

/* LỜI GỌI KIỂM TRA — bỏ comment hoặc bôi đen các câu lệnh bên dưới rồi Execute.
EXEC dbo.demo_5a;
EXEC dbo.demo_5b;
EXEC dbo.demo_5c;
EXEC dbo.demo_5d;
*/
