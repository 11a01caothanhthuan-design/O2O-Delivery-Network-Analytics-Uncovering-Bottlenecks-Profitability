# BÁO CÁO PHÂN TÍCH KINH DOANH: HIỆU SUẤT VẬN HÀNH & ĐIỂM NGHẼN QUY TRÌNH
**Chuyên đề:** Phân rã Vòng đời Đơn hàng (Lead Time Breakdown) & Phân tích Tải trọng Khung giờ  
**Tham chiếu mã nguồn:** `05_02_operations_bottlenecks.sql`  
**Tác giả:** Cao Thành Thuận  
**Tập dữ liệu:** Brazilian Delivery Center (Tháng 01 – 04/2021)  

---

## 1. Phân tích Phân bổ Lưu lượng và Tỷ lệ Hủy đơn (Peak Hours vs. Cancel Rate)

### 1.1. Mục tiêu Phân tích
Xác định các khung giờ chịu tải trọng đơn hàng cao nhất trong toàn hệ thống, đánh giá năng lực đáp ứng của chuỗi cung ứng O2O và cô lập các "khung giờ rủi ro" có tỷ lệ hủy đơn cao bất thường.

### 1.2. Bảng Kết quả Dữ liệu Thực nghiệm

#### A. Nhóm Khung giờ Tải trọng Cao (Top Khung giờ Đơn lớn nhất):
| Khung giờ | Tổng số Đơn hàng | Số đơn Hủy | Tỷ lệ Hủy đơn (%) | Đánh giá Năng lực Vận hành |
|:---:|:---:|:---:|:---:|:---|
| **15:00** | 50,396 | 1,586 | **3.15%** | Hệ thống xử lý xuất sắc, giữ tỷ lệ hủy rất thấp |
| **22:00** | 48,943 | 1,696 | **3.47%** | Cao điểm ăn tối/đêm, năng lực điều phối ổn định |
| **23:00** | 45,651 | 1,678 | **3.68%** | Duy trì tốt tỷ lệ lấp đầy tài xế ca muộn |
| **16:00** | 36,015 | 1,251 | **3.47%** | Tải trọng cao, tỷ lệ hủy dưới ngưỡng an toàn (4.5%) |
| **14:00** | 34,091 | 1,442 | **4.23%** | Hoàn thành tốt, không bị nghẽn cục bộ |

#### B. Nhóm "Điểm mù Vận hành" Buổi sáng (Khung giờ Hủy đơn cao):
| Khung giờ | Tổng số Đơn hàng | Số đơn Hủy | Tỷ lệ Hủy đơn (%) | Đánh giá Rủi ro |
|:---:|:---:|:---:|:---:|:---|
| **07:00** | 252 | 79 | **31.35%** | **Báo động đỏ:** Cứ 3 đơn thì hủy 1 đơn |
| **06:00** | 293 | 59 | **20.14%** | Thiếu hụt tài xế nghiêm trọng ca sáng sớm |
| **11:00** | 547 | 110 | **20.11%** | Giờ mở cửa TTTM, cửa hàng chưa sẵn sàng phục vụ |
| **05:00** | 488 | 96 | **19.67%** | Lượng đơn rất nhỏ nhưng tỷ lệ hủy tiệm cận 20% |
| **08:00** | 158 | 30 | **18.99%** | Quán mở app nhưng bếp chưa kích hoạt |

### 1.3. Khám phá Nghiệp vụ (Key Business Insights)
1. **Sức chịu tải xuất sắc vào giờ Cao điểm Chiều & Tối:**
   * Hệ thống vận hành thể hiện năng lực điều phối cực kỳ ấn tượng trong các khung giờ cao điểm (14:00 – 16:00 và 22:00 – 23:00) với lượng đơn xử lý lên tới 45.000 – 50.000 đơn/khung giờ.
   * Tỷ lệ hủy đơn được kiểm soát chặt chẽ ở mức **3.1% – 3.7%**, thấp hơn nhiều so với chuẩn ngành giao nhận F&B (thường dao động 5% – 7%).
2. **Nghịch lý "Điểm mù Vận hành" Ca sáng (06:00 – 11:00):**
   * Mặc dù sản lượng đơn hàng ca sáng rất thấp (<500 đơn/giờ), tỷ lệ hủy lại vọt lên mức đáng báo động: **20% đến 31.35%**.
   * *Nguyên nhân thực tế:* Các Trung tâm Thương mại tại Brazil thường mở cửa lúc 10:00 hoặc 11:00 sáng. Các đơn hàng phát sinh trước 10:00 là do khách đặt sớm hoặc cửa hàng bật ứng dụng tự động nhưng nhân viên bếp chưa vào ca làm việc; đồng thời lực lượng tài xế tự do (Freelancer) chưa kích hoạt ứng dụng vào sáng sớm, dẫn đến tình trạng không có tài xế nhận cuốc khiến đơn bị hệ thống tự động hủy.

### 1.4. Đề xuất Hành động
* **Cơ chế Tự động Đóng cửa theo Giờ Mở cửa Mall (Auto-Offline Protocol):** Bắt buộc cấu hình hệ thống: Gian hàng chỉ được phép chuyển trạng thái hoạt động (Active) sau 10:00 sáng (hoặc giờ mở cửa chính thức của TTTM). Tuyệt đối không cho phép nhận đơn trước giờ hoạt động vật lý của cửa hàng.
* **Chính sách Thưởng Giờ Sớm (Morning Boost Incentives):** Nếu doanh nghiệp muốn mở rộng phục vụ phân khúc cà phê/bữa sáng, cần tung gói trợ cấp mở ứng dụng sớm (Login Incentive) cho tài xế từ 06:30 đến 09:00 để đảm bảo tỷ lệ lấp đầy tối thiểu.

