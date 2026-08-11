USE DeliveryCenter;
GO

-- 1. PHÂN TÍCH NHỊP ĐỘ: KHUNG GIỜ CAO ĐIỂM VÀ TỶ LỆ HỦY ĐƠN
SELECT 
    order_created_hour AS peak_hour,
    COUNT(order_id) AS total_orders,
    SUM(CASE WHEN order_status = 'CANCELED' THEN 1 ELSE 0 END) AS canceled_orders,
    ROUND(
        SUM(CASE WHEN order_status = 'CANCELED' THEN 1 ELSE 0 END) * 100.0 / COUNT(order_id), 2
    ) AS cancel_rate_pct
FROM clean.Orders
GROUP BY order_created_hour
ORDER BY total_orders DESC;
GO

-- 2. PHÂN RÃ QUY TRÌNH (Tính trung bình số phút tiêu tốn cho từng khâu)
SELECT 
    -- Thời gian từ lúc Tạo đơn -> Nhà hàng bấm Nhận
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_created, order_moment_accepted)), 2) AS avg_accept_time,
    
    -- Thời gian từ lúc Nhận -> Nhà bếp làm xong (Production Time)
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_accepted, order_moment_ready)), 2) AS avg_production_time,
    
    -- Thời gian chờ Tài xế đến lấy hàng
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_ready, order_moment_collected)), 2) AS avg_wait_driver_time,
    
    -- Thời gian vận chuyển trên đường (Transit Time)
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_delivering, order_moment_delivered)), 2) AS avg_transit_time,
    
    -- Tổng thời gian Khách hàng phải chờ (Customer Lead Time)
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_created, order_moment_delivered)), 2) AS avg_lead_time
FROM clean.Orders
WHERE order_status = 'FINISHED' 
  AND order_moment_delivered IS NOT NULL;
GO