USE DeliveryCenter;
GO

/******************************************************************************
Project : Delivery Center Analysis
File    : 05_01_revenue_and_growth.sql
Author  : Thuận Cao Thành

Purpose
------------------------------------------------------------------------------
Phân tích Tổng quan Tài chính (GMV), Tăng trưởng theo tháng (MoM Growth)
và Cơ cấu Doanh thu chéo giữa Kênh phân phối (Channel) và Ngành hàng (Segment).

LƯU Ý NGHIỆP VỤ:
- GMV (Gross Merchandise Value) = order_amount (tiền hàng) + order_delivery_fee (phí ship thu từ khách).
- Tuyệt đối KHÔNG cộng order_delivery_cost vào doanh thu vì đây là chi phí trả cho tài xế (Expense).
******************************************************************************/

-- 1. TỔNG QUAN TÀI CHÍNH & TĂNG TRƯỞNG THEO THÁNG (MoM Growth)
WITH MonthlyMetrics AS (
    SELECT 
        order_created_month AS [Month],
        COUNT(order_id) AS total_orders,
        -- Doanh thu tiền hàng thuần
        SUM(order_amount) AS total_merchandise_value,
        -- Cước phí giao hàng thu từ khách
        SUM(order_delivery_fee) AS total_delivery_fee,
        -- Tổng giá trị giao dịch khách hàng thanh toán (GMV / Gross Bill)
        SUM(order_amount + order_delivery_fee) AS total_gmv,
        -- Chi phí vận chuyển thực tế trả cho tài xế (Chi phí)
        SUM(order_delivery_cost) AS total_delivery_cost
    FROM clean.Orders
    WHERE order_status = 'FINISHED'
    GROUP BY order_created_month
)
SELECT 
    [Month],
    total_orders,
    total_merchandise_value,
    total_delivery_fee,
    total_gmv,
    total_delivery_cost,
    -- Giá trị trung bình trên mỗi đơn hàng (AOV)
    ROUND(total_gmv / NULLIF(total_orders, 0), 2) AS AOV,
    -- Tỷ lệ tăng trưởng GMV so với tháng trước (%)
    ROUND(
        (total_gmv - LAG(total_gmv) OVER(ORDER BY [Month])) * 100.0 / 
        NULLIF(LAG(total_gmv) OVER(ORDER BY [Month]), 0), 2
    ) AS gmv_growth_pct
FROM MonthlyMetrics;
GO

-- 2. TỶ TRỌNG DOANH THU THEO KÊNH VÀ NGÀNH HÀNG (OMNICHANNEL DYNAMICS)
SELECT 
    c.channel_type,
    s.store_segment,
    COUNT(o.order_id) AS total_orders,
    SUM(o.order_amount) AS total_merchandise_value,
    SUM(o.order_delivery_fee) AS total_delivery_fee,
    -- Tổng GMV
    SUM(o.order_amount + o.order_delivery_fee) AS total_gmv,
    -- Giá trị đơn hàng trung bình (AOV)
    ROUND(SUM(o.order_amount + o.order_delivery_fee) / NULLIF(COUNT(o.order_id), 0), 2) AS AOV,
    -- Tỷ trọng đóng góp GMV trong toàn hệ thống (%)
    ROUND(
        SUM(o.order_amount + o.order_delivery_fee) * 100.0 / 
        SUM(SUM(o.order_amount + o.order_delivery_fee)) OVER(), 2
    ) AS gmv_contribution_pct
FROM clean.Orders o
LEFT JOIN clean.Channels c ON o.channel_id = c.channel_id
LEFT JOIN clean.Stores s ON o.store_id = s.store_id
WHERE o.order_status = 'FINISHED'
GROUP BY 
    c.channel_type, 
    s.store_segment
ORDER BY 
    total_gmv DESC;
GO