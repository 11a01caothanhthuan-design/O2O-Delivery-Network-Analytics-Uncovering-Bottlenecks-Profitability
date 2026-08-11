/******************************************************************************
Project : Delivery Center Analysis
File    : 04_02_clean_payments.sql
Purpose : Làm sạch bảng thanh toán, xử lý các giá trị phí (fee) bị rỗng.
******************************************************************************/
USE DeliveryCenter;
GO

TRUNCATE TABLE clean.Payments;
GO

INSERT INTO clean.Payments (
    payment_id, payment_order_id, payment_amount, payment_fee, payment_method, payment_status
)
SELECT 
    payment_id, 
    payment_order_id, 
    payment_amount, 
    -- Lấp đầy lỗ hổng: Nếu không có phí chiết khấu, mặc định là 0
    ISNULL(payment_fee, 0) AS payment_fee,
    payment_method, 
    payment_status
FROM raw.Payments;
GO

PRINT 'Da lam sach va insert vao clean.Payments.';