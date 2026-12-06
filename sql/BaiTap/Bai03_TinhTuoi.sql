-- Bài 3 — TinhTuoi
-- Chạy script tạo CSDL tương ứng trước nếu chưa có.
USE DBMS26_Utility;
GO
CREATE OR ALTER FUNCTION dbo.fn_TinhTuoi(@NamSinh INT)
RETURNS INT
AS
BEGIN
    IF @NamSinh IS NULL OR @NamSinh<1 OR @NamSinh>YEAR(GETDATE()) RETURN NULL;
    RETURN YEAR(GETDATE())-@NamSinh;
END;
GO

/* LỜI GỌI KIỂM TRA — bỏ comment hoặc bôi đen các câu lệnh bên dưới rồi Execute.
SELECT dbo.fn_TinhTuoi(2006) AS Tuoi;
SELECT dbo.fn_TinhTuoi(NULL) AS Tuoi;
*/
