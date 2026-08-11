USE DeliveryCenter;
GO

-- 1. CƠ CẤU NGUỒN LỰC VẬN CHUYỂN
SELECT 
    dr.driver_modal AS vehicle_type,
    dr.driver_type AS employment_type,
    COUNT(o.order_id) AS total_deliveries
FROM clean.Orders o
INNER JOIN clean.Deliveries d ON o.delivery_order_id = d.delivery_order_id
INNER JOIN clean.Drivers dr ON d.driver_id = dr.driver_id
WHERE o.order_status = 'FINISHED' 
  AND d.delivery_status = 'DELIVERED'
GROUP BY dr.driver_modal, dr.driver_type
ORDER BY total_deliveries DESC;
GO

-- 2. TOP 5 TÀI XẾ XUẤT SẮC NHẤT (Dựa trên số đơn giao thành công)
SELECT TOP 5
    dr.driver_id,
    dr.driver_modal,
    COUNT(o.order_id) AS total_successful_deliveries,
    -- Khoảng cách trung bình mỗi chuyến
    ROUND(AVG(d.delivery_distance_meters), 2) AS avg_distance_meters
FROM clean.Orders o
INNER JOIN clean.Deliveries d ON o.delivery_order_id = d.delivery_order_id
INNER JOIN clean.Drivers dr ON d.driver_id = dr.driver_id
WHERE o.order_status = 'FINISHED' 
  AND d.delivery_status = 'DELIVERED'
GROUP BY dr.driver_id, dr.driver_modal
ORDER BY total_successful_deliveries DESC;
GO