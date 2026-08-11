/******************************************************************************
Project : Delivery Center Analysis
File    : 04_04_clean_drivers.sql
Purpose : Loại bỏ các tài xế test/ảo khỏi dữ liệu để không làm sai lệch hiệu suất.
******************************************************************************/
USE DeliveryCenter;
GO

TRUNCATE TABLE clean.Drivers;
GO

INSERT INTO clean.Drivers (
    driver_id, driver_modal, driver_type
)
SELECT 
    driver_id, 
    driver_modal, 
    driver_type
FROM raw.Drivers
WHERE 
    -- Chặn đứng 2 ID bất thường từ đầu nguồn
    driver_id NOT IN (25651, 26223);
GO

PRINT 'Da lam sach va insert vao clean.Drivers.';