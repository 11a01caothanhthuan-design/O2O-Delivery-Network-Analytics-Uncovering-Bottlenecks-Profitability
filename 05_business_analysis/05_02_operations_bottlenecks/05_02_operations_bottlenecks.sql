USE DeliveryCenter;
GO

/******************************************************************************
Project : Delivery Center Analysis
File    : 05_02_operations_bottlenecks.sql
Author  : Thuận Cao Thành

Purpose
------------------------------------------------------------------------------
Phân tích Hiệu suất Vận hành, Phân rã Vòng đời Đơn hàng (Customer Lead Time)
và Cô lập các Điểm nghẽn Quy trình (Operational Bottlenecks).

LƯU Ý NGHIỆP VỤ (CRITICAL INSIGHT):
- Sự phân kỳ giữa Số Trung bình (Mean = 119 phút) và Số Trung vị (Median = 44 phút):
  + Phân phối thời gian bị lệch phải (Right-skewed) do có sự xuất hiện của Đơn đặt trước (Scheduled Orders).
  + Khâu "Chờ cửa hàng nhận" có Mean = 49.6 phút nhưng Median = 0.0 phút (50% đơn được nhận ngay lập tức).
  + Khoảng thời gian xử lý nội bộ tại Hub TTTM (Expedition): gom hàng từ gian hàng về Hub trung tâm và đóng gói bàn giao cho tài xế.
******************************************************************************/

-- 1. PHÂN TÍCH NHỊP ĐỘ: KHUNG GIỜ CAO ĐIỂM VÀ TỶ LỆ HỦY ĐƠN (PEAK HOURS VS CANCEL RATE)
SELECT 
    order_created_hour AS peak_hour,
    COUNT(order_id) AS total_orders,
    SUM(CASE WHEN order_status = 'CANCELED' THEN 1 ELSE 0 END) AS canceled_orders,
    ROUND(
        SUM(CASE WHEN order_status = 'CANCELED' THEN 1 ELSE 0 END) * 100.0 / NULLIF(COUNT(order_id), 0), 2
    ) AS cancel_rate_pct
FROM clean.Orders
GROUP BY order_created_hour
ORDER BY total_orders DESC;
GO

-- 2. PHÂN RÃ TOÀN DIỆN VÒNG ĐỜI ĐƠN HÀNG (LEAD TIME BREAKDOWN)
-- Phân tích từng mắt xích từ lúc tạo đơn đến khi giao tận tay khách hàng
SELECT 
    COUNT(order_id) AS total_analyzed_orders,
    
    -- 1. Khâu tiếp nhận: Tạo đơn -> Cửa hàng bấm Nhận
    -- (Bị kéo dài do đơn hẹn giờ - Scheduled Orders)
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_created, order_moment_accepted)), 2) AS avg_accept_time_mins,
    
    -- 2. Khâu chế biến: Bấm Nhận -> Bếp làm xong (Production Time)
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_accepted, order_moment_ready)), 2) AS avg_production_time_mins,
    
    -- 3. Khâu gom hàng: Bếp xong -> Runner lấy hàng mang về Hub TTTM
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_ready, order_moment_collected)), 2) AS avg_runner_collect_time_mins,
    
    -- 4. Khâu điều phối tại Hub: Hàng tại Hub -> Đóng gói & Bàn giao tài xế (Hub Expedition)
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_collected, order_moment_delivering)), 2) AS avg_hub_expedition_time_mins,
    
    -- 5. Khâu giao vận chặng cuối: Tài xế chạy trên đường -> Giao tận tay khách (Transit Time)
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_delivering, order_moment_delivered)), 2) AS avg_transit_time_mins,
    
    -- 6. TỔNG THỜI GIAN CHỜ TOÀN TRÌNH CỦA KHÁCH (Customer Lead Time)
    ROUND(AVG(DATEDIFF(MINUTE, order_moment_created, order_moment_delivered)), 2) AS avg_total_lead_time_mins

FROM clean.Orders
WHERE order_status = 'FINISHED' 
  AND order_moment_delivered IS NOT NULL;
GO

-- 3. ĐỐI CHẤU HIỆU SUẤT THEO PHÂN VỊ: ĐƠN GIAO NGAY VS ĐƠN TRỄ/HẸN GIỜ (PERCENTILES)
-- Giúp nhận diện tỷ lệ đơn hàng thực tế đạt chuẩn cam kết dưới 45 phút
SELECT 
    COUNT(order_id) AS total_delivered_orders,
    SUM(CASE WHEN DATEDIFF(MINUTE, order_moment_created, order_moment_delivered) <= 45 THEN 1 ELSE 0 END) AS orders_within_45m,
    ROUND(
        SUM(CASE WHEN DATEDIFF(MINUTE, order_moment_created, order_moment_delivered) <= 45 THEN 1 ELSE 0 END) * 100.0 / COUNT(order_id), 2
    ) AS pct_orders_within_45m,
    SUM(CASE WHEN DATEDIFF(MINUTE, order_moment_created, order_moment_delivered) > 90 THEN 1 ELSE 0 END) AS orders_over_90m,
    ROUND(
        SUM(CASE WHEN DATEDIFF(MINUTE, order_moment_created, order_moment_delivered) > 90 THEN 1 ELSE 0 END) * 100.0 / COUNT(order_id), 2
    ) AS pct_orders_over_90m
FROM clean.Orders
WHERE order_status = 'FINISHED' 
  AND order_moment_delivered IS NOT NULL;
GO