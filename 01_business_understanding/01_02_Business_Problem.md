# 1. Business Problem

## Bối cảnh hoạt động
Delivery Center không phải là một ứng dụng giao đồ ăn thông thường, mà là một giải pháp tích hợp vận hành (Cloud Logistics). Hệ thống kết nối hàng trăm cửa hàng (F&B và Bán lẻ) nằm trong các Trung tâm Thương mại với nhiều kênh bán hàng khác nhau (từ Web/App tự sở hữu đến các sàn thương mại điện tử - Marketplace). 

Các đơn hàng được nhân viên gom về một điểm tập kết chung (Hub), sau đó được giao cho khách hàng thông qua đa dạng hình thức: Tài xế tự do (Freelancers), Đội xe đối tác (3PL), hoặc Khách tự đến lấy/Quán tự giao (Self-pickup/Merchant Delivery).

## Nỗi đau của Doanh nghiệp (Pain Points)
Sự phức tạp của mô hình đa kênh và đa đối tác dẫn đến lượng dữ liệu khổng lồ nhưng vô cùng nhiễu loạn (trùng lặp giao dịch, lỗi ghi nhận thời gian, tài khoản test, thiếu hụt định danh). 

Ban quản lý cần một nguồn đáng tin cậy (Single Source of Truth) để bóc tách:
1. Kênh bán hàng nào đang thực sự mang lại dòng tiền?
2. Nút thắt cổ chai trong vận hành (chờ món lâu hay giao hàng chậm) đang nằm ở đâu?
3. Cấu trúc chi phí vận chuyển có đang làm thâm hụt lợi nhuận hay không?