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

    internal static partial class Exercises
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

        // Danh sách bài; chi tiết từng bài ở thư mục BaiTap.
        internal static readonly Exercise[] All =
        {
            Bai01(),
            Bai02(),
            Bai03(),
            Bai04(),
            Bai05(),
            Bai06(),
            Bai07(),
            Bai08(),
            Bai09(),
            Bai10()
        };
    }
}
