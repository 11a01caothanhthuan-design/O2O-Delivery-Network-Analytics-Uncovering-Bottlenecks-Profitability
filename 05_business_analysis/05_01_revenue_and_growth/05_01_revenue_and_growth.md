# BÁO CÁO PHÂN TÍCH KINH DOANH: TỔNG QUAN TÀI CHÍNH & ĐỘNG LỰC TĂNG TRƯỞNG
**Chuyên đề:** Phân tích GMV, Tăng trưởng MoM & Hành vi Đa kênh (Omnichannel)  
**Tham chiếu mã nguồn:** `05_01_revenue_and_growth.sql`  
**Tác giả:** Cao Thành Thuận  
**Tập dữ liệu:** Brazilian Delivery Center (Tháng 01 – 04/2021)  

---

## 1. Phân tích Tăng trưởng Tổng giá trị Giao dịch theo Tháng (Monthly GMV Growth)

### 1.1. Mục tiêu Phân tích
Đo lường quy mô dòng tiền khách hàng chi trả (Gross Merchandise Value - GMV), sản lượng đơn hàng hoàn tất và Giá trị đơn hàng trung bình (AOV) qua từng tháng nhằm nhận diện xu hướng kinh doanh và đánh giá tác động của bối cảnh dịch bệnh Covid-19 đợt 2 tại Brazil.

> **Định nghĩa chuẩn hóa:**  
> `GMV = Tiền hàng (Merchandise Value) + Cước phí vận chuyển thu từ khách (Delivery Fee)`  
> *(Chi phí trả đối tác tài xế `order_delivery_cost` được hạch toán riêng vào chi phí vận hành, không tính gộp vào doanh thu).*

### 1.2. Bảng Kết quả Dữ liệu Thực nghiệm

| Tháng | Sản lượng Đơn hoàn tất | Doanh thu Tiền hàng (BRL) | Phí ship thu khách (BRL) | Tổng GMV (BRL) | AOV (BRL/đơn) | Tăng trưởng GMV (MoM %) |
|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| **Tháng 1** | 70,276 | 6,344,119.34 | 489,106.02 | 6,833,225.36 | 97.23 | N/A |
| **Tháng 2** | 68,138 | 6,171,692.18 | 454,651.19 | 6,626,343.37 | 97.25 | **-3.03%** |
| **Tháng 3** | **104,422** | **11,240,617.02** | **593,291.61** | **11,833,908.63** | **113.33** | **+78.59%** |
| **Tháng 4** | 100,837 | 10,458,790.36 | 610,653.44 | 11,069,443.80 | 109.78 | **-6.46%** |

*(Ghi chú: Đơn vị tiền tệ là BRL - Đồng Real Brazil).*

### 1.3. Khám phá Nghiệp vụ (Key Business Insights)
1. **Cú hích Lệnh phong tỏa Covid-19 (Tháng 03/2021):**
   * Tổng GMV toàn hệ thống tăng trưởng bùng nổ **+78.59%** trong Tháng 3, vượt mốc 11.83 triệu BRL với hơn 104.000 đơn hàng hoàn tất.
   * Đồng thời, giá trị giỏ hàng trung bình (AOV) tăng vọt từ 97.25 BRL lên **113.33 BRL/đơn (+16.5%)**.
   * *Nguyên nhân thực tế:* Đây không phải chiến dịch giảm giá hay kích cầu thông thường. Tháng 03/2021 là thời điểm chính quyền các bang tại Brazil (São Paulo, Paraná, Rio de Janeiro) ban hành lệnh giới nghiêm và đóng cửa toàn bộ các trung tâm thương mại để đối phó với biến chủng Gamma (P.1). Mọi nhu cầu tiêu dùng và ẩm thực từ các gian hàng trong mall bị dồn nén 100% lên kênh giao hàng trực tuyến của Delivery Center.
2. **Hiệu ứng "Bình thường hóa" vào Tháng 4:**
   * Sang Tháng 4, GMV giảm nhẹ **-6.46%**, nhưng vẫn duy trì ở quy mô rất cao (11.07 triệu BRL và AOV đạt gần 110 BRL). Điều này cho thấy tập khách hàng hình thành thói quen đặt hàng từ mall đã giữ được độ gắn kết (Sticky Retention), không bị sụt giảm sâu sau khi các biện pháp phong tỏa nới lỏng từng phần.

### 1.4. Đề xuất Hành động (Actionable Recommendations)
* **Kế hoạch Dự báo Năng lực (Capacity Planning):** Xây dựng mô hình dự báo nhu cầu phản ứng nhanh theo các biến động xã hội và thời tiết. Khi có cảnh báo hạn chế đi lại hoặc thời tiết xấu, hệ thống cần tự động kích hoạt chế độ "High Demand", huy động sớm tài xế để duy trì tỷ lệ lấp đầy đơn.
* **Tối ưu Hóa Giá trị Vòng đời Khách hàng (Retention & CLV):** Phân nhóm tệp khách hàng gia nhập mới trong giai đoạn cao điểm Tháng 3 thành 3 phân khúc theo RFM (Recency, Frequency, Monetary). Triển khai chiến dịch email marketing và voucher hoàn tiền nhằm duy trì tần suất mua hàng.

