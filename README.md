# 📊 Delivery Center Data Analysis & Business Intelligence

**Tác giả:** Cao Thành Thuận  
**Định hướng:** Data Analyst / Business Analyst  
**Lĩnh vực (Domain):** F&B, E-commerce, Supply Chain, Logistics

---

## 🎯 Mục tiêu Dự án (Project Objective)
Dự án phân tích dữ liệu toàn diện nhằm đánh giá hiệu suất của nền tảng giao nhận Online-to-Offline (O2O). Đóng vai trò là một Data Analyst, tôi thực hiện khai phá tập dữ liệu khổng lồ để trả lời 3 câu hỏi kinh doanh cốt lõi:
1. Nền tảng đang sinh lời hay bù lỗ trên từng khu vực?
2. Điểm nghẽn (Bottlenecks) nào đang phá hủy trải nghiệm thời gian chờ của khách hàng?
3. Năng lực đáp ứng và rủi ro từ các đối tác cửa hàng/tài xế hiện tại ra sao?

---

## 🛠️ Bộ kỹ năng Phân tích (Core DA Skills Demonstrated)
Dự án minh chứng khả năng xử lý bài toán dữ liệu từ đầu đến cuối (End-to-End Data Lifecycle):
*   **Business Understanding:** Chuyển hóa bài toán kinh doanh thành các truy vấn dữ liệu cụ thể.
*   **Data Wrangling & SQL:** Sử dụng T-SQL (CTEs, Window Functions, JOINs, Aggregations) để làm sạch, xử lý và tổng hợp dữ liệu quy mô lớn.
*   **Data Modeling:** Thiết lập mô hình quan hệ (Relational Model) tối ưu hóa truy vấn.
*   **Data Visualization:** Thiết kế Dashboard Power BI mang tính định hướng hành động (Actionable) với UI/UX thân thiện.
*   **Data Storytelling:** Rút ra Insights sắc bén và đề xuất giải pháp thực tiễn.

---

## 📈 Kết quả Trực quan hóa (Power BI Dashboard)
*(Bảng điều khiển trung tâm giúp cấp quản lý giám sát chỉ số tài chính và vận hành)*

![Delivery Center Command Center Dashboard](images\Dashboard.png)

---

## 💡 Khám phá Kinh doanh & Đề xuất (Key Insights & Recommendations)
*(Truy cập thư mục `05_business_analysis` để xem chi tiết mã nguồn SQL và báo cáo PDF đính kèm)*

**1. Cảnh báo Lỗ hổng Lợi nhuận (Profitability Risk)**
*   **Insight:** Khu vực Curitiba ghi nhận biên lợi nhuận vận chuyển âm 215.62%. Chi phí trả đối tác đang vượt quá xa doanh thu cước phí vận chuyển.
*   **Đề xuất:** Triển khai khẩn cấp thuật toán định giá động (Dynamic Pricing) theo giờ cao điểm tại Curitiba để bù đắp chi phí.

**2. Điểm nghẽn Chuỗi cung ứng (Lead Time Bottleneck)**
*   **Insight:** Khách hàng mất 119 phút chờ giao hàng, trong đó khâu "Chờ cửa hàng xác nhận" chiếm tới 49 phút (41% tổng thời gian).
*   **Đề xuất:** Bắt buộc áp dụng chế độ tự động nhận đơn (Auto-Accept) cho nhóm cửa hàng chiến lược (Tier-1) có khối lượng đơn lớn.

**3. Tối ưu hóa Hành vi Đa kênh (Omnichannel Strategy)**
*   **Insight:** Ngành FOOD phụ thuộc hoàn toàn vào Sàn trung gian (Marketplace). Ngược lại, ngành GOOD mang lại doanh thu trên Kênh tự doanh (Own Channel) cao gấp 2.8 lần.
*   **Đề xuất:** Ngừng đốt tiền kéo người dùng FOOD về App nội bộ. Dồn ngân sách phát triển chương trình Loyalty cho ngành GOOD để tối ưu chi phí hoa hồng.

---

## 🗄️ Mô hình Dữ liệu (Data Architecture & ERD)
Sơ đồ thực thể liên kết (ERD) minh họa cách tổ chức các bảng dữ liệu gốc phục vụ truy vấn:

![Entity Relationship Diagram - ERD](images\ERD.drawio.png)

---

## 📁 Cấu trúc Kho lưu trữ (Project Workspace)
Toàn bộ tư duy phân tích được thể hiện qua cấu trúc thư mục sau:

*   📂 **`01_business_understanding/`**: Khung logic bài toán kinh doanh và định nghĩa Metrics.
*   📂 **`02_data_understanding/`**: Từ điển dữ liệu (Data Dictionary) và cấu trúc ERD.
*   📂 **`03_database/` & `04_data_cleaning/`**: Các kịch bản SQL xử lý, làm sạch và chuẩn hóa định dạng dữ liệu phục vụ phân tích.
*   📂 **`05_business_analysis/`**: (Thư mục trọng tâm) Chứa các truy vấn phân tích chuyên sâu (SQL) và báo cáo quản trị (PDF).
*   📂 **`powerbi/`**: Chứa file báo cáo trực quan (`.pbix`).
*   📂 **`datasets/` & `images/`**: Dữ liệu gốc và tài nguyên hình ảnh.

---
*Dự án đóng vai trò như một danh mục đầu tư (Portfolio) thể hiện năng lực khai thác dữ liệu để giải quyết các bài toán kinh doanh thực tế.*