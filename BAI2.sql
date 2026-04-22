SELECT SUM(total_spent)
FROM(
SELECT student_id, SUM(amount) as total_spent
FROM Payments
GROUP BY student_id
HAVING SUM(amount) > 10000000
);
/*
Đây là kết quả tạm thời của một SELECT
Và SQL coi nó như một bảng thật để truy vấn tiếp
được gọi là bảng dẫn xuất 

Vì sao bắt buộc phải có ALIAS?
--> Trong chuẩn SQL, mọi bảng trong FROM đều phải có tên
Bảng thật → đã có tên 
Bảng ảo → phải tự đặt tên
Nếu không đặt, SQL sẽ rơi vào tình trạng mơ hồ

sửa đúng 
*/
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS t;

-- t chính là tên của bảng dẫn xuất