namespace DBMSFinal
{
    internal static partial class Exercises
    {
        // Bài 10: khai báo các nút, tham số và câu lệnh gọi SQL.
        private static Exercise Bai10()
        {
            return new Exercise(10, "Quản lý thi và coi thi", "DBMS26_Thi",
                Op("10.1a. Thử phân công hợp lệ","EXEC dbo.demo_101 'a',1;"),
                Op("10.1a. Thử phân công vi phạm","EXEC dbo.demo_101 'a',0;"),
                Op("10.1b. Thử môn 30 tiết — 120 phút","EXEC dbo.demo_101 'b',1;"),
                Op("10.1b. Thử sai thời gian môn 30 tiết","EXEC dbo.demo_101 'b',0;"),
                Op("10.1c. Thử môn từ 45 tiết — 150 phút","EXEC dbo.demo_101 'c',1;"),
                Op("10.1c. Thử sai thời gian môn từ 45 tiết","EXEC dbo.demo_101 'c',0;"),
                Table("10.2a. Giáo viên môn từ 45 tiết","fn_102a"),
                Table("10.2b. Giáo viên coi thi HK1","fn_102b"),
                Table("10.2c. Giáo viên không coi thi HK1","fn_102c"),
                Table("10.2d. Lịch thi môn Văn học","fn_102d"),
                Table("10.2e. Buổi coi thi của GV chủ nhiệm Văn","fn_102e"));
        }
    }
}
