CREATE DATABASE ss06_bai02;
USE ss06_bai02;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(10, 2)
);

INSERT INTO Rooms (room_id, hotel_id, room_name, price_per_night) VALUES
(1, 1, 'Standard Room', 500000),
(2, 1, 'Deluxe Room', 800000),
(3, 1, 'Executive Suite', 1200000),
(4, 2, 'Single Bed', 300000),
(5, 2, 'Double Bed', 550000);
-- Đoạn code mẫu đề cho bị lỗi vì mâu thuẫn logic giữa cột được chọn select với cột được nhóm, mọi cột trong danh sách select bắt buộc phải nằm trong mệnh đề GROUPBY hoặc trong các hàm tổng hợp.
SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;