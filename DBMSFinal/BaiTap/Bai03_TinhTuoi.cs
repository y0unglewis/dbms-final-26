namespace DBMSFinal
{
    internal static partial class Exercises
    {
        // Bài 3: khai báo các nút, tham số và câu lệnh gọi SQL.
        private static Exercise Bai03()
        {
            return new Exercise(3, "Tính tuổi", "DBMS26_Utility",
                Op("Tính tuổi theo năm sinh", "SELECT dbo.fn_TinhTuoi(@NamSinh) AS Tuoi;", Int("@NamSinh","Năm sinh","2006")));
        }
    }
}
