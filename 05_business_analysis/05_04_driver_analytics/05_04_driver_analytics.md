# BÁO CÁO PHÂN TÍCH KINH DOANH: CƠ CẤU NGUỒN LỰC & HIỆU SUẤT TÀI XẾ
**Chuyên đề:** Phân tích Kinh tế Chia sẻ (Gig-Economy vs. 3PL) & Chiến thuật Định tuyến Tài xế  
**Tham chiếu mã nguồn:** `05_04_driver_analytics.sql`  
**Tác giả:** Cao Thành Thuận  
**Tập dữ liệu:** Brazilian Delivery Center (Tháng 01 – 04/2021)  

---

## 1. Phân tích Cơ cấu Nguồn lực Vận chuyển (Workforce Structure)

### 1.1. Mục tiêu Phân tích
Đánh giá tỷ trọng đóng góp của các nhóm tài xế vào tổng sản lượng giao hàng dựa trên loại hình phương tiện (Xe máy `MOTOBOY` vs. Xe đạp `BIKER`) và hình thức hợp đồng lao động (Tự do `FREELANCE` vs. Đối tác logistics `LOGISTIC OPERATOR`).

### 1.2. Bảng Kết quả Dữ liệu Thực nghiệm

| Loại Phương tiện | Hình thức Hợp tác | Tổng số Chuyến giao Thành công | Tỷ trọng Đóng góp (%) | Đánh giá Vai trò trong Hệ thống |
|:---|:---|:---:|:---:|:---|
| **MOTOBOY** | **FREELANCE** | **152,517** | **44.64%** | Lực lượng nòng cốt, cơ động nhất |
| **BIKER** | **FREELANCE** | **93,080** | **26.89%** | Đột phá: Đảm nhận hơn 1/4 tổng đơn hàng nội đô |
| **MOTOBOY** | **LOGISTIC OPERATOR** | **79,420** | **28.47%** | Đội xe đối tác 3PL, đảm bảo cam kết giờ cao điểm |
| **BIKER** | **LOGISTIC OPERATOR** | **14** | **0.00%** | Mô hình thử nghiệm không hiệu quả |

### 1.3. Khám phá Nghiệp vụ (Key Business Insights)
1. **Sự Thống trị Tuyệt đối của Nền kinh tế Chia sẻ (Gig-Economy ~71.5%):**
   * Lực lượng tài xế tự do (Freelance) gánh vác tới **71.53% tổng số chuyến giao hàng** thành công toàn hệ thống (hơn 245.000 đơn).
   * *Ý nghĩa chiến lược:* Delivery Center đã tận dụng cực kỳ xuất sắc nguồn lao động tự do để tối thiểu hóa chi phí cố định (Fixed Cost). Nền tảng không phải trả lương cứng hay bảo trì phương tiện mà chỉ thanh toán theo đơn hàng hoàn tất (`order_delivery_cost`).
2. **Bất ngờ từ Đội xe Đạp Tự do (Biker Freelance - 26.89%):**
   * Đội ngũ tài xế xe đạp tự do hoàn thành tới **93.080 đơn hàng**, chiếm hơn 1/4 tổng sản lượng. Đây là phát hiện đáng chú ý: Trong bán kính hẹp quanh TTTM (dưới 2.5 km) và địa hình đô thị đông đúc, xe đạp có khả năng luồn lách linh hoạt, không tốn chi phí xăng xe và không bị kẹt xe vào giờ tan tầm.
3. **Thất bại của Mô hình "Xe đạp Thuê ngoài" (Biker - Logistic Operator: 14 đơn):**
   * Các công ty vận tải 3PL gần như bỏ ngỏ phân khúc xe đạp (chỉ giao 14 đơn). Đối tác logistics chuyên nghiệp bắt buộc tài xế phải dùng xe máy để chạy đa dạng nhiều loại đơn và cự ly xa hơn nhằm tối ưu hợp đồng vận chuyển.

### 1.4. Đề xuất Hành động
* **Chiến lược Giữ chân Lực lượng Freelance (Retention & Loyalty):** Vì nền tảng phụ thuộc hơn 70% vào lao động tự do, rủi ro lớn nhất là tài xế chuyển sang chạy cho các đối thủ (iFood/Rappi) khi có chính sách thưởng cao hơn. Cần xây dựng chương trình bậc hạng (Tiering: Bạc, Vàng, Kim Cương) với các đặc quyền ưu tiên nhận cuốc ngắn gần Hub và hỗ trợ bảo hiểm tai nạn nghề nghiệp.
* **Loại bỏ Hoàn toàn Hợp đồng Xe đạp với Đối tác 3PL:** Cắt giảm ngân sách quản lý cho nhóm Biker - Logistic Operator; yêu cầu đối tác 3PL chỉ cung cấp 100% tài xế Motoboy cho các chặng giao đường dài (trên 4 km).

