/******************************************************************************
Project : Delivery Center Analysis
File    : 04_01_clean_orders.sql
Author  : Thuận Cao Thành

Purpose
------------------------------------------------------------------------------
Chuyển dữ liệu từ raw.Orders sang clean.Orders.
Thực hiện dọn dẹp các Outliers (giá trị bất thường), xử lý NULLs, 
và khắc phục các lỗi sai logic về mặt thời gian (Time Anomalies).
******************************************************************************/

USE DeliveryCenter;
GO

-- Đảm bảo tính Idempotent: Xóa sạch dữ liệu cũ trong bảng clean trước khi insert
-- Giúp bạn có thể chạy lại file này bao nhiêu lần tùy ý mà không bị nhân đôi dữ liệu.
TRUNCATE TABLE clean.Orders;
GO

-- BƯỚC 1: TRANSFORM - Chuyển đổi, lấp đầy lỗ hổng và ép kiểu dữ liệu
WITH transformed_orders AS (
    SELECT 
        order_id, 
        store_id, 
        channel_id, 
        payment_order_id, 
        delivery_order_id, 
        order_status,
        
        -- 1. XỬ LÝ LỖI NULL DOANH THU: 
        -- Fill 0 cho chi phí giao rỗng để không bị mất doanh thu khi SUM()
        order_amount, 
        order_delivery_fee, 
        ISNULL(order_delivery_cost, 0) AS order_delivery_cost, 
        
        order_created_hour, 
        order_created_minute, 
        order_created_day, 
        order_created_month, 
        order_created_year,
        
        -- 2. CHUẨN HÓA DATETIME: 
        -- Dùng TRY_CONVERT để ép kiểu an toàn. Nếu chuỗi text bị lỗi, nó sẽ trả về NULL thay vì văng lỗi query.
        TRY_CONVERT(DATETIME2, order_moment_created) AS order_moment_created,
        TRY_CONVERT(DATETIME2, order_moment_accepted) AS order_moment_accepted,
        TRY_CONVERT(DATETIME2, order_moment_ready) AS order_moment_ready,
        TRY_CONVERT(DATETIME2, order_moment_collected) AS order_moment_collected,
        TRY_CONVERT(DATETIME2, order_moment_in_expedition) AS order_moment_in_expedition,
        TRY_CONVERT(DATETIME2, order_moment_delivering) AS order_moment_delivering,
        TRY_CONVERT(DATETIME2, order_moment_delivered) AS order_moment_delivered,
        
        -- 3. FIX LỖI TRẠNG THÁI: 
        -- Đơn đã CANCELED thì hệ thống không được phép ghi nhận thời gian hoàn thành (finished)
        CASE 
            WHEN order_status = 'CANCELED' THEN NULL 
            ELSE TRY_CONVERT(DATETIME2, order_moment_finished) 
        END AS order_moment_finished,
        
        -- Giữ nguyên các metric đo lường
        order_metric_collected_time, 
        order_metric_paused_time, 
        order_metric_production_time,
        order_metric_walking_time, 
        order_metric_expediton_speed_time, 
        order_metric_transit_time, 
        order_metric_cycle_time
    FROM raw.Orders
),

-- BƯỚC 2: CALCULATE - Tạo thêm cột phục vụ phân tích
calculated_orders AS (
    SELECT 
        *,
        -- Tính thời gian giao hàng (bằng phút)
        -- Sử dụng DATEDIFF giữa mốc bắt đầu giao và mốc hoàn thành
        DATEDIFF(MINUTE, order_moment_delivering, order_moment_finished) AS delivery_time_minutes
    FROM transformed_orders
)

-- BƯỚC 3: LOAD & FILTER - Insert vào bảng Clean kèm theo bộ lọc "Diệt cỏ tận gốc"
INSERT INTO clean.Orders (
    order_id, store_id, channel_id, payment_order_id, delivery_order_id, order_status,
    order_amount, order_delivery_fee, order_delivery_cost,
    order_created_hour, order_created_minute, order_created_day, order_created_month, order_created_year,
    order_moment_created, order_moment_accepted, order_moment_ready, order_moment_collected,
    order_moment_in_expedition, order_moment_delivering, order_moment_delivered, order_moment_finished,
    order_metric_collected_time, order_metric_paused_time, order_metric_production_time,
    order_metric_walking_time, order_metric_expediton_speed_time, order_metric_transit_time, order_metric_cycle_time,
    delivery_time_minutes
)
SELECT *
FROM calculated_orders
WHERE 
    -- BỘ LỌC 1: Doanh thu thực tế 
    -- Loại bỏ 30 đơn hàng có giá trị 0đ (đơn test) và loại bỏ đơn 1.7 triệu bất thường.
    (order_amount > 0 AND order_amount <= 50000)
    
    -- BỘ LỌC 2: Khóa chặt logic trạng thái
    -- Tuyệt đối loại bỏ các đơn báo FINISHED nhưng lại không có thời gian hoàn thành
    AND NOT (order_status = 'FINISHED' AND order_moment_finished IS NULL)
    
    -- BỘ LỌC 3: Xóa lỗi "Du hành thời gian" (Chronological check)
    -- Giờ tạo đơn bắt buộc phải XẢY RA TRƯỚC (hoặc cùng lúc) với giờ nhận đơn
    AND (order_moment_created <= order_moment_accepted OR order_moment_accepted IS NULL)
    
    -- BỘ LỌC 4: Xóa lỗi giao hàng
    -- Lọc bỏ 392 đơn có thời gian âm và 8,312 đơn kẹt trên 200 phút
    AND (delivery_time_minutes BETWEEN 0 AND 200 OR delivery_time_minutes IS NULL)
    
    -- BỘ LỌC 5: Xóa lỗi thời gian vận hành âm (Negative metrics)
    -- Vận hành thực tế không thể có thời gian chạy xe, lấy hàng bị số ÂM
    AND (order_metric_transit_time >= 0 OR order_metric_transit_time IS NULL)
    AND (order_metric_paused_time >= 0 OR order_metric_paused_time IS NULL)
    AND (order_metric_collected_time >= 0 OR order_metric_collected_time IS NULL);
GO

PRINT 'Thuc thi thanh cong: Da lam sach bang raw.Orders va insert vao clean.Orders.';