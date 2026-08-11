# 2. Business Requirements & Analytical Objectives

Dự án tập trung bóc tách dữ liệu để giải quyết 6 nhóm bài toán cốt lõi nhằm tối ưu hóa chi phí, nâng cao trải nghiệm khách hàng và thúc đẩy tăng trưởng:

## 1. Phân tích Doanh thu & Tăng trưởng (Revenue & Growth)
- **Bức tranh Tài chính:** Tổng doanh thu, sản lượng đơn hàng và Giá trị trung bình trên mỗi đơn hàng (AOV) của toàn hệ thống đạt mức bao nhiêu?
- **Tốc độ Tăng trưởng:** Tỷ lệ tăng trưởng đơn hàng và doanh thu (MoM) biến động như thế nào giữa các kỳ báo cáo?
- **Hiệu suất Kênh phân phối:** Kênh bán hàng nào (Marketplace vs. Own Channel) đang đóng góp tỷ trọng doanh thu lớn nhất? Sự chênh lệch giữa các ngành hàng (FOOD vs. GOOD) ra sao?

## 2. Hiệu năng Vận hành & Nút thắt (Operational Bottlenecks)
- **Phân tích Nhịp độ:** Biến động sản lượng và tỷ lệ hủy đơn theo các khung giờ (Peak hours) và các ngày trong tuần diễn ra như thế nào?
- **Phân rã Quy trình:** Giai đoạn nào trong vòng đời đơn hàng (Tạo đơn ➔ Chốt đơn ➔ Chuẩn bị ➔ Điều phối ➔ Giao hàng) đang tiêu tốn nhiều thời gian nhất?
- **Trải nghiệm Khách hàng:** Thời gian giao hàng thực tế (Customer Lead Time) trung bình là bao nhiêu?

## 3. Hiệu suất Đối tác & Mạng lưới phân phối (Partner & Hub)
- **Năng lực Hub:** Trung tâm phân phối (Hub) nào gánh vác khối lượng đơn lớn nhất và duy trì tốc độ điều phối tốt nhất?
- **Chất lượng Cửa hàng (Store):** Cửa hàng nào thường xuyên vi phạm thời gian chuẩn bị món (Production Time), ảnh hưởng đến SLA chung? Nơi nào có tỷ lệ hủy đơn cao bất thường?

## 4. Năng lực & Phân bổ Nguồn lực (Driver Analytics)
- **Cơ cấu Nguồn lực:** Tỷ trọng đơn hàng được xử lý bởi từng loại phương tiện và hình thức hợp tác (Freelancer vs. 3PL vs. Internal) phân bổ ra sao?
- **Vinh danh Cá nhân:** Top các tài xế có hiệu suất xuất sắc nhất hệ thống dựa trên tần suất hoàn thành đơn hàng trung bình mỗi ngày.
- **Tương quan Vận hành:** Mối quan hệ giữa quãng đường, phương tiện và tốc độ hoàn thành chuyến đi.

## 5. Quản trị Chi phí & Thanh toán (Cost & Payment)
- **Biên lợi nhuận Vận chuyển:** Phí thu từ khách (Delivery Fee) có đủ để bù đắp chi phí thanh toán cho đối tác vận chuyển (Delivery Cost) hay hệ thống đang chịu lỗ?
- **Hành vi Thanh toán:** Phương thức thanh toán nào được ưa chuộng nhất, và phương thức nào có rủi ro phát sinh giao dịch lỗi/hủy cao nhất?

## 6. Khuyến nghị Chiến lược (Actionable Recommendations)
- Dựa trên các "nút thắt" đã được định lượng, ưu tiên phân bổ nguồn lực vào đâu để rút ngắn Lead Time và bảo vệ biên lợi nhuận?