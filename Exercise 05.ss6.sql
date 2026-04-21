/*
Trong SQL, NULL không phải là một giá trị, mà là sự thiếu vắng giá trị (Unknown).
Giải thích bằng toán học:
Phép toán NOT IN (1, 2, NULL) tương đương với việc kiểm tra
Trong logic SQL, bất kỳ phép so sánh nào với NULL
 đều trả về kết quả là Unknown (Không xác định).
Vì dùng toán tử AND, chỉ cần một vế là Unknown, 
toàn bộ biểu thức sẽ không bao giờ trả về True.
Hậu quả: Câu lệnh sẽ không trả về bất kỳ dòng dữ liệu nào, 
dù thực tế có hàng nghìn phòng đang bị "chết".
Thiết kế giải pháp an toàn
Có hai cách phổ biến để khắc phục bẫy NULL:
Cách 1 (Sửa Subquery): Thêm điều kiện WHERE room_id IS NOT NULL 
vào trong câu truy vấn phụ để đảm bảo danh sách so sánh luôn sạch.
Cách 2 (Dùng LEFT JOIN): Nối bảng Rooms với bảng Bookings. 
Những phòng nào không có đơn đặt hàng thì các cột từ bảng Bookings sẽ mang giá trị NULL. 
Đây là cách làm tối ưu và an toàn nhất.
*/
DROP DATABASE IF EXISTS baiTapss6;
CREATE DATABASE baiTapss6;
USE baiTapss6;

-- danh mục phòng
CREATE TABLE Rooms (
    id INT PRIMARY KEY,
    room_name VARCHAR(255)
);
-- đơn đặt phòng
CREATE TABLE Bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT NULL 
);

-- Chèn dữ liệu mẫu
INSERT INTO Rooms (id, room_name) VALUES
(101, 'Phòng Deluxe 01'), 
(102, 'Phòng Deluxe 02'), 
(103, 'Phòng Tổng Thống'), 
(104, 'Phòng Gia Đình');  

INSERT INTO Bookings (room_id) VALUES
(101), 
(102), 
(NULL); 

SELECT 
    r.id AS room_id, 
    r.room_name
FROM 
    Rooms r
LEFT JOIN 
    Bookings b ON r.id = b.room_id
WHERE 
    b.room_id IS NULL; 