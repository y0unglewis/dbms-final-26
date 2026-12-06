-- Bài 6 — ThongKe_ThuVien
-- Chạy script tạo CSDL tương ứng trước nếu chưa có.
USE DBMS26_ThongKeThuVien;
GO
CREATE OR ALTER FUNCTION dbo.fn_6a() RETURNS TABLE AS RETURN
(SELECT d.MaSach,d.Tua,n.TenNXB,COUNT(t.TenTacGia) AS SoTacGia FROM DauSach d JOIN NXB n ON d.MaNXB=n.MaNXB LEFT JOIN TacGia t ON d.MaSach=t.MaSach GROUP BY d.MaSach,d.Tua,n.TenNXB);
GO
CREATE OR ALTER FUNCTION dbo.fn_6b() RETURNS TABLE AS RETURN
(SELECT d.MaDG,d.TenDG,d.DiaChi,d.SoDT,COUNT(DISTINCT m.MaCuon) AS SoCuon FROM DocGia d JOIN Muon m ON d.MaDG=m.MaDG GROUP BY d.MaDG,d.TenDG,d.DiaChi,d.SoDT HAVING COUNT(DISTINCT m.MaCuon)>=5);
GO
CREATE OR ALTER FUNCTION dbo.fn_6c() RETURNS TABLE AS RETURN
(SELECT n.MaNXB,n.TenNXB,COUNT(d.MaSach) AS SoDauSach FROM NXB n LEFT JOIN DauSach d ON n.MaNXB=d.MaNXB GROUP BY n.MaNXB,n.TenNXB);
GO
CREATE OR ALTER FUNCTION dbo.fn_6d() RETURNS TABLE AS RETURN
(SELECT n.MaNXB,n.TenNXB,n.DiaChi FROM NXB n JOIN DauSach d ON n.MaNXB=d.MaNXB GROUP BY n.MaNXB,n.TenNXB,n.DiaChi HAVING COUNT(d.MaSach)>=100);
GO
CREATE OR ALTER FUNCTION dbo.fn_6e() RETURNS TABLE AS RETURN
(SELECT n.MaNXB,n.TenNXB,COUNT(DISTINCT t.TenTacGia) AS SoTacGia FROM NXB n LEFT JOIN DauSach d ON n.MaNXB=d.MaNXB LEFT JOIN TacGia t ON d.MaSach=t.MaSach GROUP BY n.MaNXB,n.TenNXB);
GO
CREATE OR ALTER FUNCTION dbo.fn_6f() RETURNS TABLE AS RETURN
(SELECT d.MaSach,d.Tua,(SELECT COUNT(*) FROM TacGia t WHERE t.MaSach=d.MaSach) AS SoTacGia
 FROM DauSach d WHERE EXISTS(SELECT 1 FROM TacGia t WHERE t.MaSach=d.MaSach AND t.TenTacGia=N'Hemingway')
 AND EXISTS(SELECT 1 FROM CuonSach c JOIN Muon m ON c.MaCuon=m.MaCuon JOIN DocGia g ON g.MaDG=m.MaDG WHERE c.MaSach=d.MaSach AND g.TenDG=N'Nguyễn Văn A'));
GO

/* LỜI GỌI KIỂM TRA — bỏ comment hoặc bôi đen các câu lệnh bên dưới rồi Execute.
SELECT * FROM dbo.fn_6a();
SELECT * FROM dbo.fn_6b();
SELECT * FROM dbo.fn_6c();
SELECT * FROM dbo.fn_6d();
SELECT * FROM dbo.fn_6e();
SELECT * FROM dbo.fn_6f();
*/
