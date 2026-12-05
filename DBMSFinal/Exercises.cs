using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;

namespace DBMSFinal
{
    // Các tham số được truyền riêng qua SqlParameter, không nối chuỗi SQL từ ô nhập.
    internal sealed class InputSpec
    {
        internal readonly string Name, Label, DefaultValue;
        internal readonly SqlDbType Type;
        internal readonly int Size;
        internal InputSpec(string name, string label, string value, SqlDbType type, int size = 0)
        {
            Name = name; Label = label; DefaultValue = value; Type = type; Size = size;
        }

        internal SqlParameter Read(string text)
        {
            var p = new SqlParameter(Name, Type);
            text = text.Trim();
            if (Type == SqlDbType.Int)
                p.Value = int.Parse(text, CultureInfo.CurrentCulture);
            else if (Type == SqlDbType.Decimal)
            {
                decimal value;
                if (!decimal.TryParse(text, NumberStyles.AllowLeadingSign | NumberStyles.AllowDecimalPoint,
                    CultureInfo.InvariantCulture, out value))
                    throw new FormatException(Label + ": nhập số, dùng dấu chấm cho phần thập phân.");
                if (Math.Abs(value) >= 1000000000000m || decimal.Round(value, 6) != value)
                    throw new FormatException(Label + ": tối đa 12 chữ số nguyên, 6 chữ số thập phân.");
                p.Precision = 18; p.Scale = 6; p.Value = value;
            }
            else
            {
                if (text.Length == 0 || text.Length > Size)
                    throw new FormatException(Label + ": độ dài không hợp lệ.");
                p.Size = Size; p.Value = text;
            }
            return p;
        }
    }

    internal sealed class Operation
    {
        internal readonly string Title, Sql;
        internal readonly InputSpec[] Inputs;
        internal Operation(string title, string sql, params InputSpec[] inputs)
        {
            Title = title; Sql = sql; Inputs = inputs;
        }
    }

    internal sealed class Exercise
    {
        internal readonly int Number;
        internal readonly string Title, Database;
        internal readonly Operation[] Operations;
        internal Exercise(int number, string title, string database, params Operation[] operations)
        {
            Number = number; Title = title; Database = database; Operations = operations;
        }
    }

    internal static class Exercises
    {
        private static InputSpec Int(string name, string label, string value) =>
            new InputSpec(name, label, value, SqlDbType.Int);
        private static InputSpec Dec(string name, string label, string value) =>
            new InputSpec(name, label, value, SqlDbType.Decimal);
        private static InputSpec Text(string name, string label, string value, int length) =>
            new InputSpec(name, label, value, SqlDbType.VarChar, length);
        private static Operation Op(string title, string sql, params InputSpec[] inputs) =>
            new Operation(title, sql, inputs);
        private static Operation Table(string title, string function) =>
            Op(title, "SELECT * FROM dbo." + function + "();");

