# DBMS Final — Đợt 2 (HK1 2026–2027)

Ứng dụng thực hành Hệ quản trị cơ sở dữ liệu: SQL Server + C# WinForms.
Đề gốc được đối chiếu: **Bài tập lớn cuối kỳ (1).docx**, đợt 2, không phải `Dot_1_Bài tập lớn cuối kỳ (2).docx`.
Phạm vi source: bài 1–10 và các câu nhỏ. Không sử dụng tên máy hoặc dữ liệu thật của người khác.

## Cách chạy trên Windows

1. Cài SQL Server 2016 SP1 trở lên (khuyến nghị SQL Server 2019/2022), SSMS, Visual Studio 2022 với workload **.NET desktop development** và .NET Framework 4.8 targeting pack.
2. Mở SSMS, kết nối đúng server bằng Windows Authentication.
3. Mở lần lượt từng file SQL từ 01 đến 06 trong thư mục sql, nhấn F5 cho mỗi file. Mỗi script tạo CSDL riêng nếu chưa có, tạo schema và dữ liệu mẫu nếu chưa có bảng, rồi tạo/cập nhật hàm, thủ tục, trigger. Không tự DROP CSDL. Nên chạy trên môi trường bài tập riêng, dữ liệu mẫu mới.
4. Chạy sql/07_TestData.sql để bổ sung fixture vấn đáp; sau đó chạy sql/90_Verify.sql để đối chiếu kết quả và điều kiện biên. Xem cả Results và Messages. Nếu báo lỗi, dừng và kiểm tra trước khi mở UI.
5. Mở DBMSFinal.sln trong Visual Studio, Build Solution rồi F5.
6. Nhập tên server y như SSMS: ví dụ localhost hoặc .\\SQLEXPRESS (chỉ là ví dụ). Bấm Kết nối CSDL. Trong mỗi bài, bấm Kết nối CSDL của bài đó trước khi chọn câu nhỏ.
7. Mỗi form con có tham số mẫu, nút Thực hiện, DataGridView và ô thông báo SQL. C# chỉ gửi tham số bằng SqlParameter và hiển thị kết quả. Không tạo lại hàm khi bấm nút.

## Mapping đúng đề đợt 2

| Bài | SQL | CSDL |
|---|---|---|
| 1 Fibonacci | 01_Utility.sql | DBMS26_Utility |
| 2 Phương trình bậc hai | 01_Utility.sql | DBMS26_Utility |
| 3 Tính tuổi | 01_Utility.sql | DBMS26_Utility |
| 4 Stored procedures (a–e) | 02_ThuVien.sql | DBMS26_ThuVien |
| 5 Triggers (4 trigger) | 02_ThuVien.sql | DBMS26_ThuVien |
| 6 Thống kê thư viện (a–f) | 03_ThongKeThuVien.sql | DBMS26_ThongKeThuVien |
| 7 Function đề án (7.1–7.6, 2 cách 7.6) | 04_DeAn.sql | DBMS26_DeAn |
| 8 Thống kê đề án (8.1–8.5) | 04_DeAn.sql | DBMS26_DeAn |
| 9 Gara (ràng buộc, 9.1–9.5) | 05_Gara.sql | DBMS26_Gara |
| 10 Thi (10.1a–c, 10.2a–e) | 06_Thi.sql | DBMS26_Thi |

## Các quy ước cần xác nhận nếu giảng viên có cách hiểu khác

- Bài 1: tham số là số lượng phần tử, 1–93 (BIGINT đủ đến F92); 0 và ngoài giới hạn trả bảng rỗng.
- Bài 2: hệ số DECIMAL(18,6), nghiệm dạng FLOAT, xử lý luôn a=0; delta so sánh chính xác ở độ phân giải đầu vào.
- Bài 3: tuổi theo năm sinh, không yêu cầu ngày tháng sinh; năm không hợp lệ trả NULL.
- Bài 4d: quá hạn từ 14 ngày trở lên theo DATEDIFF(day). Bài 5 dùng yes = còn sẵn, no = không sẵn; trạng thái đầu sách yes nếu còn ít nhất một cuốn sẵn.
- Bài 5: đề đánh số bên trong là 6.1–6.4, UI đánh lại 5.1–5.4 để khớp số bài. Demo thao tác trên dữ liệu mẫu bằng transaction + rollback, có PRINT và kết quả sau khi trigger chạy; không phải màn quản lý CRUD.
- Bài 6: dùng lược đồ ảnh thứ nhất với tên không dấu. Khóa mượn gồm MaCuon, MaDG, NgayMuon để hỗ trợ mượn lại; đếm 5 cuốn vật lý khác nhau; đếm tác giả riêng biệt theo tên.
- Bài 7: dùng sơ đồ đề án và bổ sung LUONGTHEOGIO, tên MANVIEN theo văn bản đề; 7.2 tổng THOIGIAN × LUONGTHEOGIO trên mọi dự án của một NV. 7.1/7.3 hiểu là lương trung bình từng phòng; 7.6 TongLuongTB là lương trung bình phòng của NV, NguoiThan là số người thân. 7.4 dưới 30 giờ nhận 0, có cả nút tính theo số giờ và mã NV.
- Bài 9.1 hiểu “hiện” là hợp đồng chưa nghiệm thu; 9.3 hiểu “trước ngày” là < 31/12/2002; 9.4/9.5 trả mọi người đồng hạng.
- Bài 10 dùng tên MHOC, BUOITHI không dấu; đề dùng HKY/HK nên giữ khóa tương ứng. Vì schema chỉ có thông tin chủ nhiệm, 10.2a dựa vào GV.MAMH. Điều kiện thời gian thi chỉ áp dụng đúng 30 tiết và từ 45 tiết trở lên.
- Dữ liệu giả lập; các số điện thoại là chuỗi minh họa. Windows Authentication và TrustServerCertificate=True dành cho môi trường học tập cục bộ, không phải cấu hình production.

## Cấu trúc C#

- Program.cs: khởi chạy.
- Forms.cs: form chính, form bài tập, form thao tác (tạo control bằng code, không có Designer riêng).
- Exercises.cs: danh sách thao tác, câu lệnh SQL và tham số cho từng bài.
- Database.cs: kết nối, SqlDataAdapter, nhận PRINT qua InfoMessage.
- DBMSFinal.csproj: .NET Framework 4.8, System.Data.SqlClient.

## Kiểm thử / nộp bài

sql/07_TestData.sql bổ sung dữ liệu biên, chạy lại không nhân bản; nên chạy lại trước ngày vấn đáp để làm mới các ngày hạn dành riêng cho fixture. Xem docs/HuongDanVanDap.md để tra mã.

sql/90_Verify.sql chứa assertions dựa trên dữ liệu mẫu mới, cùng các kết quả cần xem thủ công.
Kiểm tra trên SQL Server thật và Windows trước khi nộp; chưa tuyên bố build hoặc kiểm thử end-to-end thành công chỉ vì source đã được viết.
Sau khi chạy ổn, dùng SSMS Tasks > Back Up để tạo .bak cho sáu database nếu cần file CSDL nộp cùng source. Không đưa file .bak lên GitHub công khai.
Báo cáo DOCX phải điền bằng kết quả thực tế và giải thích được code; không có ảnh chụp/kết quả giả định trong source này. Nén DOCX + source + SQL + backup CSDL thành RAR theo yêu cầu lớp.
