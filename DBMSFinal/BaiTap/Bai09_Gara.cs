namespace DBMSFinal
{
    internal static partial class Exercises
    {
        // Bài 9: khai báo các nút, tham số và câu lệnh gọi SQL.
        private static Exercise Bai09()
        {
            return new Exercise(9, "Quản lý gara sửa xe", "DBMS26_Gara",
                Op("9. Ràng buộc — xem khóa và CHECK","SELECT name,type_desc FROM sys.objects WHERE type IN ('PK','F','UQ','C','TR') ORDER BY type_desc,name;"),
                Table("9.1. Thợ không tham gia hợp đồng đang mở","fn_91"),
                Table("9.2. Hợp đồng thanh lý còn thiếu tiền","fn_92"),
                Table("9.3. Hợp đồng phải xong trước 31/12/2002","fn_93"),
                Table("9.4. Thợ thực hiện nhiều công việc nhất","fn_94"),
                Table("9.5. Thợ có trị giá công việc cao nhất","fn_95"));
        }
    }
}
