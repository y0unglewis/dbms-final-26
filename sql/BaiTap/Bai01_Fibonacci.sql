-- Bài 1 — Fibonacci
-- Chạy script tạo CSDL tương ứng trước nếu chưa có.
USE DBMS26_Utility;
GO
CREATE OR ALTER FUNCTION dbo.fn_Fibonacci(@n INT)
RETURNS @DaySo TABLE (ViTri INT PRIMARY KEY, GiaTri BIGINT)
AS
BEGIN
    IF @n IS NULL OR @n < 1 OR @n > 93 RETURN;
    DECLARE @a BIGINT=0, @b BIGINT=1, @c BIGINT, @i INT=2;
    INSERT @DaySo VALUES(0,0);
    IF @n >= 2 INSERT @DaySo VALUES(1,1);
    WHILE @i < @n
    BEGIN
        SET @c=@a+@b;
        INSERT @DaySo VALUES(@i,@c);
        SET @a=@b;
        SET @b=@c;
        SET @i=@i+1;
    END;
    RETURN;
END;
GO

/* LỜI GỌI KIỂM TRA — bỏ comment hoặc bôi đen các câu lệnh bên dưới rồi Execute.
SELECT * FROM dbo.fn_Fibonacci(7) ORDER BY ViTri;
SELECT * FROM dbo.fn_Fibonacci(93) ORDER BY ViTri;
*/
