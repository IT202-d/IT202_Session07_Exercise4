/*
Khái nghiêm tử thi:
B1: chuyển đổi thành phép so sánh phủ định
NOT (id = 1 OR id = 2 id = NULL )

B2: áp dụng định luật De Morgan:
(id != 1) AND (id != 2) AND (id != NULL)

B3: đánh giá giá trị NULL
Trong SQL id != NULL luôn trả về kết quả UNKNOWN.

B4: kết luật logic AND:
Bất kể (id != 1) hay (id != 2) là TRUE hay FALSE, thì khi kết hợp với AND UNKNOWN, kết quả cuối 
cùng chỉ có thể là FALSE hoặc NUKNOWN.

GIẢI PHÁP KIẾN TRÚC: Để bảo vệ câu lênh khỏi dữ liệu rác NULL trong tương lai, phải vá mệnh đề
loại bỏ giá trị NULL ngay trong Subquery.
Mệnh đề cần vá: WHERE course_id IS NOT NULL
*/

-- Dùng NOT IN vá lỗ NULL
SELECT *
FROM Courses
WHERE id NOT IN (
	SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL
);

-- DÙNG NOT EXISTS (An toàn tuyệt đối)
SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
	SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);