---

## 2. Phân rã Vòng đời Đơn hàng & Giải mã Nghịch lý Số Trung bình (Lead Time Breakdown)

### 2.1. Mục tiêu Phân tích
Bóc tách chi phí thời gian tại từng mắt xích trong chuỗi cung ứng O2O từ lúc khách đặt đơn đến lúc nhận hàng tận tay, nhằm cô lập điểm nghẽn thực sự và chứng minh "Nghịch lý số Trung bình" (The Flaw of Averages).

### 2.2. Bảng Phân rã Thời gian Chi tiết

| Mắt xích Quy trình | Mốc Thời gian | Số Trung bình - Mean (Phút) | Số Trung vị - Median (Phút) | Bản chất Vận hành |
|:---|:---:|:---:|:---:|:---|
| **1. Khâu tiếp nhận** | Created → Accepted | **49.60** | **0.00** | **Bị méo mó bởi Đơn hẹn giờ (Scheduled)** |
| **2. Khâu chế biến** | Accepted → Ready | 16.08 | 10.00 | Bếp/quán chuẩn bị món ăn hoặc lấy hàng |
| **3. Khâu gom hàng** | Ready → Collected | 2.45 | 2.00 | Runner lấy hàng từ shop mang về Hub TTTM |
| **4. Điều phối tại Hub** | Collected → Delivering | **10.36** | **4.00** | **Kiểm đếm, đóng gói & giao tài xế tại Hub** |
| **5. Giao chặng cuối** | Delivering → Delivered | 24.74 | 20.00 | Tài xế chạy xe trên đường đến khách |
| **TỔNG LEAD TIME** | Created → Delivered | **119.32** | **44.00** | **Đại đa số đơn hoàn tất trong 44 phút!** |

### 2.3. Khám phá Nghiệp vụ Chuyên sâu (Advanced Analytical Insights)
1. **Giải mã Con số 49.6 Phút Tiếp nhận & Nghịch lý Số Trung bình (Mean vs. Median):**
   * *Nhận định ban đầu sai lầm:* Quán "ngâm đơn" 49 phút, đối tác vi phạm quy trình vận hành nghiêm trọng.
   * *Thực tế dữ liệu chứng minh:* **Số Trung vị (Median) của khâu tiếp nhận là 0.0 phút!** Hơn 50% đơn hàng được cửa hàng xác nhận ngay lập tức trong vòng chưa đầy 60 giây.
   * Con số trung bình bị kéo vọt lên 49.6 phút là do hiện tượng **phân phối lệch phải cực đoan (Right-skewed Distribution)**, gây ra bởi các **Đơn đặt trước / Hẹn giờ giao sau (Scheduled Orders)** (ví dụ: khách đặt từ 09:00 sáng hẹn 12:00 trưa mới lấy → khoảng cách thời gian ghi nhận lên tới 180 phút).
2. **Giải mã 119 Phút Lead Time & Thời gian Xử lý Nội bộ tại Hub TTTM:**
   * Tương tự, **Customer Lead Time thực tế (Trung vị) của khách hàng chỉ là 44.00 phút**, một con số hoàn toàn đạt tiêu chuẩn cạnh tranh đối với dịch vụ giao hàng đồ ăn và mua sắm từ TTTM (10 phút bếp + 2 phút runner + 4 phút đóng gói Hub + 20 phút chạy xe giao).
   * Phân tích bóc tách đã làm rõ mắt xích **10.36 phút xử lý nội bộ tại Hub (Hub Expedition)**: Runner di chuyển gom hàng trong khuôn viên nhiều tầng của mall, tập kết về trạm Hub để nhân viên dán nhãn, quét mã vạch và bàn giao cho tài xế.

### 2.4. Đề xuất Hành động & Thiết lập Chuẩn SLA Mới
1. **Chuẩn hóa Thước đo Hiệu suất (Metric Standardization):**
   * Loại bỏ việc dùng số Trung bình cộng (Arithmetic Mean) để đo lường KPI thời gian giao nhận.
   * Thay thế hoàn toàn bằng **P50 (Median) ≤ 45 phút** và **P80 ≤ 60 phút** áp dụng riêng cho phân khúc **Đơn giao ngay (Instant Orders)**.
2. **Áp dụng Chế độ Tự động Nhận đơn (Auto-Accept Protocol) có chọn lọc:**
   * Bắt buộc bật Auto-Accept vào các khung giờ cao điểm (14:00 – 16:00 và 21:00 – 23:00) cho nhóm đối tác F&B Tier-1 để giảm độ trễ tiếp nhận về tuyệt đối bằng 0.
3. **Tối ưu Hóa Tuyến đường Gom hàng Nội bộ trong TTTM (Picking Route Optimization):**
   * Quy hoạch lại vị trí các trạm Hub phân phối vi mô (Micro-hubs) gần khu ẩm thực (Food Court) của mall để giảm thời gian di chuyển của Runner (`order_metric_walking_time`), đặt mục tiêu rút ngắn thời gian xử lý tại Hub từ 10.36 phút xuống dưới 6 phút.
