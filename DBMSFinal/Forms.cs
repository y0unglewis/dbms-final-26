using System;
using System.Collections.Generic;
using System.Drawing;
using System.Windows.Forms;
using System.Data.SqlClient;

namespace DBMSFinal
{
    internal sealed class MainForm : Form
    {
        private readonly TextBox server = new TextBox { Text = ".", Width = 300 };
        private readonly Label status = new Label { AutoSize = true, Text = "Chưa kiểm tra kết nối" };

        internal MainForm()
        {
            Text = "DBMS Final — Đợt 2";
            StartPosition = FormStartPosition.CenterScreen;
            ClientSize = new Size(760, 540);
            MinimumSize = new Size(640, 450);
            Font = new Font("Segoe UI", 10);
            var layout = new TableLayoutPanel { Dock = DockStyle.Fill, Padding = new Padding(16), RowCount = 3, ColumnCount = 1 };
            layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
            layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
            layout.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
            Controls.Add(layout);
            layout.Controls.Add(new Label { Text = "BÀI TẬP LỚN DBMS — ĐỢT 2", Font = new Font(Font, FontStyle.Bold), AutoSize = true }, 0, 0);
            var connect = new FlowLayoutPanel { Dock = DockStyle.Top, AutoSize = true, WrapContents = true };
            connect.Controls.Add(new Label { Text = "SQL Server:", AutoSize = true, Margin = new Padding(3,8,3,3) });
            connect.Controls.Add(server);
            var test = new Button { Text = "Kết nối CSDL", AutoSize = true };
            connect.Controls.Add(test); connect.Controls.Add(status);
            server.TextChanged += (s,e) => status.Text = "Chưa kiểm tra kết nối";
            test.Click += (s,e) =>
            {
                try { Database.Test(server.Text, "master"); status.Text = "Kết nối server thành công"; }
                catch (Exception ex) { status.Text = "Kết nối thất bại"; MessageBox.Show(ex.Message); }
            };
            layout.Controls.Add(connect, 0, 1);
            var menu = new TableLayoutPanel { Dock = DockStyle.Fill, ColumnCount = 2, RowCount = 5 };
            menu.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 50)); menu.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 50));
            for (int i=0; i<5; i++) menu.RowStyles.Add(new RowStyle(SizeType.Percent, 20));
            layout.Controls.Add(menu, 0, 2);
            foreach (var exercise in Exercises.All)
            {
                var item = exercise;
                var btn = new Button { Text = "Bài " + item.Number + " — " + item.Title, Dock = DockStyle.Fill, Margin = new Padding(5) };
                btn.Click += (s,e) =>
                {
                    if (string.IsNullOrWhiteSpace(server.Text)) { MessageBox.Show("Nhập tên SQL Server trước."); return; }
                    using (var form = new ExerciseForm(server.Text, item)) form.ShowDialog(this);
                };
                menu.Controls.Add(btn, (item.Number-1)%2, (item.Number-1)/2);
            }
        }
    }

    internal sealed class ExerciseForm : Form
    {
        internal ExerciseForm(string server, Exercise exercise)
        {
            Text = "Bài " + exercise.Number + " — " + exercise.Title;
            StartPosition = FormStartPosition.CenterParent;
            ClientSize = new Size(680, 520);
            MinimumSize = new Size(500, 340);
            Font = new Font("Segoe UI", 10);
            var panel = new FlowLayoutPanel { Dock = DockStyle.Fill, FlowDirection = FlowDirection.TopDown,
                WrapContents = false, AutoScroll = true, Padding = new Padding(12) };
            Controls.Add(panel);
            panel.Controls.Add(new Label { Text = exercise.Database, AutoSize = true });
            var status = new Label { Text = "Chưa kết nối", AutoSize = true };
            var connect = new Button { Text = "Kết nối CSDL", AutoSize = true };
            panel.Controls.Add(connect); panel.Controls.Add(status);
            var buttons = new List<Button>();
            foreach (var operation in exercise.Operations)
            {
                var op = operation;
                var btn = new Button { Text = op.Title, Width = 600, Height = 34, Enabled = false };
                btn.Click += (s,e) =>
                {
                    using (var form = new OperationForm(server, exercise.Database, op)) form.ShowDialog(this);
                };
                buttons.Add(btn); panel.Controls.Add(btn);
            }
            connect.Click += (s,e) =>
            {
                try
                {
                    Database.Test(server, exercise.Database);
                    status.Text = "Kết nối thành công";
                    foreach (var btn in buttons) btn.Enabled = true;
                }
                catch (Exception ex)
                {
                    status.Text = "Kết nối thất bại";
                    foreach (var btn in buttons) btn.Enabled = false;
                    MessageBox.Show(ex.Message);
                }
            };
        }
    }

    internal sealed class OperationForm : Form
    {
        internal OperationForm(string server, string database, Operation operation)
        {
            Text = operation.Title;
            StartPosition = FormStartPosition.CenterParent;
            ClientSize = new Size(900, 570);
            MinimumSize = new Size(650, 420);
            Font = new Font("Segoe UI", 10);
            var layout = new TableLayoutPanel { Dock = DockStyle.Fill, Padding = new Padding(12), RowCount = 4, ColumnCount = 1 };
            layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
            layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
            layout.RowStyles.Add(new RowStyle(SizeType.Percent,100));
            layout.RowStyles.Add(new RowStyle(SizeType.Absolute,110));
            Controls.Add(layout);
            var inputs = new TableLayoutPanel { AutoSize = true, Dock = DockStyle.Top, ColumnCount = 2 };
            inputs.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute,180));
            inputs.ColumnStyles.Add(new ColumnStyle(SizeType.Percent,100));
            var fields = new List<TextBox>();
            for (int i=0; i<operation.Inputs.Length; i++)
            {
                var spec = operation.Inputs[i];
                var field = new TextBox { Text = spec.DefaultValue, Width = 240 };
                fields.Add(field);
                inputs.Controls.Add(new Label { Text = spec.Label, AutoSize = true },0,i);
                inputs.Controls.Add(field,1,i);
            }
            layout.Controls.Add(inputs,0,0);
            var run = new Button { Text = "Thực hiện", AutoSize = true };
            layout.Controls.Add(run,0,1);
            var grid = new DataGridView { Dock = DockStyle.Fill, ReadOnly = true,
                AllowUserToAddRows = false, AllowUserToDeleteRows = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.DisplayedCells };
            layout.Controls.Add(grid,0,2);
            var messages = new TextBox { Dock = DockStyle.Fill, Multiline = true, ReadOnly = true,
                ScrollBars = ScrollBars.Vertical, Text = "Thông báo SQL sẽ hiển thị tại đây." };
            layout.Controls.Add(messages,0,3);
            AcceptButton = run;
            run.Click += (s,e) =>
            {
                grid.DataSource = null;
                messages.Clear();
                try
                {
                    var parameters = new SqlParameter[fields.Count];
                    for (int i=0; i<fields.Count; i++)
                        parameters[i] = operation.Inputs[i].Read(fields[i].Text);
                    string sqlMessages;
                    var table = Database.Run(server,database,operation.Sql,parameters,out sqlMessages);
                    grid.DataSource = table;
                    messages.Text = sqlMessages + Environment.NewLine + "Số dòng trả về: " + table.Rows.Count;
                }
                catch (Exception ex) { messages.Text = ex.Message; MessageBox.Show(ex.Message); }
            };
        }
    }
}
