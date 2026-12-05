using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;

namespace DBMSFinal
{
    // Chỉ giao tiếp SQL Server; không chứa công thức hay nghiệp vụ của bài tập.
    internal static class Database
    {
        private static SqlConnection Open(string server, string database)
        {
            var builder = new SqlConnectionStringBuilder
            {
                DataSource = server.Trim(),
                InitialCatalog = database,
                IntegratedSecurity = true,
                TrustServerCertificate = true,
                ConnectTimeout = 8,
                ApplicationName = "DBMSFinal26"
            };
            var conn = new SqlConnection(builder.ConnectionString);
            try { conn.Open(); return conn; }
            catch { conn.Dispose(); throw; }
        }

        internal static void Test(string server, string database)
        {
            using (var conn = Open(server, database)) { }
        }

        internal static DataTable Run(string server, string database, string sql,
            SqlParameter[] parameters, out string messages)
        {
            var output = new StringBuilder();
            var result = new DataTable();
            using (var conn = Open(server, database))
            {
                // Bắt PRINT và thông báo mức thông tin từ SQL Server.
                conn.InfoMessage += (sender, e) => output.AppendLine(e.Message);
                using (var cmd = new SqlCommand(sql, conn))
                {
                    cmd.CommandTimeout = 30;
                    cmd.Parameters.AddRange(parameters);
                    using (var adapter = new SqlDataAdapter(cmd))
                        adapter.Fill(result);
                }
            }
            messages = output.ToString();
            return result;
        }
    }
}
