CREATE DATABASE Anti_Fraud_DB;
USE Anti_Fraud_DB;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    status VARCHAR(20) -- 'COMPLETED', 'CANCELLED', 'PENDING'
);

INSERT INTO Bookings (user_id, status) VALUES 
(101, 'CANCELLED'), (101, 'CANCELLED'), (101, 'CANCELLED'), (101, 'CANCELLED'), (101, 'CANCELLED'), (101, 'CANCELLED'), -- User 101: 6 hủy
(101, 'COMPLETED'), (101, 'COMPLETED'), (101, 'COMPLETED'), (101, 'COMPLETED'), -- Tổng 10 đơn (Thỏa mãn)
(102, 'CANCELLED'), (102, 'CANCELLED'), (102, 'CANCELLED'), -- User 102: 3 hủy (Loại)
(103, 'CANCELLED'), (103, 'CANCELLED'), (103, 'CANCELLED'), (103, 'CANCELLED'), (103, 'CANCELLED'), (103, 'CANCELLED'), -- User 103: 6 hủy
(103, 'COMPLETED'); -- Tổng 7 đơn (Loại vì tổng < 10)

/*
Input: Bảng dữ liệu thô với hàng ngàn bản ghi đơn lẻ.

Xử lý (Flow): Sử dụng CASE WHEN bên trong hàm SUM.

Với mỗi dòng, nếu status = 'CANCELLED', ta gán giá trị 1, ngược lại gán 0.

Hàm SUM sẽ cộng dồn các số 1 này lại, tạo ra kết quả tương đương với việc "đếm có điều kiện".

Output: Danh sách các user_id vi phạm cả hai ngưỡng (Tổng đơn ≥ 10 VÀ Đơn hủy > 5).

*/

SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS total_cancelled
FROM Bookings
GROUP BY user_id
HAVING COUNT(*) >= 10 AND total_cancelled > 5;

-- Tại sao dùng SUM thay vì COUNT?: Nếu dùng COUNT(CASE WHEN...), hàm này vẫn đếm các giá trị 0 (vì 0 vẫn là một giá trị tồn tại). 
-- Bằng cách dùng SUM(1 hoặc 0), ta chỉ thực sự tích lũy giá trị khi điều kiện thỏa mãn.