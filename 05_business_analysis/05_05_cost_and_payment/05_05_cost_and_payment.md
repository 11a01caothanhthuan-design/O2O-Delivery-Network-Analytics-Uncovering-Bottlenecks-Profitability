# BÁO CÁO PHÂN TÍCH KINH DOANH: BÀI TOÁN HIỆU QUẢ ĐƠN VỊ & RỦI RO CỔNG THANH TOÁN
**Chuyên đề:** Phân tích Trợ giá Vận chuyển (Shipping Subsidy), Unit Economics & Rủi ro Cổng Thanh toán  
**Tham chiếu mã nguồn:** `05_05_cost_and_payment.sql`  
**Tác giả:** Cao Thành Thuận  
**Tập dữ liệu:** Brazilian Delivery Center (Tháng 01 – 04/2021)  

---

## 1. Bài toán Hiệu quả Đơn vị Vận chuyển & Chính sách Bù lỗ Trợ giá Cước (Unit Economics & Shipping Subsidy)

### 1.1. Mục tiêu Phân tích
Đo lường sự chênh lệch giữa doanh thu cước phí thu từ khách hàng (`order_delivery_fee`) và chi phí thực tế thanh toán cho đối tác tài xế (`order_delivery_cost`) trên từng đô thị; phân tích cơ chế **Trợ giá chéo (Cross-Subsidy)** giữa Hoa hồng Hàng hóa (Platform Take-rate) và Chi phí Giao hàng nhằm tìm điểm hòa vốn.

### 1.2. Bảng Kết quả Dữ liệu Thực nghiệm

| Thành phố (Hub City) | Tổng số Đơn Hoàn tất | Phí thu từ Khách (BRL) | Phí trả Tài xế (BRL) | Số dư Cước (BRL) | Bù lỗ TB / Đơn (BRL/đơn) | Biên Cước Vận chuyển (%) |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|
| **CURITIBA** | 27,627 | 63,284.34 | 199,738.72 | **-136,454.38** | **4.94 BRL** | **-215.62%** |
| **SÃO PAULO** | 154,790 | 1,047,661.32 | 1,176,732.55 | **-129,071.23** | **0.83 BRL** | **-12.32%** |
| **PORTO ALEGRE** | 32,477 | 172,613.43 | 252,352.86 | **-79,739.43** | **2.46 BRL** | **-46.20%** |
| **RIO DE JANEIRO** | 128,400 | 861,783.32 | 931,759.47 | **-69,976.15** | **0.54 BRL** | **-8.12%** |
| **TOÀN HỆ THỐNG** | **343,294** | **2,145,342.41** | **2,560,583.60** | **-415,241.19** | **1.21 BRL** | **-19.36%** |

*(Ghi chú: Đơn vị tiền tệ là BRL - Đồng Real Brazil).*

### 1.3. Khám phá Nghiệp vụ Chuyên sâu (Advanced Business Insights)
1. **Bản chất Chiến lược "Đầu vị thế kéo người dùng" (Loss-Leader Strategy):**
   * *Nhận định sai lầm ban đầu:* Cả 4 thành phố đều có biên cước âm, công ty sắp phá sản do mảng vận chuyển thua lỗ nặng nề.
   * *Bản chất thực tế:* Delivery Center là một nền tảng **Cloud Logistics / Aggregator**, mô hình dòng tiền sống nhờ **Phí hoa hồng dịch vụ (Take-rate % từ 10% đến 18% trên giá trị đơn hàng `order_amount`)**. 
   * Mảng vận chuyển chỉ đóng vai trò là "Cost Center" (Trung tâm chi phí) được trợ giá để tạo lợi thế cạnh tranh về giá so với các đối thủ như iFood hay Rappi.
2. **Sức mạnh Quy mô và Điểm hòa vốn tại São Paulo & Rio de Janeiro:**
   * Tại hai đại đô thị tập trung dân cư đông đúc: Mức bù lỗ cước chỉ là **0.54 BRL/đơn (Rio)** và **0.83 BRL/đơn (São Paulo)**.
   * Với mức AOV trung bình ~100 BRL/đơn, một đơn hàng hoàn tất mang lại khoảng **12 – 15 BRL phí hoa hồng**. Sau khi bù đắp 0.83 BRL tiền cước ship, nền tảng vẫn giữ lại được **biên lợi nhuận đóng góp (Contribution Margin) ròng từ 11 – 14 BRL/đơn**. Đây là một bài toán Unit Economics cực kỳ lành mạnh và có lãi lớn!
3. **Lỗ hổng Trợ giá Quá mức tại Curitiba (-215.62%):**
   * Tuy nhiên, bài toán tại Curitiba lại hoàn toàn bất thường: Khách chỉ trả bình quân **2.29 BRL/đơn** nhưng công ty phải trả cho shipper tới **7.23 BRL/đơn** (bù lỗ **4.94 BRL/đơn**).
   * Mức bù lỗ gần 5 BRL/đơn này đã nuốt trọn hơn một nửa biên hoa hồng thu được từ các gian hàng, khiến biên lợi nhuận ròng của toàn khu vực Curitiba bị suy giảm nghiêm trọng.

