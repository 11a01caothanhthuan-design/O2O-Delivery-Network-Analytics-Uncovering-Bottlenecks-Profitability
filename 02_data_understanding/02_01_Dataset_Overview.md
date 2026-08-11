# 3. Dataset Overview & Data Lineage

## Nguồn dữ liệu
Dự án sử dụng bộ *Brazilian Delivery Center Dataset* https://www.kaggle.com/datasets/nosbielcs/brazilian-delivery-center/data . Dữ liệu được tổ chức theo kiến trúc **Modern Data Pipeline**, phân tách rõ ràng giữa lớp Dữ liệu thô (Raw) và lớp Dữ liệu sạch (Clean/Staging) để đảm bảo tính toàn vẹn của kết quả phân tích.

## Kiến trúc luồng dữ liệu (Data Lineage)
1. **Lớp `raw`:** Giữ nguyên trạng thái gốc của 7 file CSV từ hệ thống. Tuyệt đối không can thiệp hay thay đổi dữ liệu tại đây.
2. **Lớp `clean` (Staging):** Làm sạch các dị thường (Anomalies) bằng SQL Server (T-SQL):
    - *Xử lý trùng lặp:* Dùng Window Function khử hơn 20,000 dòng trùng lặp mã giao hàng.
    - *Tính toàn vẹn Tài chính:* Dùng `ISNULL` lấp đầy hơn 7,000 dòng khuyết chi phí vận chuyển để bảo toàn tổng doanh thu.
    - *Lọc Lỗi Thời gian (Chronological Errors):* Loại bỏ các đơn hàng du hành thời gian (Giao trước khi tạo) hoặc mất hơn 200 phút vận chuyển.
    - *Lọc Tài khoản Test:* Loại bỏ các ID tài xế ảo có số lượng đơn phi thực tế. Giữ nguyên các đơn hàng `driver_id IS NULL` vì đây là các đơn tự lấy/quán tự giao (Takeaway/Merchant Delivery).
3. **Lớp Phân tích (Business Analysis):** Trực tiếp truy vấn (Query) dữ liệu từ schema `clean` để giải quyết các bài toán kinh doanh, đồng thời sử dụng schema này làm nguồn dữ liệu chuẩn (Single Source of Truth) kết nối trực tiếp vào Power BI để xây dựng Dashboard.

## Cấu trúc mô hình dữ liệu (Data Schema)
Hệ thống bao gồm 7 bảng cốt lõi, liên kết theo mô hình Relational Schema:

**Bảng Fact (Giao dịch):**
- `Orders`: Trái tim của hệ thống. 1 dòng = 1 Đơn hàng (Lưu trữ toàn bộ vòng đời thời gian và trạng thái tài chính).
- `Deliveries`: 1 dòng = 1 Lần giao nhận.
- `Payments`: 1 dòng = 1 Giao dịch thanh toán.

**Bảng Dimension (Danh mục):**
- `Stores`: Thông tin cửa hàng (Phân khúc Food/Good, Tọa độ).
- `Hubs`: Thông tin Trung tâm vận hành tại các TTTM.
- `Drivers`: Thông tin loại hình và phương tiện của tài xế.
- `Channels`: Phân loại kênh bán hàng (Marketplace, Own Channel).