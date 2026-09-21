USE DeliveryCenter;
GO

/******************************************************************************
Project : Delivery Center Analysis
File    : 05_04_driver_analytics.sql
Author  : Thuận Cao Thành

Purpose
------------------------------------------------------------------------------
Phân tích Cơ cấu Nguồn lực Đội xe (Workforce Structure), 
Đánh giá vai trò của Nền kinh tế Chia sẻ (Gig-Economy vs Logistic Operator)
và Phân tích Chiến thuật Di chuyển của Top Tài xế Xuất sắc nhất.
******************************************************************************/

-- 1. CƠ CẤU NGUỒN LỰC VẬN CHUYỂN & PHÂN BỔ PHƯƠNG TIỆN
SELECT 
    dr.driver_modal AS vehicle_type,
    dr.driver_type AS employment_type,
    COUNT(o.order_id) AS total_deliveries,
    -- Tỷ trọng đóng góp đơn hàng (%)
    ROUND(
        COUNT(o.order_id) * 100.0 / SUM(COUNT(o.order_id)) OVER(), 2
    ) AS pct_share
FROM clean.Orders o
INNER JOIN clean.Deliveries d ON o.delivery_order_id = d.delivery_order_id
INNER JOIN clean.Drivers dr ON d.driver_id = dr.driver_id
WHERE o.order_status = 'FINISHED' 
  AND d.delivery_status = 'DELIVERED'
GROUP BY dr.driver_modal, dr.driver_type
ORDER BY total_deliveries DESC;
GO

-- 2. TOP TÀI XẾ CÁ NHÂN XUẤT SẮC NHẤT (ĐÃ LỌC TÀI KHOẢN GOM/TEST ĐỘI XE)
-- Đánh giá tương quan giữa năng suất (số đơn) và cự ly di chuyển trung bình
SELECT TOP 5
    dr.driver_id,
    dr.driver_modal AS vehicle_type,
    dr.driver_type AS employment_type,
    COUNT(o.order_id) AS total_successful_deliveries,
    -- Khoảng cách trung bình mỗi chuyến (mét)
    ROUND(AVG(d.delivery_distance_meters), 2) AS avg_distance_meters,
    -- Phân loại chiến thuật nhận đơn
    CASE 
        WHEN AVG(d.delivery_distance_meters) <= 3000 THEN N'Chiến thuật Vùng lõi (Bán kính hẹp <= 3km)'
        WHEN AVG(d.delivery_distance_meters) <= 4500 THEN N'Chiến thuật Bán kính tiêu chuẩn (3km - 4.5km)'
        ELSE N'Chiến thuật Đường dài (> 4.5km)'
    END AS routing_strategy
FROM clean.Orders o
INNER JOIN clean.Deliveries d ON o.delivery_order_id = d.delivery_order_id
INNER JOIN clean.Drivers dr ON d.driver_id = dr.driver_id
WHERE o.order_status = 'FINISHED' 
  AND d.delivery_status = 'DELIVERED'
GROUP BY dr.driver_id, dr.driver_modal, dr.driver_type
ORDER BY total_successful_deliveries DESC;
GO