### 1.4. Đề xuất Hành động & Mô phỏng Quyết định (DSS Scenarios)
1. **Không Tăng Cước Khách hàng Đơn thuần (Tránh Churn):**
   * Nếu vội vàng tăng phí giao hàng của khách tại Curitiba từ 2.29 BRL lên 7 BRL (Dynamic Pricing), khách hàng sẽ ngay lập tức hủy ứng dụng để chuyển sang iFood.
2. **Triển khai Thuật toán Ghép đơn Thông minh (Dynamic Batching Algorithm):**
   * *Kịch bản DSS (What-if):* Nếu cải tiến hệ thống ghép 2 đơn hàng cùng một TTTM đi cùng một trục đường cho 1 shipper, chi phí giao mỗi đơn sẽ giảm từ 7.23 BRL xuống còn **4.50 BRL**.
   * Khi đó, mức bù lỗ tại Curitiba giảm từ 4.94 BRL xuống chỉ còn **2.21 BRL/đơn**, đưa mảng vận chuyển của Curitiba về vùng an toàn có lãi ròng sau khi trừ hoa hồng.
3. **Thiết lập Ngưỡng Giá trị Đơn hàng Tối thiểu để Trợ giá (Free-Ship Threshold):**
   * Chỉ áp dụng mức cước ưu đãi 2.29 BRL cho các đơn hàng có giá trị giỏ hàng ≥ 50 BRL. Đối với các đơn hàng giá trị thấp (< 30 BRL), thu đúng mức phí cơ bản 5.00 BRL để bảo vệ biên lợi nhuận đơn vị.

---

## 2. Quản trị Rủi ro Cổng Thanh toán (Payment Risk Management)

### 2.1. Mục tiêu Phân tích
Đánh giá mức độ chấp nhận của người tiêu dùng đối với từng phương thức thanh toán và đo lường độ ổn định kỹ thuật của hệ thống thanh toán thông qua tỷ lệ giao dịch thất bại (Fail Rate %).

### 2.2. Bảng Kết quả Dữ liệu Thực nghiệm

| Phương thức Thanh toán | Tổng số Giao dịch | Giao dịch Thất bại | Tỷ lệ Thất bại (%) | Đánh giá Sức khỏe Kỹ thuật |
|:---|:---:|:---:|:---:|:---|
| **ONLINE** (Cổng trực tuyến) | **311,665** | **24** | **0.01%** | **Cực kỳ xuất sắc:** Độ ổn định tiệm cận 100% |
| **VOUCHER** (Mã giảm giá/Ví) | **47,387** | **406** | **0.86%** | **Rủi ro kỹ thuật:** Tỷ lệ lỗi cao gấp 86 lần Online |
| **DEBIT** (Thẻ ghi nợ) | 12,148 | 4 | **0.03%** | Rất ổn định |
| **STORE_DIRECT_PAYMENT** | 6,567 | 10 | **0.15%** | Thanh toán trực tiếp tại quầy quán |
| **MEAL_BENEFIT** (Thẻ ăn trưa) | 6,479 | 1 | **0.02%** | Cực kỳ ổn định |
| **CREDIT** (Thẻ tín dụng) | 4,901 | 3 | **0.06%** | Rất ổn định |

### 2.3. Khám phá Nghiệp vụ (Key Business Insights)
1. **Cơ sở Hạ tầng Thanh toán Trực tuyến (ONLINE) Đạt Tiêu chuẩn Vàng:**
   * Phương thức `ONLINE` áp đảo tuyệt đối với hơn 311.000 giao dịch (chiếm hơn 80% tổng số thanh toán).
   * Tỷ lệ thất bại gần như bằng không (**0.01%** - chỉ 24 ca lỗi trên hơn 300.000 giao dịch). Điều này chứng minh cổng thanh toán tích hợp (Payment Gateway) của Delivery Center có khả năng chịu tải và độ tin cậy cấp doanh nghiệp (Enterprise-grade).
2. **Điểm nghẽn Trải nghiệm tại Cổng VOUCHER (0.86% Thất bại):**
   * Phương thức Voucher ghi nhận 406 ca thất bại (chiếm hơn 90% tổng số ca lỗi của toàn hệ thống).
   * *Nguyên nhân cốt lõi:* Khách hàng nhập mã giảm giá đã hết hạn, không đạt giá trị đơn hàng tối thiểu, hoặc hệ thống đồng bộ mã khuyến mãi giữa sàn thương mại điện tử (Marketplace) và Delivery Center bị độ trễ (Latency/Sync mismatch), dẫn đến việc giao dịch bị từ chối ở bước xác thực cuối cùng.

### 2.4. Đề xuất Hành động Kỹ thuật & UX/UI
1. **Cải tiến Luồng Xác thực Voucher (Pre-validation UX):**
   * Thiết kế giao diện thanh toán thông minh: Tự động kiểm tra điều kiện áp dụng Voucher (Valid check) ngay trên giỏ hàng trước khi người dùng bấm "Đặt đơn". Tự động làm mờ (Grey-out) các mã không đủ điều kiện và cung cấp lý do cụ thể (Ví dụ: *"Cần thêm 15 BRL để sử dụng mã này"*).
2. **Triệt tiêu Hoàn toàn Tiền mặt:**
   * Tỷ lệ thanh toán không tiền mặt (Cashless) của hệ thống đã đạt trên 98%. Tiếp tục duy trì chính sách này để loại bỏ rủi ro tài xế giữ tiền mặt, giảm thiểu thời gian nộp tiền và triệt tiêu nguy cơ thất thoát tài chính.
