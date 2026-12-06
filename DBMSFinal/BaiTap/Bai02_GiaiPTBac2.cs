namespace DBMSFinal
{
    internal static partial class Exercises
    {
        // Bài 2: khai báo các nút, tham số và câu lệnh gọi SQL.
        private static Exercise Bai02()
        {
            return new Exercise(2, "Phương trình bậc hai", "DBMS26_Utility",
                Op("Giải phương trình ax² + bx + c = 0", "SELECT * FROM dbo.fn_GiaiPTBac2(@a,@b,@c);",
                    Dec("@a","Hệ số a","1"), Dec("@b","Hệ số b","-3"), Dec("@c","Hệ số c","2")));
        }
    }
}
