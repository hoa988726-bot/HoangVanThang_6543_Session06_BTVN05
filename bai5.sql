-- Chỉ cần 1 giá trị NULL trong tập con, toàn bộ biểu thức NOT IN trở thành UNKNOWN cho mọi dòng → query trả về rỗng.
-- Cách 1: Sửa Subquery (loại NULL khỏi tập con)
-- Cách 2: Dùng LEFT JOIN + IS NULL
-- SQL hoàn chỉnh :

SELECT r.room_id, r.room_name
FROM Rooms r
WHERE r.room_id NOT IN (
    SELECT b.room_id
    FROM Bookings b
    WHERE b.room_id IS NOT NULL
);