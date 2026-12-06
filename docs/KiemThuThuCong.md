# Checklist chạy thực tế

Chạy SQL 01–06, sql/BaiTap/Bai01–Bai10, 07_TestData.sql, rồi 90_Verify.sql trên dữ liệu mẫu mới. Kết quả kỳ vọng (không phải log thực thi):

| Mục | Dữ liệu | Kỳ vọng |
|---|---|---|
| 1 | n=7 | 0,1,1,2,3,5,8 |
| 1 | n=93, 94 | 93 dòng; 0 dòng |
| 2 | 1,-3,2 / 1,2,1 / 1,0,1 | 2 và 1 / -1 kép / vô nghiệm |
| 2 | 0,2,-4 / 0,0,0 | 2 / vô số nghiệm |
| 3 | 2006 / 0 | năm hiện tại - 2006 / NULL |
| 4a | 1,3,9999 | người lớn, trẻ em, thông báo không tìm thấy |
| 4b | ISBN01, ISBN02 | 1 và 0 cuốn chưa mượn |
| 4c | mặc định | độc giả 1,2 và 101–107 |
| 4d | mặc định | 105–107 trong nhóm mới; dữ liệu cũ phụ thuộc ngày |
| 4e | mặc định | người lớn 1, trẻ 3; người lớn 101, trẻ 108 |
| 5.1 | demo | ISBN02/1 yes, đầu sách yes |
| 5.2 | demo | ISBN01/2 no, đầu sách no |
| 5.3 | demo | ISBN03 cả hai no, đầu sách no |
| 5.4 | demo | 3 thông báo "Đã thêm mới tựa sách"; tựa 999 không lưu |
| 6a | mặc định | 300 đầu sách; sách 2 có 2 tác giả |
| 6b | mặc định | Nguyễn Văn A 5 cuốn; DG12 6 cuốn |
| 6c | mặc định | 100,99,0,101 |
| 6d | mặc định | NXB 1 và 4 |
| 6e | mặc định | 2,1,0,3 tác giả |
| 6f | mặc định | sách 1 và 2, lần lượt 1 và 2 tác giả |
| 7.1 | 5 | 33333.33 |
| 7.2 | 001 / 007 | 1350 / 0 |
| 7.3 | mặc định | phòng 5:33333.33; 4:24666.67; 1:30000; 2:NULL |
| 7.4 | 29,30,60,61,99,100,149,150 | 0,500,500,1000,1000,1200,1200,1600 |
| 7.5 | mặc định | phòng 5 có 2 dự án, phòng 2 có 0 |
| 7.6 | hai cách | cùng bảng 18 NV |
| 8.1 | mặc định | DA 01, 02 và 13 |
| 8.2 | mặc định | phòng 5:2, phòng 4:2 |
| 8.3/8.4 | mặc định | phòng 5:3 NV, 2 NV nam; phòng 8:3 NV, 0 nam |
| 8.5 | mặc định | DA 01:3, 02:1, 03:0, 04:0 |
| 9.1 | mặc định | thợ 2,3,4,5,6 |
| 9.2 | mặc định | HD1 thiếu 150; HD4 thiếu 100 |
| 9.3 | mặc định | HD1 |
| 9.4 | mặc định | thợ 1,2,3 đồng hạng |
| 9.5 | mặc định | thợ 2, tổng 500 |
| 10.1a–c | hợp lệ / vi phạm | thành công hoặc lỗi từ SQL, đều không lưu demo |
| 10.2a | mặc định | GV01, GV02, GV06 |
| 10.2b | mặc định | GV01, GV02, GV04, GV06 |
| 10.2c | mặc định | GV03, GV05, GV07 |
| 10.2d | mặc định | môn VAN, 1 lịch |
| 10.2e | mặc định | GV01 coi thi TOAN và T46 |

## WinForms

- [ ] Server sai: kết nối báo lỗi, nút bài chưa kết nối không được thực thi.
- [ ] Server đúng: form con mở, mỗi câu trả về đúng kết quả bảng.
- [ ] Nhập số sai kiểu, chuỗi rỗng hoặc dài quá mức: báo lỗi, không thực thi SQL.
- [ ] Bài 5: thấy PRINT trong vùng thông báo, mở lại demo cho kết quả lặp lại.
- [ ] Bài 10: thử cả hợp lệ và vi phạm, kiểm tra dữ liệu vẫn giữ nguyên.
- [ ] Chụp ảnh kết quả thật để bổ sung Word.
