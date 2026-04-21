-- lấy dữ liệu từ bảng Bookings
-- chỉ lấy những đơn đã hoàn thành (COMPLETED)
-- gom nhóm theo hotel_id
-- đếm số đơn của mỗi khách sạn
-- tính trung bình tiền mỗi đơn
-- lọc ra khách sạn nào có >= 50 đơn và trung bình > 3000000

-- so sánh 
-- cách 1: lấy hết rồi mới lọc → dư dữ liệu → chậm
-- cách 2: lọc trước → ít dữ liệu → nhanh hơn

SELECT hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND 
    AVG(total_price) > 3000000;