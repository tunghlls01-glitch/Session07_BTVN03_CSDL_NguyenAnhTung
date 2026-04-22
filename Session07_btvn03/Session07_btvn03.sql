/*
Bảo vệ quan điểm: Dưới góc độ của một Tech Lead quản lý Database 5 triệu users, hãy giải thích cơ chế 'Short-circuit' (Dừng sớm) của EXISTS. 
Tại sao trong trường hợp này, bạn B lại là người chiến thắng về mặt hiệu năng (Performance)?

- Trả lời của em là: 
WHERE id NOT IN (...) Nhược điểm lớn là phải quét toàn bộ subquery trước, với 5 triệu USERS + bảng Payments lớn dẫn đến cực nặng
và khi 1 giá trị NULL kết quả trả về 0 dòng.
Còn  WHERE NOT EXISTS (...) nếu tìm thấy 1 dòng là dừng, tìm cực nhanh, không cần đọc hết bảng và gặp NULL bỏ qua
Nên là em theo bạn B chọn WHERE NOT EXISTS (...)
*/
SELECT s.email
FROM Students s
WHERE NOT EXISTS (
	SELECT p.payment_id
    FROM Payments p 
	WHERE p.student_id = s.student_id
    AND p.payment_date >= '2024-01-01'
	AND p.payment_date < '2025-01-01'
);