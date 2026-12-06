-- Bài 2 — GiaiPTBac2
-- Chạy script tạo CSDL tương ứng trước nếu chưa có.
USE DBMS26_Utility;
GO
CREATE OR ALTER FUNCTION dbo.fn_GiaiPTBac2(@a DECIMAL(18,6),@b DECIMAL(18,6),@c DECIMAL(18,6))
RETURNS @KQ TABLE(ThongBao NVARCHAR(100), X1 FLOAT, X2 FLOAT)
AS
BEGIN
    IF @a IS NULL OR @b IS NULL OR @c IS NULL
        INSERT @KQ VALUES(N'Tham số không hợp lệ',NULL,NULL);
    ELSE IF @a=0
    BEGIN
        IF @b=0 AND @c=0 INSERT @KQ VALUES(N'Vô số nghiệm',NULL,NULL);
        ELSE IF @b=0 INSERT @KQ VALUES(N'Vô nghiệm',NULL,NULL);
        ELSE INSERT @KQ VALUES(N'Phương trình bậc nhất',-CONVERT(FLOAT,@c)/@b,NULL);
    END
    ELSE
    BEGIN
        -- Giữ đúng 12 chữ số thập phân khi tính delta, tránh làm tròn về 0.
        DECLARE @ac DECIMAL(36,12)=@a*@c;
        DECLARE @fourAC DECIMAL(37,12)=@ac*CONVERT(DECIMAL(1,0),4);
        DECLARE @delta DECIMAL(38,12)=@b*@b-@fourAC;
        IF @delta<0 INSERT @KQ VALUES(N'Vô nghiệm thực',NULL,NULL);
        ELSE IF @delta=0 INSERT @KQ VALUES(N'Nghiệm kép',-CONVERT(FLOAT,@b)/(2*@a),-CONVERT(FLOAT,@b)/(2*@a));
        ELSE INSERT @KQ VALUES(N'Hai nghiệm phân biệt',
            (-@b+SQRT(CONVERT(FLOAT,@delta)))/(2*@a),
            (-@b-SQRT(CONVERT(FLOAT,@delta)))/(2*@a));
    END;
    RETURN;
END;
GO

/* LỜI GỌI KIỂM TRA — bỏ comment hoặc bôi đen các câu lệnh bên dưới rồi Execute.
SELECT * FROM dbo.fn_GiaiPTBac2(1,-3,2);
SELECT * FROM dbo.fn_GiaiPTBac2(1,2,1);
SELECT * FROM dbo.fn_GiaiPTBac2(1,0,1);
*/
