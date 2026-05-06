create database session6_bt1;

use session6_bt1;

-- đoạn code này gặp một vấn đề là câu lệnh điều kiện chạy trước khi gom nhóm nên bị lỗi 
-- đoạn code sửa lại như sau 

SELECT city, SUM(total_price) AS revenue
FROM Bookings
GROUP BY city
HAVING status = 'COMPLETED' AND SUM(total_price) > 0;