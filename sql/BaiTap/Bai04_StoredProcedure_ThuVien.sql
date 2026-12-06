-- Bài 4 — StoredProcedure_ThuVien
-- Chạy script tạo CSDL tương ứng trước nếu chưa có.
USE DBMS26_ThuVien;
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

/* LỜI GỌI KIỂM TRA — bỏ comment hoặc bôi đen các câu lệnh bên dưới rồi Execute.
EXEC dbo.sp_ThongtinDocGia 1;
EXEC dbo.sp_ThongtinDocGia 3;
EXEC dbo.sp_ThongtinDausach 'ISBN02';
EXEC dbo.sp_ThongtinNguoilonDangmuon;
EXEC dbo.sp_ThongtinNguoilonQuahan;
EXEC dbo.sp_DocGiaCoTreEmMuon;
*/
