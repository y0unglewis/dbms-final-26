namespace DBMSFinal
{
    internal static partial class Exercises
    {
        // Bài 6: khai báo các nút, tham số và câu lệnh gọi SQL.
        private static Exercise Bai06()
        {
            return new Exercise(6, "Thống kê thư viện", "DBMS26_ThongKeThuVien",
                Table("6a. Nhà xuất bản và số tác giả mỗi đầu sách","fn_6a"),
                Table("6b. Độc giả mượn từ 5 cuốn sách","fn_6b"),
                Table("6c. Số đầu sách của mỗi NXB","fn_6c"),
                Table("6d. NXB có từ 100 đầu sách","fn_6d"),
                Table("6e. Số tác giả hợp tác mỗi NXB","fn_6e"),
                Table("6f. Sách Hemingway mà Nguyễn Văn A từng mượn","fn_6f"));
        }
    }
}
