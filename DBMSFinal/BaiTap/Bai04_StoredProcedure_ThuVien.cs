namespace DBMSFinal
{
    internal static partial class Exercises
    {
        // Bài 4: khai báo các nút, tham số và câu lệnh gọi SQL.
        private static Exercise Bai04()
        {
            return new Exercise(4, "Stored Procedure thư viện", "DBMS26_ThuVien",
                Op("4a. Thông tin độc giả", "EXEC dbo.sp_ThongtinDocGia @ma_DocGia;",Int("@ma_DocGia","Mã độc giả","1")),
                Op("4b. Thông tin đầu sách", "EXEC dbo.sp_ThongtinDausach @isbn;",Text("@isbn","ISBN","ISBN01",20)),
                Op("4c. Người lớn đang mượn sách", "EXEC dbo.sp_ThongtinNguoilonDangmuon;"),
                Op("4d. Người lớn mượn quá hạn 14 ngày", "EXEC dbo.sp_ThongtinNguoilonQuahan;"),
                Op("4e. Người lớn và trẻ được bảo lãnh đều đang mượn", "EXEC dbo.sp_DocGiaCoTreEmMuon;"));
        }
    }
}
