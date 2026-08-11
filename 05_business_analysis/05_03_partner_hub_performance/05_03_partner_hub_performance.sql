USE DeliveryCenter;
GO

-- 1. ĐÁNH GIÁ NĂNG LỰC HUB THEO THỜI GIAN GIAO HÀNG
SELECT 
    h.hub_name,
    h.hub_city,
    COUNT(o.order_id) AS total_finished_orders,
    ROUND(AVG(o.delivery_time_minutes), 2) AS avg_delivery_time_mins
FROM clean.Orders o
INNER JOIN clean.Stores s ON o.store_id = s.store_id
INNER JOIN clean.Hubs h ON s.hub_id = h.hub_id
WHERE o.order_status = 'FINISHED' 
  AND o.delivery_time_minutes IS NOT NULL
GROUP BY h.hub_name, h.hub_city
ORDER BY avg_delivery_time_mins ASC; -- Hub nào thời gian thấp nhất xếp trên
GO

-- 2. ĐÁNH GIÁ RỦI RO STORE: TOP 10 CỬA HÀNG CÓ TỶ LỆ HỦY ĐƠN CAO NHẤT (Điều kiện > 50 đơn)
WITH StoreCancelRate AS (
    SELECT 
        s.store_name,
        s.store_segment,
        COUNT(o.order_id) AS total_orders,
        SUM(CASE WHEN o.order_status = 'CANCELED' THEN 1 ELSE 0 END) AS canceled_orders
    FROM clean.Orders o
    INNER JOIN clean.Stores s ON o.store_id = s.store_id
    GROUP BY s.store_name, s.store_segment
)
SELECT 
    store_name,
    store_segment,
    total_orders,
    canceled_orders,
    ROUND((canceled_orders * 100.0) / total_orders, 2) AS cancel_rate_pct
FROM StoreCancelRate
WHERE total_orders > 50
ORDER BY cancel_rate_pct DESC;
GO