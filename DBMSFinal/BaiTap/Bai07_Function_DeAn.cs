namespace DBMSFinal
{
    internal static partial class Exercises
    {
        // Bài 7: khai báo các nút, tham số và câu lệnh gọi SQL.
        private static Exercise Bai07()
        {
            return new Exercise(7, "Function CSDL đề án", "DBMS26_DeAn",
                Op("7.1. Lương trung bình của phòng ban","SELECT dbo.fn_71(@MaPB) AS LuongTrungBinh;",Text("@MaPB","Mã phòng","5",2)),
                Op("7.2. Tổng lương nhân viên qua các dự án","SELECT dbo.fn_72(@MANV) AS TongLuong;",Text("@MANV","Mã nhân viên","001",9)),
                Table("7.3. Lương trung bình các phòng ban","fn_73"),
                Op("7.4. Tiền thưởng theo tổng giờ","SELECT dbo.fn_74(@Time_Total) AS TienThuong;",Dec("@Time_Total","Tổng giờ","60")),
                Op("7.4. Tiền thưởng theo mã nhân viên","SELECT n.MANV, COALESCE(SUM(p.THOIGIAN),0) AS Time_Total,dbo.fn_74(COALESCE(SUM(p.THOIGIAN),0)) AS TienThuong FROM dbo.NHANVIEN n LEFT JOIN dbo.PHANCONG p ON n.MANV=p.MANVIEN WHERE n.MANV=@MANV GROUP BY n.MANV;",Text("@MANV","Mã nhân viên","001",9)),
                Table("7.5. Tổng dự án theo phòng ban","fn_75"),
                Table("7.6. Thông tin nhân viên — Inline TVF","fn_76_Inline"),
                Table("7.6. Thông tin nhân viên — Multi-statement TVF","fn_76_Multi"));
        }
    }
}
