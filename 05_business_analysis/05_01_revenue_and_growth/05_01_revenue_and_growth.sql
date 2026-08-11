USE DeliveryCenter;
GO

-- 1. TỔNG QUAN TÀI CHÍNH & TĂNG TRƯỞNG THEO THÁNG (MoM Growth)
WITH MonthlyMetrics AS (
    SELECT 
        order_created_month AS [Month],
        COUNT(order_id) AS total_orders,
        SUM(order_amount + order_delivery_fee + order_delivery_cost) AS total_revenue
    FROM clean.Orders
    WHERE order_status = 'FINISHED'
    GROUP BY order_created_month
)
SELECT 
    [Month],
    total_orders,
    total_revenue,
    -- Giá trị trung bình trên mỗi đơn (AOV)
    ROUND(total_revenue / NULLIF(total_orders, 0), 2) AS AOV,
    -- Tỷ lệ tăng trưởng Doanh thu so với tháng trước (%)
    ROUND(
        (total_revenue - LAG(total_revenue) OVER(ORDER BY [Month])) * 100.0 / 
        NULLIF(LAG(total_revenue) OVER(ORDER BY [Month]), 0), 2
    ) AS revenue_growth_pct
FROM MonthlyMetrics;
GO

-- 2. TỶ TRỌNG DOANH THU THEO KÊNH VÀ NGÀNH HÀNG
SELECT 
    c.channel_type,
    s.store_segment,
    COUNT(o.order_id) AS total_orders,
    SUM(o.order_amount + o.order_delivery_fee + o.order_delivery_cost) AS total_revenue
FROM clean.Orders o
LEFT JOIN clean.Channels c ON o.channel_id = c.channel_id
LEFT JOIN clean.Stores s ON o.store_id = s.store_id
WHERE o.order_status = 'FINISHED'
GROUP BY 
    c.channel_type, 
    s.store_segment
ORDER BY 
    total_revenue DESC;
GO