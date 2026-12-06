namespace DBMSFinal
{
    internal static partial class Exercises
    {
        // Bài 5: khai báo các nút, tham số và câu lệnh gọi SQL.
        private static Exercise Bai05()
        {
            return new Exercise(5, "Trigger thư viện (demo rollback)", "DBMS26_ThuVien",
                Op("5.1. tg_delMuon — trả sách", "EXEC dbo.demo_5a;"),
                Op("5.2. tg_insMuon — mượn sách", "EXEC dbo.demo_5b;"),
                Op("5.3. tg_updCuonSach — cập nhật đầu sách", "EXEC dbo.demo_5c;"),
                Op("5.4. tg_InfThongBao — thêm, sửa tựa sách", "EXEC dbo.demo_5d;"));
        }
    }
}
