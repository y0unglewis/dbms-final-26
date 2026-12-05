-- Bài 1, 2, 3
IF DB_ID(N'DBMS26_Utility') IS NULL CREATE DATABASE DBMS26_Utility;
GO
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
CREATE OR ALTER FUNCTION dbo.fn_TinhTuoi(@NamSinh INT)
RETURNS INT
AS
BEGIN
    IF @NamSinh IS NULL OR @NamSinh<1 OR @NamSinh>YEAR(GETDATE()) RETURN NULL;
    RETURN YEAR(GETDATE())-@NamSinh;
END;
GO
