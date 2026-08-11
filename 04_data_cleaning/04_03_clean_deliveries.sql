/******************************************************************************
Project : Delivery Center Analysis
File    : 04_03_clean_deliveries.sql
Purpose : Khử trùng lặp (Deduplicate) hơn 20,000 dòng giao hàng dựa trên 
          delivery_order_id, chỉ giữ lại bản ghi cập nhật cuối cùng.
******************************************************************************/
USE DeliveryCenter;
GO

TRUNCATE TABLE clean.Deliveries;
GO

WITH deduplicated_deliveries AS (
    SELECT 
        delivery_id, 
        delivery_order_id, 
        driver_id, 
        delivery_distance_meters, 
        delivery_status,
        -- Xếp hạng các dòng trùng lặp: ID càng lớn (mới nhất) thì rank = 1
        ROW_NUMBER() OVER(
            PARTITION BY delivery_order_id 
            ORDER BY delivery_id DESC
        ) AS rn
    FROM raw.Deliveries
)

INSERT INTO clean.Deliveries (
    delivery_id, delivery_order_id, driver_id, delivery_distance_meters, delivery_status
)
SELECT 
    delivery_id, 
    delivery_order_id, 
    driver_id, 
    delivery_distance_meters, 
    delivery_status
FROM deduplicated_deliveries
-- CHỈ GIỮ LẠI DÒNG MỚI NHẤT
WHERE rn = 1;
GO

PRINT 'Da lam sach va insert vao clean.Deliveries.';