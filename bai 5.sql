-- Giải Thích và cách giải quyết

-- Để giải quyết bài toán vừa hiển thị thông tin chi tiết của từng khóa học (`title`, `price`) vừa so sánh với giá trung bình của toàn bộ hệ thống, ta sử dụng **Scalar Subquery** bên trong mệnh đề `SELECT`.

-- Scalar Subquery là một truy vấn con trả về duy nhất 1 giá trị. Trong bài toán này:

-- sql
-- SELECT AVG(price) FROM courses

-- trả về giá trung bình của toàn bộ khóa học trên sàn

-- Khi đặt truy vấn này trực tiếp trong `SELECT`, SQL sẽ:

-- Giữ nguyên từng dòng dữ liệu của mỗi khóa học
-- Đồng thời gắn thêm giá trị trung bình toàn hệ thống vào từng dòng để tính toán

-- Nhờ đó ta không cần dùng `GROUP BY`, tránh việc dữ liệu bị gộp thành 1 dòng và mất thông tin chi tiết từng khóa học.

-- Câu lệnh SQL hoàn chỉnh


SELECT 
    title,
    price,
    price - (
        SELECT AVG(price)
        FROM courses
    ) AS Price_Difference
FROM courses;


-- Ý nghĩa kết quả

-- `title`: Tên khóa học
-- `price`: Giá khóa học
-- `Price_Difference`: Mức chênh lệch giữa giá khóa học hiện tại và giá trung bình của toàn bộ hệ thống

--    Dương → khóa học đắt hơn mặt bằng chung
--    Âm → khóa học rẻ hơn mặt bằng chung
--    Bằng 0 → bằng đúng giá trung bình
