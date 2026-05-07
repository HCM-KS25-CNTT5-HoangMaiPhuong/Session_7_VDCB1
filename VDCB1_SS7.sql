SELECT *
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);
/*Toán tử `=` trong SQL chỉ dùng để so sánh một giá trị với đúng một giá trị khác. Vì vậy khi kết hợp với Subquery,
 phần truy vấn con bắt buộc phải trả về duy nhất một dòng dữ liệu. Ban đầu giảng viên Trần Văn A chỉ có một khóa học
 nên Subquery chỉ trả về một mức giá và câu lệnh hoạt động bình thường. Tuy nhiên sau khi ông A mở thêm nhiều khóa
 học với các mức giá khác nhau, Subquery trả về nhiều dòng dữ liệu cùng lúc. Khi đó toán tử `=` không biết phải so 
 sánh với giá trị nào vì nó không được thiết kế để xử lý nhiều kết quả, dẫn đến lỗi “Subquery returns more than 1 
 row” và làm hệ thống bị sập.