---

## 2. Đánh giá Hiệu suất Cá nhân & Chiến thuật Định tuyến (Top Driver Routing Tactics)

### 2.1. Mục tiêu Phân tích
Xác định Top tài xế cá nhân có năng suất vượt trội nhất và bóc tách chiến thuật chọn chuyến (quãng đường di chuyển trung bình) để đúc kết thành bài học thực tế cho toàn đội xe.

### 2.2. Bảng Kết quả Dữ liệu (Top 5 Tài xế Cá nhân Xuất sắc nhất)

| Mã Tài xế (Driver ID) | Loại Xe | Tổng số Đơn Hoàn tất | Quãng đường TB / Chuyến (Mét) | Chiến thuật Nhận đơn |
|:---:|:---:|:---:|:---:|:---|
| **17457** | MOTOBOY | **918** | **2,745** | **Chiến thuật Vùng lõi (Bán kính hẹp dưới 3 km)** |
| **15561** | MOTOBOY | **849** | 3,422 | Bán kính tiêu chuẩn (3 – 4 km) |
| **7615** | MOTOBOY | **847** | 3,667 | Bán kính tiêu chuẩn (3 – 4 km) |
| **11063** | MOTOBOY | **832** | **4,972** | **Chiến thuật Đường dài (Marathon Rider ~5 km)** |
| **5527** | MOTOBOY | **799** | 2,699 | Chiến thuật Vùng lõi (Bán kính hẹp dưới 3 km) |

### 2.3. Khám phá Nghiệp vụ (Key Business Insights)
1. **Sự Phân hóa Rõ rệt về Chiến thuật Hoạt động:**
   * **Chiến thuật Vùng lõi (Driver 17457 & 5527):** Đạt sản lượng đơn cao nhất (hơn 900 đơn) bằng cách chủ động "bám trụ" ngay tại sảnh TTTM, chỉ nhận các cuốc giao ngắn trong bán kính dưới 3 km (bình quân chỉ 2.7 km). Chiến thuật này giúp rút ngắn chu kỳ giao nhận (Cycle Time), quay đầu về Hub nhanh để nhận đơn tiếp theo, tối đa hóa số đơn/ngày.
   * **Chiến thuật Đường dài / Xuyên quận (Driver 11063):** Dù cự ly bình quân lên tới **gần 5 km (4,972 mét)** – xa gần gấp đôi tài xế dẫn đầu, tài xế này vẫn hoàn thành tới 832 đơn hàng. Điều này minh chứng cho năng lực thông thuộc địa hình đô thị, kỹ năng định tuyến (Routing) và phân bổ thời gian cực kỳ điêu luyện.
2. **Ưu thế Tuyệt đối của Xe máy ở Nhóm Năng suất Cao:** Toàn bộ Top 5 tài xế năng suất cao nhất đều sử dụng xe máy (`MOTOBOY`), khẳng định vị thế không thể thay thế của phương tiện cơ giới trong bài toán chạy đua với thời gian.

### 2.4. Đề xuất Hành động & Cải tiến Thuật toán Điều phối (Dispatch Algorithm)
1. **Tối ưu Thuật toán Ghép cụm Đơn hàng ngắn (Batching Algorithm):**
   * Học tập chiến thuật của tài xế `17457`: Cải tiến hệ thống điều phối thông minh để gom 2–3 đơn hàng có cùng tuyến đường trong bán kính dưới 3 km giao cho các tài xế có tốc độ cao, giúp tăng thu nhập cho tài xế thêm 30% trong khi giảm chi phí giao mỗi đơn của công ty.
2. **Chương trình "Đại sứ Tài xế" (Driver Mentorship):**
   * Trích xuất danh sách Top 50 tài xế xuất sắc để vinh danh định kỳ. Mời các tài xế giàu kinh nghiệm chia sẻ kỹ năng định vị, chọn giờ trực chiến và an toàn giao thông cho các tài xế mới gia nhập nền tảng.
