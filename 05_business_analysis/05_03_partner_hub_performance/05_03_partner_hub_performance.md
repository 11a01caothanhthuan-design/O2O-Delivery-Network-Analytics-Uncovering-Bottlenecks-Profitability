# BÁO CÁO PHÂN TÍCH KINH DOANH: ĐÁNH GIÁ NĂNG LỰC HUB & MA TRẬN RỦI RO ĐỐI TÁC CỬA HÀNG
**Chuyên đề:** Hiệu suất Vận hành Hub TTTM & Quản trị Rủi ro Hủy đơn Cửa hàng  
**Tham chiếu mã nguồn:** `05_03_partner_hub_performance.sql`  
**Tác giả:** Cao Thành Thuận  
**Tập dữ liệu:** Brazilian Delivery Center (Tháng 01 – 04/2021)  

---

## 1. Đánh giá Năng lực Trung tâm Phân phối (Hub Performance Benchmark)

### 1.1. Mục tiêu Phân tích
Đo lường thời gian vận chuyển thực tế (`delivery_time_minutes`) tại các trung tâm gom hàng (Hubs) đặt tại các Trung tâm Thương mại lớn trên 4 vùng lãnh thổ (Curitiba, São Paulo, Rio de Janeiro, Porto Alegre), từ đó thiết lập thước đo chuẩn (Benchmark) và tìm ra nguyên nhân đằng sau sự chênh lệch hiệu suất.

### 1.2. Bảng Kết quả Dữ liệu (Top Hub có tốc độ giao hàng nhanh nhất)

| Tên Hub (TTTM) | Thành phố | Tổng số Đơn hoàn tất | Thời gian Giao TB (Phút) | Phân tầng Hiệu suất |
|:---|:---|:---:|:---:|:---|
| **HOTMILK SHOPPING** | **CURITIBA** | 7,015 | **16.52** | Xuất sắc (Dưới 20 phút) |
| **PHP SHOPPING** | **CURITIBA** | 4,243 | **17.71** | Xuất sắc (Dưới 20 phút) |
| **PYTHON SHOPPING** | **CURITIBA** | 6,970 | **18.50** | Xuất sắc (Dưới 20 phút) |
| **FORTRAN SHOPPING** | **CURITIBA** | 8,866 | **20.08** | Tiệm cận xuất sắc (~20 phút) |
| **PEOPLE SHOPPING** | **RIO DE JANEIRO** | 17,961 | **20.08** | Năng lực điều phối cao ở đại đô thị |
| **SMALL SHOPPING** | **SÃO PAULO** | 12,878 | 18.59 | Đạt chuẩn tốt tại São Paulo |

### 1.3. Khám phá Nghiệp vụ (Key Business Insights)
1. **Sự Thống trị Tốc độ của Đô thị Curitiba:**
   * Toàn bộ 4 Hub đặt tại Curitiba đều nằm trong nhóm dẫn đầu về tốc độ giao hàng nhanh nhất toàn hệ thống (bình quân chỉ 16.5 – 20 phút/đơn).
   * *Bản chất đằng sau tốc độ:* Mối liên hệ hữu cơ với bài toán chi phí: Để đạt được tốc độ giao hàng dưới 18 phút tại một thành phố có mật độ đơn thưa hơn São Paulo, Delivery Center đã phải **trả mức cước phí rất cao cho tài xế (bù lỗ trợ giá cước tới 215%)** nhằm duy trì lực lượng shipper luôn túc trực nhận cuốc ngay khi runner đưa hàng ra khỏi cửa TTTM.
2. **Sức bền Vận hành tại các Đại Đô thị (São Paulo & Rio de Janeiro):**
   * Các Hub như `PEOPLE SHOPPING` (Rio) và `SMALL SHOPPING` (São Paulo) gánh khối lượng đơn cực lớn (13.000 – 18.000 đơn) nhưng vẫn duy trì thời gian giao hàng quanh mốc 18 – 20 phút. Đây là minh chứng cho việc mô hình Hub tại mall phát huy hiệu quả tối đa tại các đô thị có mật độ dân cư dày đặc.

### 1.4. Đề xuất Hành động
* **Đóng gói Quy trình Chuẩn (SOP Replication):** Phân tích sơ đồ luồng điều phối của `HOTMILK SHOPPING` để nhân bản cho các trạm Hub có tốc độ chậm hơn tại Porto Alegre.
* **Cân bằng giữa Tốc độ và Chi phí:** Tại Curitiba, không cần thiết phải "ép" thời gian giao hàng xuống mức cực đoan 16 phút nếu cái giá phải trả là bù lỗ cước quá lớn. Cho phép dung sai thời gian giao hàng nới lỏng lên 25 – 30 phút để tăng khả năng ghép đơn (Batching), giảm gánh nặng trợ giá.

---

## 2. Ma trận Rủi ro Đối tác Cửa hàng (Store Operational Risk Matrix)