        internal static readonly Exercise[] All =
        {
            new Exercise(1, "Dãy Fibonacci", "DBMS26_Utility",
                Op("Tính dãy Fibonacci (1–93 phần tử)", "SELECT * FROM dbo.fn_Fibonacci(@n) ORDER BY ViTri;", Int("@n","Số lượng","7"))),
            new Exercise(2, "Phương trình bậc hai", "DBMS26_Utility",
                Op("Giải phương trình ax² + bx + c = 0", "SELECT * FROM dbo.fn_GiaiPTBac2(@a,@b,@c);",
                    Dec("@a","Hệ số a","1"), Dec("@b","Hệ số b","-3"), Dec("@c","Hệ số c","2"))),
            new Exercise(3, "Tính tuổi", "DBMS26_Utility",
                Op("Tính tuổi theo năm sinh", "SELECT dbo.fn_TinhTuoi(@NamSinh) AS Tuoi;", Int("@NamSinh","Năm sinh","2006"))),
            new Exercise(4, "Stored Procedure thư viện", "DBMS26_ThuVien",
                Op("4a. Thông tin độc giả", "EXEC dbo.sp_ThongtinDocGia @ma_DocGia;",Int("@ma_DocGia","Mã độc giả","1")),
                Op("4b. Thông tin đầu sách", "EXEC dbo.sp_ThongtinDausach @isbn;",Text("@isbn","ISBN","ISBN01",20)),
                Op("4c. Người lớn đang mượn sách", "EXEC dbo.sp_ThongtinNguoilonDangmuon;"),
                Op("4d. Người lớn mượn quá hạn 14 ngày", "EXEC dbo.sp_ThongtinNguoilonQuahan;"),
                Op("4e. Người lớn và trẻ được bảo lãnh đều đang mượn", "EXEC dbo.sp_DocGiaCoTreEmMuon;")),
            new Exercise(5, "Trigger thư viện (demo rollback)", "DBMS26_ThuVien",
                Op("5.1. tg_delMuon — trả sách", "EXEC dbo.demo_5a;"),
                Op("5.2. tg_insMuon — mượn sách", "EXEC dbo.demo_5b;"),
                Op("5.3. tg_updCuonSach — cập nhật đầu sách", "EXEC dbo.demo_5c;"),
                Op("5.4. tg_InfThongBao — thêm, sửa tựa sách", "EXEC dbo.demo_5d;")),
            new Exercise(6, "Thống kê thư viện", "DBMS26_ThongKeThuVien",
                Table("6a. Nhà xuất bản và số tác giả mỗi đầu sách","fn_6a"),
                Table("6b. Độc giả mượn từ 5 cuốn sách","fn_6b"),
                Table("6c. Số đầu sách của mỗi NXB","fn_6c"),
                Table("6d. NXB có từ 100 đầu sách","fn_6d"),
                Table("6e. Số tác giả hợp tác mỗi NXB","fn_6e"),
                Table("6f. Sách Hemingway mà Nguyễn Văn A từng mượn","fn_6f")),
            new Exercise(7, "Function CSDL đề án", "DBMS26_DeAn",
                Op("7.1. Lương trung bình của phòng ban","SELECT dbo.fn_71(@MaPB) AS LuongTrungBinh;",Text("@MaPB","Mã phòng","5",2)),
                Op("7.2. Tổng lương nhân viên qua các dự án","SELECT dbo.fn_72(@MANV) AS TongLuong;",Text("@MANV","Mã nhân viên","001",9)),
                Table("7.3. Lương trung bình các phòng ban","fn_73"),
                Op("7.4. Tiền thưởng theo tổng giờ","SELECT dbo.fn_74(@Time_Total) AS TienThuong;",Dec("@Time_Total","Tổng giờ","60")),
                Op("7.4. Tiền thưởng theo mã nhân viên","SELECT n.MANV, COALESCE(SUM(p.THOIGIAN),0) AS Time_Total,dbo.fn_74(COALESCE(SUM(p.THOIGIAN),0)) AS TienThuong FROM dbo.NHANVIEN n LEFT JOIN dbo.PHANCONG p ON n.MANV=p.MANVIEN WHERE n.MANV=@MANV GROUP BY n.MANV;",Text("@MANV","Mã nhân viên","001",9)),
                Table("7.5. Tổng dự án theo phòng ban","fn_75"),
                Table("7.6. Thông tin nhân viên — Inline TVF","fn_76_Inline"),
                Table("7.6. Thông tin nhân viên — Multi-statement TVF","fn_76_Multi")),
            new Exercise(8, "Thống kê phòng ban và dự án", "DBMS26_DeAn",
                Table("8.1. Dự án có hơn 2 nhân viên","fn_81"),
                Table("8.2. Phòng hơn 2 NV: đếm NV lương > 25000","fn_82"),
                Table("8.3. Phòng lương TB > 30000: đếm NV","fn_83"),
                Table("8.4. Phòng lương TB > 30000: đếm NV nam","fn_84"),
                Table("8.5. Số NV phòng 5 tham gia mỗi dự án","fn_85")),
            new Exercise(9, "Quản lý gara sửa xe", "DBMS26_Gara",
                Op("9. Ràng buộc — xem khóa và CHECK","SELECT name,type_desc FROM sys.objects WHERE type IN ('PK','F','UQ','C','TR') ORDER BY type_desc,name;"),
                Table("9.1. Thợ không tham gia hợp đồng đang mở","fn_91"),
                Table("9.2. Hợp đồng thanh lý còn thiếu tiền","fn_92"),
                Table("9.3. Hợp đồng phải xong trước 31/12/2002","fn_93"),
                Table("9.4. Thợ thực hiện nhiều công việc nhất","fn_94"),
                Table("9.5. Thợ có trị giá công việc cao nhất","fn_95")),
            new Exercise(10, "Quản lý thi và coi thi", "DBMS26_Thi",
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
                Table("10.2e. Buổi coi thi của GV chủ nhiệm Văn","fn_102e"))
        };
    }
}
