# 1. Business Problem & Decision Context

## 1. Bối cảnh Nghiệp vụ (Business Context)
Mô hình Cloud Logistics của Delivery Center đặt tại các Trung tâm Thương mại giúp giải quyết bài toán giao hàng chặng cuối (Last-mile Delivery) và gom hàng đa kênh. Tuy nhiên, việc vận hành đồng thời hàng trăm cửa hàng, kết nối với nhiều sàn thương mại điện tử và điều phối hàng ngàn tài xế tự do trong giai đoạn cao điểm dịch bệnh đã tạo ra khối lượng dữ liệu khổng lồ nhưng tiềm ẩn nhiều điểm nghẽn nghiêm trọng.

## 2. Phát biểu Vấn đề (Problem Statement)
Ban Giám đốc và các Quản lý Vận hành đang thiếu một nguồn dữ liệu tích hợp và chuẩn hóa (Single Source of Truth) để đánh giá đúng hiệu suất thực tế. Cụ thể:
1. **Méo mó thước đo Trải nghiệm Khách hàng (SLA Distortion):** Các báo cáo thô gộp chung Đơn đặt trước/hẹn giờ (Scheduled Orders) với Đơn giao ngay (Instant Orders), dẫn đến chỉ số thời gian tiếp nhận đơn bị đội lên ảo tới 49 phút và tổng thời gian chờ lên tới 119 phút. Điều này khiến bộ phận vận hành quy kết sai trách nhiệm cho các cửa hàng đối tác trong khi chưa cô lập được 28 phút thời gian gom hàng nội bộ tại Hub TTTM.
2. **Mất kiểm soát Chi phí Trợ giá Vận chuyển (Uncontrolled Shipping Subsidy):** Nền tảng áp dụng chính sách bù lỗ cước vận chuyển để kéo người dùng (Loss-Leader Strategy), đặc biệt tại các đô thị vệ tinh như Curitiba (mức bù lỗ lên tới 215% cước thu). Ban quản trị không nắm được mức độ thâm hụt này có được bù đắp bởi phí hoa hồng dịch vụ (Take-rate) hay đang trực tiếp ăn mòn dòng tiền của doanh nghiệp.
3. **Rò rỉ Đơn hàng & Rủi ro Đối tác (Partner Risks & Order Leakage):** Nhiều gian hàng có tỷ lệ hủy đơn cao bất thường (điển hình có đối tác hủy 100% trên hơn 1.000 đơn hàng), gây lãng phí tài nguyên điều phối, tổn hại uy tín thương hiệu và làm thất thoát hàng ngàn giao dịch tiềm năng.

## 3. Stakeholders & Nhu cầu Ra Quyết định (Decision Needs)
*   **Giám đốc Vận hành (COO / Operations Director):**
    *   *Quyết định:* Phân bổ ngân sách trợ giá cước vận chuyển giữa các thành phố; điều chỉnh thuật toán ghép đơn (Batching) để đưa mảng logistics về điểm hòa vốn.
    *   *Tần suất:* Hàng tuần / Hàng tháng.
*   **Trưởng bộ phận Quản lý Đối tác (Merchant Operations Lead):**
    *   *Quyết định:* Ban hành chính sách chế tài (tạm khóa, giới hạn hiển thị, off-board) đối với các gian hàng có tỷ lệ hủy cao hoặc vi phạm thời gian chế biến món; kích hoạt cơ chế Tự động nhận đơn (Auto-Accept) cho nhóm đối tác chiến lược Tier-1.
    *   *Tần suất:* Hàng ngày / Hàng tuần.
*   **Trưởng bộ phận Quản lý Đội xe (Fleet Manager):**
    *   *Quyết định:* Cân đối cơ cấu nguồn lực giữa Tài xế tự do (Freelance) và Đội xe đối tác (3PL); thiết lập chính sách thưởng giờ cao điểm tại các khung giờ có tỷ lệ hoàn thành thấp.
    *   *Tần suất:* Hàng tuần.