/*
	1. Bảo vệ quan điểm: 
    Cơ chế "Short-circuit" (Dừng sớm) của EXISTS:
	- EXISTS/NOT EXISTS: Hoạt động theo cơ chế Boolean. Khi database quét bảng Payments, ngay khi nó tìm thấy ít nhất một dòng thỏa mãn điều
    kiện student_id, nó sẽ dừng việc quét và trả về kết quả ngay lập tức (True/False). Nó không quan tâm có bao nhiêu dòng trùng lặp phía sau.
	- IN/NOT IN: Ngược lại, toán tử này buộc database phải xây dựng một danh sách (List) toàn bộ các giá trị từ truy vấn con trước,
    sau đó mới so sánh.
    - Hiệu năng thực tế:Với NOT EXISTS, database engine (như MySQL hay PostgreSQL) thường thực hiện phép nối Anti-Semi Join. Đây là một thuật
    toán tối ưu, nó chỉ cần kiểm tra sự tồn tại trong Index của bảng Payments, giúp giảm thiểu tối đa việc đọc dữ liệu từ ổ đĩa (I/O).
*/

-- 2. Thực thi:
SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1 -- phép thử tồn tại
    FROM Payments p 
    WHERE p.student_id = s.student_id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date <= '2024-12-31'
);
