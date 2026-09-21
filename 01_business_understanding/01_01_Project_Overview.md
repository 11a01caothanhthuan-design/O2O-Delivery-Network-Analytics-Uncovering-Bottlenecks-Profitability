# DELIVERY CENTER: O2O CLOUD LOGISTICS & DECISION SUPPORT SYSTEM

## 1. Tổng quan Dự án
Dự án phân tích dữ liệu toàn diện mô phỏng hoạt động của một mô hình **Cloud Logistics (Giao nhận trung tâm)** đa kênh (Omnichannel) được đặt tại các Trung tâm Thương mại (Shopping Malls) lớn tại Brazil (São Paulo, Rio de Janeiro, Curitiba, Porto Alegre) trong giai đoạn **tháng 01 đến tháng 04 năm 2021**.

Hệ thống Delivery Center hoạt động như một nền tảng tích hợp vận hành (Aggregator & Micro-fulfillment):
- Kết nối hàng trăm gian hàng ẩm thực (FOOD) và bán lẻ tiêu dùng (GOOD) trong TTTM với khách hàng cuối.
- Tích hợp đa kênh bán hàng: từ website/ứng dụng tự sở hữu của thương hiệu (Own Channel) đến các sàn thương mại điện tử / giao đồ ăn lớn (Marketplace như iFood, Rappi).
- Gom đơn hàng nội bộ tại TTTM thông qua đội ngũ Runner (lấy hàng từ shop về Hub trung tâm) và giao cho khách hàng thông qua mạng lưới tài xế linh hoạt (Freelancer) hoặc đối tác vận tải (3PL).

## 2. Bối cảnh Vận hành Đặc thù (Tháng 01 – 04/2021)
- **Làn sóng Covid-19 đợt 2 tại Brazil:** Tháng 03/2021 là giai đoạn đỉnh điểm của các lệnh phong tỏa xã hội nghiêm ngặt tại các bang São Paulo, Paraná và Rio de Janeiro. Các trung tâm thương mại bị đóng cửa đối với khách tham quan mua sắm trực tiếp.
- **Sự chuyển dịch mô hình sống còn:** Các gian hàng bên trong mall buộc phải phụ thuộc 100% vào Delivery Center để duy trì hoạt động kinh doanh thông qua hình thức giao nhận tận nơi.
- **Mô hình Dòng tiền & Doanh thu:** Delivery Center tạo ra dòng tiền thông qua 2 nguồn:
  1. *Phí hoa hồng dịch vụ (Platform Commission / Take-rate):* Thu từ các gian hàng dựa trên phần trăm giá trị đơn hàng (`order_amount`).
  2. *Cước phí vận chuyển thu từ khách hàng (`order_delivery_fee`).*
  Đồng thời, Delivery Center chi trả tiền cước giao hàng cho đội ngũ tài xế (`order_delivery_cost`).

## 3. Kiến trúc Kỹ thuật (Technical Pipeline)
Dự án được xây dựng theo chuẩn mực BI Solution Lifecycle hiện đại:
```text
Business Context & Decision Needs
        │
        ▼
Data Profiling & Source Mapping (SQL Server & Python)
        │
        ▼
Data Cleansing & Staging Layer (Khử trùng lặp, xử lý Outliers, bảo toàn dữ liệu tài chính)
        │
        ▼
Dimensional Modeling (Kimball Star Schema: Fact vs Dimension)
        │
        ▼
Business Intelligence & Decision Support (T-SQL Analytics, What-if Scenarios & Power BI)
        │
        ▼
Actionable Recommendations & Governance
```