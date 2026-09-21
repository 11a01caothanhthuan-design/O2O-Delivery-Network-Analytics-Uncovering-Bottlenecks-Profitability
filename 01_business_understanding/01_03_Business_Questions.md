# 2. Business Questions & KPI Requirements

Dự án tập trung giải quyết 6 nhóm bài toán phân tích cốt lõi nhằm tối ưu hóa chi phí, bảo vệ biên lợi nhuận, nâng cao trải nghiệm khách hàng và hỗ trợ ban lãnh đạo ra quyết định can thiệp kịp thời:

---

## 1. Phân tích Doanh thu GMV & Tăng trưởng (Revenue & Growth Dynamics)
*   **BQ-01 (Bức tranh Tài chính Tổng thể):** Tổng giá trị đơn hàng khách hàng chi trả (Gross Merchandise Value - GMV), sản lượng đơn hàng hoàn tất và Giá trị trung bình mỗi đơn (AOV) của toàn hệ thống đạt mức bao nhiêu theo từng tháng?
*   **BQ-02 (Tác động của Làn sóng Dịch bệnh):** Tốc độ tăng trưởng GMV và đơn hàng (MoM Growth %) biến động ra sao trong giai đoạn bùng phát dịch Covid-19 và lệnh phong tỏa xã hội tháng 03/2021 tại Brazil?
*   **BQ-03 (Hiệu suất Phân hóa Đa kênh):** Kênh bán hàng (Marketplace vs. Own Channel) và ngành hàng (FOOD vs. GOOD) tương tác như thế nào? Tại sao ngành FOOD phụ thuộc áp đảo vào Marketplace trong khi ngành GOOD lại tạo doanh thu đột biến trên Own Channel?

---

## 2. Hiệu năng Vận hành & Phân rã Nút thắt (Operational Bottlenecks & Lead Time)
*   **BQ-04 (Nhịp độ Tải trọng & Hủy đơn):** Biến động sản lượng đơn hàng và tỷ lệ hủy đơn (Cancel Rate %) phân bổ theo các khung giờ trong ngày ra sao? Có hiện tượng "điểm mù vận hành" vào ca sáng sớm (07:00 – 11:00) hay không?
*   **BQ-05 (Phân rã Vòng đời Đơn hàng):** Toàn bộ chu trình giao nhận (Customer Lead Time) trung bình tiêu tốn bao nhiêu phút? 
    *   Khoảng thời gian từ lúc tạo đơn đến khi cửa hàng bấm nhận (Accept Time) bị ảnh hưởng như thế nào bởi **Đơn hẹn giờ (Scheduled Orders)** so với **Đơn giao ngay (Instant Orders)**?
    *   Khâu gom hàng và điều phối nội bộ tại Hub TTTM (Hub Expedition & Consolidation) chiếm bao nhiêu phút trong chuỗi giá trị?
*   **BQ-06 (Định lượng Nút thắt Cốt lõi):** Đâu là mắt xích gây lãng phí thời gian nhất của khách hàng (Cửa hàng chuẩn bị món, Lưu kho Hub TTTM, hay Thời gian tài xế chạy xe trên đường)?

---

## 3. Năng lực Trung tâm Phân phối & Rủi ro Đối tác (Hub & Merchant Performance)
*   **BQ-07 (Định chuẩn Tốc độ Hub):** Hub tại các TTTM nào có tốc độ xử lý và giao hàng nhanh nhất hệ thống? Yếu tố nào giúp các Hub tại Curitiba đạt tốc độ vượt trội so với São Paulo và Rio de Janeiro?
*   **BQ-08 (Ma trận Rủi ro Gian hàng):** Những gian hàng nào có tỷ lệ hủy đơn bất thường vượt quá ngưỡng an toàn (>25%)? Đâu là các dấu hiệu của sự cố kỹ thuật hệ thống, gian lận (Fraud) hoặc tài khoản "ma" (điển hình như trường hợp gian hàng MUSPUO SMIRU hủy 100% trên hơn 1.000 đơn)?

---

## 4. Quản trị Đội ngũ Tài xế & Kinh tế Chia sẻ (Driver Fleet & Gig-Economy)
*   **BQ-09 (Cơ cấu Lực lượng):** Tỷ trọng đóng góp đơn hàng giữa Tài xế tự do (Freelance) và Đối tác vận tải chính thức (Logistic Operator) phân bổ ra sao? Tại sao mô hình xe đạp (Biker) của đối tác vận tải gần như không phát sinh đơn?
*   **BQ-10 (Hiệu suất Cá nhân & Định tuyến):** Chiến thuật hoạt động của Top tài xế có năng suất cao nhất là gì (tập trung chạy đơn ngắn cự ly gần trung tâm Hub hay chạy đơn đường dài)?

---

## 5. Bài toán Đơn vị & Quản trị Rủi ro Tài chính (Unit Economics & Payment Risks)
*   **BQ-11 (Đo lường Mức độ Trợ giá Vận chuyển):** Cước phí thu từ khách hàng (`order_delivery_fee`) có bù đắp được chi phí thanh toán cho tài xế (`order_delivery_cost`) hay không? Mức bù lỗ/trợ giá cước vận chuyển (Shipping Subsidy) tại từng đô thị (đặc biệt là Curitiba) là bao nhiêu?
*   **BQ-12 (Ổn định Cổng Thanh toán):** Tỷ lệ giao dịch thất bại của từng phương thức thanh toán là bao nhiêu? Rủi ro kỹ thuật nào khiến phương thức Voucher có tỷ lệ lỗi cao gấp nhiều lần so với thanh toán Online trực tuyến?

---

## 6. Hỗ trợ Ra Quyết định & Khuyến nghị Can thiệp (Decision Support & Scenarios)
*   **BQ-13 (What-if Scenario):** Nếu Delivery Center áp dụng thuật toán ghép đơn thông minh (Dynamic Order Batching) tại Curitiba để giảm 25% chi phí giao hàng bình quân trên mỗi đơn, điểm hòa vốn của chính sách trợ giá cước sẽ thay đổi như thế nào?
*   **BQ-14 (Rule-based Action):** Tiêu chí cụ thể nào để hệ thống tự động kích hoạt chế độ Tự động nhận đơn (Auto-Accept) hoặc tạm ngừng hiển thị (Shadowban) gian hàng nhằm triệt tiêu lãng phí thời gian và giảm tỷ lệ hủy đơn?