---

## 2. Phân bổ GMV theo Kênh phân phối và Phân khúc Ngành hàng (Omnichannel Dynamics)

### 2.1. Mục tiêu Phân tích
Đánh giá mức độ phụ thuộc của doanh nghiệp vào các sàn thương mại điện tử bên thứ ba (Marketplace) so với kênh bán hàng tự doanh (Own Channel), bóc tách sự khác biệt chiến lược giữa hai ngành hàng: Thực phẩm/Đồ ăn (`FOOD`) và Hàng bán lẻ tiêu dùng (`GOOD`).

### 2.2. Bảng Kết quả Dữ liệu Thực nghiệm

| Kênh Phân phối | Ngành hàng | Số lượng Đơn | Tiền hàng (BRL) | Phí ship (BRL) | Tổng GMV (BRL) | AOV (BRL/đơn) | Tỷ trọng GMV (%) |
|:---|:---|:---:|:---:|:---:|:---:|:---:|:---:|
| **MARKETPLACE** | **FOOD** | 297,301 | 25,251,587.68 | 1,942,760.21 | **27,194,347.89** | 91.47 | **74.78%** |
| **OWN CHANNEL** | **GOOD** | 23,295 | 6,232,649.04 | 82,608.58 | **6,315,257.62** | **271.10** | **17.37%** |
| **MARKETPLACE** | **GOOD** | 14,343 | 2,080,093.13 | 84,498.84 | **2,164,591.97** | 150.92 | **5.95%** |
| **OWN CHANNEL** | **FOOD** | 8,705 | 645,141.05 | 37,834.62 | **682,975.67** | 78.46 | **1.88%** |
| *Khác (Chưa phân loại)*| - | 29 | 5,748.00 | 0.01 | 5,748.01 | - | 0.02% |

### 2.3. Khám phá Nghiệp vụ (Key Business Insights)
1. **Sự phụ thuộc tuyệt đối của ngành FOOD vào Marketplace (97.55%):**
   * Trong ngành FOOD, Marketplace đóng góp **27.19 triệu BRL** (chiếm 97.55% tổng GMV của ngành F&B), trong khi kênh tự doanh chỉ đạt vẻn vẹn 682.000 BRL.
   * *Bản chất tâm lý:* Khách hàng có thói quen ăn uống theo nhu cầu tức thì (Instant Craving), họ thường mở sẵn app giao đồ ăn quen thuộc (iFood, Rappi) để tìm món thay vì tải app riêng của từng thương hiệu hay app của TTTM.
2. **Kênh Tự doanh (Own Channel) thống trị ngành Hàng tiêu dùng (GOOD):**
   * Ngược lại hoàn toàn với FOOD, ngành hàng GOOD trên kênh Own Channel đạt doanh thu **6.32 triệu BRL**, cao gấp **2.92 lần** so với trên Marketplace (2.16 triệu BRL).
   * Kênh Own Channel ngành GOOD chiếm tới **74.47%** tổng doanh số bán lẻ thời trang, mỹ phẩm, đồ gia dụng tại TTTM.
   * **AOV cực khủng (271.10 BRL/đơn):** Đơn hàng GOOD tự doanh có giá trị giỏ hàng gấp gần 3 lần so với một đơn đồ ăn thông thường.
   * *Bản chất:* Các thương hiệu thời trang/bán lẻ lớn trong TTTM (như Renner, C&A...) đã có website bán hàng riêng mạnh mẽ. Họ sử dụng Delivery Center như một đơn vị hoàn tất đơn hàng vi mô (Micro-fulfillment Center) để lấy hàng từ quầy trong mall và giao siêu tốc trong ngày cho khách hàng.

### 2.4. Đề xuất Hành động (Actionable Recommendations)
1. **Tái phân bổ Ngân sách Marketing cho ngành FOOD:**
   * **Ngừng ngay việc đốt tiền chạy quảng cáo cài đặt ứng dụng (App Install Ads)** để ép người tiêu dùng đồ ăn chuyển từ Marketplace sang App tự sở hữu, bởi rào cản hành vi quá lớn và chi phí CAC sẽ không bao giờ hoàn vốn.
   * Chuyển ngân sách đó thành quỹ hỗ trợ các gian hàng F&B đấu thầu vị trí hiển thị ưu tiên (Sponsored Listing) trên iFood/Rappi nhằm tối đa hóa lưu lượng truy cập tại các gian hàng trong mall.
2. **Nhân rộng Chiến lược Bán lẻ Vi mô (Micro-Hub Strategy) cho ngành GOOD:**
   * Tập trung phát triển giải pháp API kết nối đồng bộ tồn kho thời gian thực (Real-time Inventory) giữa hệ thống POS của các chuỗi bán lẻ tại TTTM và hệ thống điều phối của Delivery Center.
   * Định vị dịch vụ: *"Mua hàng trên web chính hãng - Nhận hàng từ TTTM gần nhất trong 2 giờ"*. Đây là lợi thế cạnh tranh độc quyền mà các sàn thương mại điện tử thuần túy (như Mercado Livre, Amazon) không thể cạnh tranh về tốc độ.
