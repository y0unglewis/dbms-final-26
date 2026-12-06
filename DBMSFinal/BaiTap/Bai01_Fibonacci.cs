namespace DBMSFinal
{
    internal static partial class Exercises
    {
        // Bài 1: khai báo các nút, tham số và câu lệnh gọi SQL.
        private static Exercise Bai01()
        {
            return new Exercise(1, "Dãy Fibonacci", "DBMS26_Utility",
                Op("Tính dãy Fibonacci (1–93 phần tử)", "SELECT * FROM dbo.fn_Fibonacci(@n) ORDER BY ViTri;", Int("@n","Số lượng","7")));
        }
    }
}
