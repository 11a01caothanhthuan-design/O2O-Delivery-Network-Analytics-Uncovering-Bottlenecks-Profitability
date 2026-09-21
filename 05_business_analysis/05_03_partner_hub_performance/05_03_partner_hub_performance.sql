USE DeliveryCenter;
GO

/******************************************************************************
Project : Delivery Center Analysis
File    : 05_03_partner_hub_performance.sql
Author  : Thuận Cao Thành

Purpose
------------------------------------------------------------------------------
Đánh giá Năng lực Vận hành của các Trung tâm Phân phối (Hubs tại TTTM)
và Quản trị Ma trận Rủi ro Đối tác Cửa hàng (Merchant Operational Risk).

LƯU Ý NGHIỆP VỤ:
- Tốc độ giao hàng nhanh tại Curitiba gắn liền với chi phí trợ giá tài xế cao.
- Cô lập các gian hàng có tỷ lệ hủy bất thường để phòng chống gian lận (Fraud)
  hoặc phát hiện tài khoản ảo (như cửa hàng MUSPUO SMIRU hủy 100%).
******************************************************************************/

-- 1. ĐÁNH GIÁ NĂNG LỰC HUB THEO THỜI GIAN GIAO HÀNG TRUNG BÌNH (HUB SPEED BENCHMARK)
SELECT 
    h.hub_name,
    h.hub_city,
    COUNT(o.order_id) AS total_finished_orders,
    ROUND(AVG(o.delivery_time_minutes), 2) AS avg_delivery_time_mins,
    -- Phân loại mức độ hiệu quả
    CASE 
        WHEN AVG(o.delivery_time_minutes) <= 20 THEN N'Xuất sắc (Dưới 20 phút)'
        WHEN AVG(o.delivery_time_minutes) <= 30 THEN N'Đạt chuẩn (20 - 30 phút)'
        ELSE N'Cần cải thiện (> 30 phút)'
    END AS operational_speed_tier
FROM clean.Orders o
INNER JOIN clean.Stores s ON o.store_id = s.store_id
INNER JOIN clean.Hubs h ON s.hub_id = h.hub_id
WHERE o.order_status = 'FINISHED' 
  AND o.delivery_time_minutes IS NOT NULL
GROUP BY h.hub_name, h.hub_city
ORDER BY avg_delivery_time_mins ASC; -- Hub nào thời gian thấp nhất xếp trên
GO

-- 2. ĐÁNH GIÁ MA TRẬN RỦI RO CỬA HÀNG: TOP GIAN HÀNG CÓ TỶ LỆ HỦY ĐƠN CAO NHẤT (Điều kiện > 50 đơn)
WITH StoreCancelRate AS (
    SELECT 
        s.store_id,
        s.store_name,
        s.store_segment,
        h.hub_city,
        COUNT(o.order_id) AS total_orders,
        SUM(CASE WHEN o.order_status = 'CANCELED' THEN 1 ELSE 0 END) AS canceled_orders
    FROM clean.Orders o
    INNER JOIN clean.Stores s ON o.store_id = s.store_id
    INNER JOIN clean.Hubs h ON s.hub_id = h.hub_id
    GROUP BY s.store_id, s.store_name, s.store_segment, h.hub_city
)
SELECT 
    store_id,
    store_name,
    store_segment,
    hub_city,
    total_orders,
    canceled_orders,
    ROUND((canceled_orders * 100.0) / NULLIF(total_orders, 0), 2) AS cancel_rate_pct,
    CASE 
        WHEN (canceled_orders * 100.0) / total_orders = 100 THEN N'Báo động đỏ (Lỗi hệ thống / Gian lận)'
        WHEN (canceled_orders * 100.0) / total_orders >= 40 THEN N'Rủi ro cao (Cần chế tài)'
        WHEN (canceled_orders * 100.0) / total_orders >= 25 THEN N'Cảnh báo (Cần hỗ trợ vận hành)'
        ELSE N'Bình thường'
    END AS risk_classification
FROM StoreCancelRate
WHERE total_orders > 50
ORDER BY cancel_rate_pct DESC;
GO