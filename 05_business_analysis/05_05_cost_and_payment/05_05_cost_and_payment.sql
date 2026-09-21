USE DeliveryCenter;
GO

/******************************************************************************
Project : Delivery Center Analysis
File    : 05_05_cost_and_payment.sql
Author  : Thuận Cao Thành

Purpose
------------------------------------------------------------------------------
Phân tích Bài toán Đơn vị (Unit Economics) trong Vận chuyển,
Định lượng Chính sách Trợ giá Cước (Shipping Subsidy) tại từng đô thị
và Quản trị Rủi ro Thất bại Giao dịch của các Cổng Thanh toán.

LƯU Ý NGHIỆP VỤ (CRITICAL INSIGHT):
- Chênh lệch giữa order_delivery_fee (thu từ khách) và order_delivery_cost (trả shipper)
  phản ánh mức độ TRỢ GIÁ VẬN CHUYỂN (Shipping Subsidy) để kích cầu người dùng.
- Doanh thu cốt lõi của Delivery Center đến từ Phí dịch vụ/Hoa hồng (Take-rate %)
  thu trên tiền hàng (order_amount). Vì vậy, cước vận chuyển âm không đồng nghĩa với
  công ty bị lỗ ròng tổng thể (Cơ chế Trợ giá chéo - Cross-Subsidy).
******************************************************************************/

-- 1. BÀI TOÁN HIỆU QUẢ ĐƠN VỊ VẬN CHUYỂN (SHIPPING UNIT ECONOMICS & SUBSIDY)
SELECT 
    h.hub_city,
    COUNT(o.order_id) AS total_orders,
    
    -- Tổng phí ship thu từ khách hàng
    SUM(o.order_delivery_fee) AS total_fee_collected,
    
    -- Tổng chi phí thực tế trả cho tài xế
    SUM(o.order_delivery_cost) AS total_cost_paid,
    
    -- Số dư chênh lệch cước (Số âm = Doanh nghiệp đang bù lỗ trợ giá cước)
    SUM(o.order_delivery_fee - o.order_delivery_cost) AS net_shipping_balance,
    
    -- Mức trợ giá trung bình trên mỗi đơn hàng (R$/đơn)
    ROUND(
        SUM(o.order_delivery_cost - o.order_delivery_fee) / NULLIF(COUNT(o.order_id), 0), 2
    ) AS subsidy_per_order_brl,
    
    -- Tỷ lệ thâm hụt cước so với doanh thu phí ship (%)
    ROUND(
        SUM(o.order_delivery_fee - o.order_delivery_cost) * 100.0 / 
        NULLIF(SUM(o.order_delivery_fee), 0), 2
    ) AS shipping_margin_pct

FROM clean.Orders o
INNER JOIN clean.Stores s ON o.store_id = s.store_id
INNER JOIN clean.Hubs h ON s.hub_id = h.hub_id
WHERE o.order_status = 'FINISHED'
GROUP BY h.hub_city
ORDER BY net_shipping_balance ASC; -- Thành phố nào bù lỗ nhiều nhất xếp lên đầu
GO

-- 2. PHÂN TÍCH HÀNH VI THANH TOÁN & TỶ LỆ GIAO DỊCH THẤT BẠI (PAYMENT GATEWAY RISKS)
WITH PaymentOrders AS (
    -- GROUP BY để tránh hiện tượng Fan-out nếu 1 đơn tách nhiều hình thức thanh toán
    SELECT 
        payment_method,
        COUNT(DISTINCT payment_order_id) AS total_transactions,
        SUM(CASE WHEN payment_status != 'PAID' THEN 1 ELSE 0 END) AS failed_transactions
    FROM clean.Payments
    GROUP BY payment_method
)
SELECT 
    payment_method,
    total_transactions,
    failed_transactions,
    -- Tỷ lệ giao dịch lỗi / thất bại (%)
    ROUND((failed_transactions * 100.0) / NULLIF(total_transactions, 0), 2) AS fail_rate_pct,
    CASE 
        WHEN (failed_transactions * 100.0) / NULLIF(total_transactions, 0) >= 0.5 THEN N'Cần tối ưu kỹ thuật (Latency/Validation)'
        ELSE N'Độ ổn định cao'
    END AS technical_health_status
FROM PaymentOrders
ORDER BY total_transactions DESC;
GO