### 2.1. Mục tiêu Phân tích
Nhận diện và cô lập các đối tác cửa hàng (sản lượng phát sinh > 50 đơn) có tỷ lệ hủy đơn cao bất thường nhằm ngăn chặn tổn hại uy tín thương hiệu, lãng phí tài nguyên tài xế và phát hiện nguy cơ gian lận.

### 2.2. Bảng Kết quả Dữ liệu (Top Cửa hàng Rủi ro Cao nhất)

| Tên Cửa hàng | Phân khúc | Thành phố | Tổng số Đơn | Số đơn Hủy | Tỷ lệ Hủy (%) | Phân loại Rủi ro & Tác động |
|:---|:---:|:---:|:---:|:---:|:---|
| **MUSPUO SMIRU** | **GOOD** | **SÃO PAULO** | **1,037** | **1,037** | **100.00%** | **Báo động đỏ:** Lỗi hệ thống nghiêm trọng / Gian lận |
| **MZU PIUI** | **FOOD** | CURITIBA | 103 | 70 | **67.96%** | Cứ 3 đơn thì hủy hơn 2 đơn |
| **PEC PILIS** | **FOOD** | RIO DE JANEIRO | 57 | 36 | **63.16%** | Bếp thường xuyên quá tải / Hết món |
| **PIARU** | **FOOD** | SÃO PAULO | 74 | 35 | **47.30%** | Vi phạm cam kết dịch vụ nghiêm trọng |
| **PIZ RUSMIURIMA** | **FOOD** | CURITIBA | 132 | 60 | **45.45%** | Tỷ lệ hủy tiệm cận 50% |
| **UVURUSM** | **GOOD** | SÃO PAULO | **3,781** | **1,154** | **30.52%** | **Rò rỉ khối lượng lớn:** Mất hơn 1.100 đơn bán lẻ |

### 2.3. Khám phá Nghiệp vụ (Key Business Insights)
1. **Trường hợp Bất thường Cực đoan: Gian hàng `MUSPUO SMIRU` (Hủy 100%):**
   * Đối tác này ghi nhận **1,037 đơn hàng phát sinh nhưng 100% đều bị hủy**.
   * *Bản chất sự cố:* Đây hoàn toàn không phải là năng lực bếp hay vận hành chậm, mà là dấu hiệu của:
     - Cửa hàng đã đóng cửa thực tế hoặc hết hàng tồn kho nhưng tài khoản vẫn treo mở trên sàn;
     - Lỗi xung đột API đồng bộ tồn kho giữa cửa hàng và hệ thống;
     - Hoặc hành vi trục lợi khuyến mãi/voucher (Fraud Ring) cố tình tạo đơn ảo rồi hủy.
2. **Ngành FOOD chiếm tỷ trọng áp đảo trong danh sách Hủy đơn cao:**
   * Các vị trí tiếp theo đều là quán đồ ăn (`FOOD`) với tỷ lệ hủy 45% – 68%. Điểm chung là các quán này thường xuyên bị quá tải hoặc hết món vào giờ cao điểm, hoặc nhân viên bếp từ chối nhận đơn do không đủ năng lực phục vụ.
3. **Rò rỉ Khối lượng Đơn hàng Lớn tại Đối tác `UVURUSM`:**
   * Cửa hàng thời trang/tiêu dùng `UVURUSM` phát sinh gần 3.800 đơn nhưng hủy tới 1.154 đơn (30.52%). Việc mất hơn 1.100 đơn hàng giá trị cao từ một đối tác duy nhất gây tổn thất hàng chục ngàn BRL doanh thu hoa hồng của nền tảng.

### 2.4. Đề xuất Hành động & Chính sách Quản trị Đối tác
1. **Can thiệp Tức thời (Emergency Protocol):**
   * **Tạm ngưng (Suspend) ngay lập tức** tài khoản `MUSPUO SMIRU` trên toàn bộ hệ thống; chuyển hồ sơ cho phòng An ninh mạng / Phòng chống Gian lận (Fraud Detection) để rà soát dòng tiền.
2. **Ban hành Chính sách Phạt và Hạn chế Hiển thị (Off-boarding & Shadowban Policy):**
   * Gian hàng có tỷ lệ hủy > 25% trong 7 ngày liên tiếp: Tự động hạ thứ hạng hiển thị (Shadowban) và áp dụng chế độ duyệt đơn thủ công (Manual Review).
   * Gian hàng có tỷ lệ hủy > 40%: Tạm dừng quyền nhận đơn và yêu cầu ký quỹ đảm bảo cam kết vận hành.
3. **Hỗ trợ Đồng bộ Tồn kho Tự động (Inventory API Integration):**
   * Đối với các đối tác bán lẻ quy mô lớn như `UVURUSM`, cử chuyên viên kỹ thuật hỗ trợ kết nối trực tiếp phần mềm quản lý kho với Delivery Center. Khi tồn kho bằng 0, hệ thống tự động ẩn sản phẩm để ngăn ngừa việc khách đặt đơn hàng không có thực.
