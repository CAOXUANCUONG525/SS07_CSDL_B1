/*
1.Phân tích: Giải thích bản chất toán học của toán tử = khi kết hợp với Subquery. Vì sao việc ông A có nhiều khóa học lại làm sập hệ thống?
Toán tử = không thể so sánh một giá trị đơn lẻ với một "tập hợp" giá trị, dẫn đến lỗi "Subquery returns more than 1 row" (Truy vấn con trả về nhiều hơn 1 dòng).
=>Giải pháp là thay toán tử = bằng in
*/
-- 2.Sưa lỗi
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);
