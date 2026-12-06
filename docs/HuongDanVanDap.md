# Dữ liệu vấn đáp — đợt 2

Chạy 01–06, sql/BaiTap/Bai01–Bai10, 07_TestData.sql, rồi 90_Verify.sql. Nếu đã cài và kiểm thử bản cũ thì không cần tạo lại CSDL; có thể chạy lại 07 và 90 để kiểm tra. Dữ liệu hoàn toàn giả lập. Không xóa CSDL. Các mã mới dành riêng cho fixture; không dùng chúng để nhập dữ liệu khác. Chạy lại 07 trước khi vấn đáp để làm mới ngày quá hạn của mã 101–109. Các dữ liệu thời gian cũ vẫn có thể thay đổi kết quả theo ngày.

| Bài | Tham số/dữ liệu | Kỳ vọng |
|---|---|---|
| 1 | -1,0,1,2,7,93,94 | rỗng/rỗng/1/2/7/93/rỗng |
| 2 | (1,-3,2), (1,2,1), (1,0,1), (0,2,-4), (0,0,0), (0,0,1) | 2 nghiệm, kép, vô nghiệm, bậc nhất, vô số nghiệm, vô nghiệm |
| 3 | 2006, năm hiện tại, năm sau, -1 | tuổi theo năm, 0, NULL, NULL |
| 4a | 101,108,9999 | người lớn, trẻ em, không tồn tại |
| 4b | ISBN01, ISBN02, TEST102, TEST103 | còn 1, hết, không có cuốn, còn cả 3 |
| 4c | 101–107, 110 | 101–107 đang mượn; 110 chỉ đăng ký/đã trả, không hiển thị |
| 4d | 101/102/103/104/105/106/107 | quá hạn -5/0/1/13/14/15/30 ngày; chỉ 105–107 trong nhóm mới đạt |
| 4e | 101/108, 102/111, 110/109 | cả hai đang mượn / chỉ người lớn / chỉ trẻ; chỉ cặp đầu đạt trong nhóm mới |
| 5 | demo 5.1–5.4, TEST103 | trả/mượn, còn 1 phần/hết/có lại, PRINT; rollback |
| 6a | sách 201,202,204 | 2,1,0 tác giả |
| 6b | DG 11,1,12,13 | 4,5,6 cuốn, 5 lượt cùng 1 cuốn; chỉ 1 và 12 đạt |
| 6c–d | NXB 1,2,3,4 | 100,99,0,101; NXB 1 và 4 đạt |
| 6e | NXB 4 | 3 tác giả khác nhau dù tác giả D có 2 đầu sách |
| 6f | sách 1,2,201 | 1,2 đạt; 201 có Hemingway nhưng không do Nguyễn Văn A mượn |
| 7.1–3 | phòng 2,5; NV 101,001,999 | phòng trống NULL, phòng 5 33333.33; 0,1350,NULL |
| 7.4 | NV 101/102/103/104/105/106/107/108/109/110/111 | 0/0/30/60/60.01/99/149/150/151/99.99/100 giờ; thưởng 0/0/500/500/1000/1000/1200/1600/1600/1000/1200 |
| 7.5–6 | phòng 2/5; NV 001/103/101 | 0/2 dự án; 2/1/0 thân nhân; hai TVF giống nhau |
| 8.1 | dự án 04/12/11/13 | 0/1/2/7 NV; chỉ 13 đạt trong nhóm này |
| 8.2 | phòng 6/7/9 | phòng 6 đúng 2 không đạt; 7 có 2 lương >25000; 9 có 0 |
| 8.3–4 | phòng 7/8 | TB đúng 30000 loại; phòng 8 TB 32000, 3 NV, 0 nam |
| 8.5 | DA 01/02/03/04 | 3/1/0/0 NV phòng 5 |
| 9.1–2 | HD 1/2/3/4/5/6/7 | đã xong thiếu / đang mở / đủ / chưa trả / thừa / đủ nhiều phiếu / đang mở đã trả; chỉ HD1,4 thiếu sau nghiệm thu |
| 9.3 | HD1/2/3 | trước/đúng/sau 31-12-2002; chỉ HD1 đạt |
| 9.4–5 | thợ 1,2,3 | đồng hạng 2 việc; thợ 2 cao nhất trị giá 500 |
| 10.1 | T29/TIN/T31/T44/VAN/T46/TOAN | 29/30/31/44/45/46/60 tiết; chỉ 30 bắt buộc 120, từ 45 bắt buộc 150 |
| 10.2 | GV06/GV07, GV01 | cả hai kỳ / chưa coi / chủ nhiệm Văn coi môn khác |

## Lưu ý khi test

- Bài 1–3 không cần thêm bảng: nhập tham số trực tiếp.
- Dữ liệu vi phạm ràng buộc không được lưu cố định; thử INSERT/UPDATE trong môi trường test, dùng transaction/rollback hoặc demo có sẵn. 90_Verify.sql tự kiểm tra nhiều lỗi vi phạm, gồm UPDATE bảng liên quan ở bài 10.
- Các câu đề không rõ cách hiểu vẫn theo README (ví dụ đếm cuốn vật lý, quá hạn >=14). Đây là phạm vi các trường hợp tương đương và biên chính, không phải mọi tổ hợp dữ liệu có thể có.
- Không chạy thao tác thử trên database thật. Chưa đổi giao diện WinForms: các demo trigger hiện tại vẫn cố định; muốn thử tùy ý có thể dùng SSMS.
