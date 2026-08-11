USE DeliveryCenter;
GO

-- 1. BÀI TOÁN LỢI NHUẬN VẬN CHUYỂN (PROFITABILITY)
SELECT 
    h.hub_city,
    COUNT(o.order_id) AS total_orders,
    
    -- Tổng phí thu từ khách
    SUM(o.order_delivery_fee) AS total_fee_collected,
    
    -- Tổng chi phí trả cho đối tác vận chuyển
    SUM(o.order_delivery_cost) AS total_cost_paid,
    
    -- Lãi/Lỗ từ mảng vận chuyển
    SUM(o.order_delivery_fee - o.order_delivery_cost) AS net_delivery_profit,
    
    -- Biên lợi nhuận vận chuyển (%)
    ROUND(
        SUM(o.order_delivery_fee - o.order_delivery_cost) * 100.0 / 
        NULLIF(SUM(o.order_delivery_fee), 0), 2
    ) AS delivery_profit_margin_pct
FROM clean.Orders o
INNER JOIN clean.Stores s ON o.store_id = s.store_id
INNER JOIN clean.Hubs h ON s.hub_id = h.hub_id
WHERE o.order_status = 'FINISHED'
GROUP BY h.hub_city
ORDER BY net_delivery_profit ASC; -- Thành phố nào lỗ nhiều nhất lên đầu
GO

-- 2. PHÂN TÍCH HÀNH VI & RỦI RO THANH TOÁN
WITH PaymentOrders AS (
    -- GROUP BY trước để tránh Fan-out (vì 1 order có thể có nhiều payment)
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
    ROUND((failed_transactions * 100.0) / NULLIF(total_transactions, 0), 2) AS fail_rate_pct
FROM PaymentOrders
ORDER BY total_transactions DESC;
GO