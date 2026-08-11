/******************************************************************************
Project : Delivery Center Analysis
File    : 04_05_clean_stores.sql
Purpose : Chuẩn hóa và chuyển tiếp dữ liệu cửa hàng.
******************************************************************************/
USE DeliveryCenter;
GO

TRUNCATE TABLE clean.Stores;
GO

INSERT INTO clean.Stores (
    store_id, hub_id, store_name, store_segment, store_plan_price, store_latitude, store_longitude
)
SELECT 
    store_id, hub_id, store_name, store_segment, store_plan_price, store_latitude, store_longitude
FROM raw.Stores;
GO

PRINT 'Da lam sach va insert vao clean.Stores.';