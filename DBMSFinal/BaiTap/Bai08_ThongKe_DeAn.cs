namespace DBMSFinal
{
    internal static partial class Exercises
    {
        // Bài 8: khai báo các nút, tham số và câu lệnh gọi SQL.
        private static Exercise Bai08()
        {
            return new Exercise(8, "Thống kê phòng ban và dự án", "DBMS26_DeAn",
                Table("8.1. Dự án có hơn 2 nhân viên","fn_81"),
                Table("8.2. Phòng hơn 2 NV: đếm NV lương > 25000","fn_82"),
                Table("8.3. Phòng lương TB > 30000: đếm NV","fn_83"),
                Table("8.4. Phòng lương TB > 30000: đếm NV nam","fn_84"),
                Table("8.5. Số NV phòng 5 tham gia mỗi dự án","fn_85"));
        }
    }
}
