# 📊 Delivery Center: O2O Logistics Analytics & Business Intelligence

**Tác giả:** Cao Thành Thuận  
**Định hướng:** Business Intelligence Analyst / Data Analyst  
**Lĩnh vực (Domain):** Cloud Logistics, Omnichannel Retail, F&B, Supply Chain Management  
**Tập dữ liệu:** Brazilian Delivery Center Dataset (Tháng 01 – 04/2021)  

---

## 🎯 Mục tiêu Dự án (Project Objective)
Dự án phân tích dữ liệu toàn diện nhằm đánh giá hiệu suất vận hành và hiệu quả tài chính của mô hình **Cloud Logistics (Trung tâm giao nhận tập trung đặt tại các Trung tâm Thương mại - Shopping Malls)** tại Brazil. 

Dưới góc nhìn của một BI/Data Analyst, dự án giải quyết 3 bài toán quản trị chiến lược:
1. **Bài toán Hiệu quả Đơn vị (Unit Economics):** Bóc tách doanh thu hoa hồng dịch vụ (Take-rate) và chính sách trợ giá cước vận chuyển (Shipping Subsidy) tại từng đô thị để tìm điểm hòa vốn.
2. **Điểm nghẽn Chuỗi cung ứng (Supply Chain Bottlenecks):** Phân rã vòng đời đơn hàng (Customer Lead Time), bóc tách tác động của Đơn hẹn giờ (Scheduled Orders) và cô lập thời gian điều phối nội bộ tại Hub TTTM.
3. **Quản trị Rủi ro Đối tác & Tối ưu Đa kênh (Omnichannel Strategy):** Đánh giá năng lực của các đối tác cửa hàng (SLA vi phạm, rủi ro hủy đơn), lực lượng tài xế Gig-Economy, và sự dịch chuyển kênh bán trong bối cảnh giãn cách xã hội do Covid-19 đợt 2 (tháng 3/2021 tại Brazil).

---

## 🛠️ Bộ kỹ năng Phân tích (Core Competencies Demonstrated)
Dự án minh chứng khả năng xử lý bài toán dữ liệu từ đầu đến cuối (End-to-End Data Lifecycle) theo chuẩn học thuật và thực tiễn doanh nghiệp:
*   **Business & Decision Context:** Nắm vững bản chất mô hình kinh doanh O2O, chuyển hóa mục tiêu quản trị thành bộ chỉ số đo lường (OKRs / KPIs) có tính truy vết cao (Traceability).
*   **Data Wrangling & T-SQL:** Xây dựng Data Pipeline phân tách rõ ràng lớp dữ liệu Thô (`raw`) và Sạch (`clean`). Khử trùng lặp hơn 20.000 dòng, xử lý giá trị khuyết thiếu (NULLs), chuẩn hóa các bất thường về thời gian (Chronological Anomalies) và lọc tài khoản ảo/test.
*   **Dimensional Modeling (Kimball):** Thiết lập mô hình quan hệ Star Schema phân định rõ các bảng Fact giao dịch (`Orders`, `Deliveries`, `Payments`) và Dimension nghiệp vụ (`Stores`, `Hubs`, `Drivers`, `Channels`).
*   **Advanced Analytics & DSS Thinking:** Phân tích What-if, phân rã phương sai, phân vị (Percentiles/Median) thay vì chỉ dựa vào số trung bình cộng (Mean) dễ bị méo mó do Outliers.
*   **Actionable Storytelling:** Báo cáo quản trị mạch lạc, đề xuất chiến lược can thiệp dựa trên bằng chứng dữ liệu thực nghiệm (Evidence-based Recommendations).

---

## 📈 Kết quả Trực quan hóa (Power BI Dashboard)
*(Bảng điều khiển trung tâm hỗ trợ Ban Giám đốc giám sát chỉ số tài chính, vận hành và cảnh báo sớm)*

![Delivery Center Command Center Dashboard](images/Dashboard.png)

---

## 💡 Khám phá Kinh doanh & Đề xuất (Key Insights & Recommendations)
*(Truy cập thư mục `05_business_analysis` để xem chi tiết mã nguồn SQL và 5 báo cáo quản trị chi tiết)*

### 1. Quản trị Trợ giá Vận chuyển & Điểm hòa vốn (Shipping Subsidy vs. Unit Economics)
*   **Thực trạng Dữ liệu:** Tại đô thị vệ tinh Curitiba, chênh lệch cước vận chuyển ghi nhận âm **-215.62%** (cước thu từ khách chỉ đạt 63,284 BRL trong khi chi phí trả tài xế lên tới 199,738 BRL, tức công ty phải bù lỗ 136,454 BRL).
*   **Bản chất Kinh doanh:** Đây không phải "thất bại kinh doanh" mà là hệ quả của **Chính sách trợ giá vận chuyển (Loss-Leader Strategy)** nhằm mở rộng độ phủ thị trường. Tuy nhiên, mức bù lỗ hơn 3 lần chi phí thu về đang đe dọa biên lợi nhuận đóng góp.
*   **Đề xuất Can thiệp:**
    *   Không vội vàng tăng phí ship khách (tránh nguy cơ mất thị phần vào tay các đối thủ iFood/Rappi).
    *   Áp dụng **Thuật toán ghép đơn thông minh (Dynamic Batching)** tại Curitiba: nâng tỷ lệ ghép 1.5 – 2 đơn/chuyến cho nhóm cự ly dưới 3 km, giảm chi phí giao mỗi đơn từ 7.2 BRL xuống 4.8 BRL.
    *   Tái đàm phán mức phí dịch vụ (Take-rate %) với các đối tác gian hàng lớn tại TTTM để cơ chế trợ giá chéo (Cross-subsidy) đạt điểm hòa vốn.

### 2. Giải mã Điểm nghẽn Thời gian Giao hàng (119 Phút Lead Time & Hub Expedition)
*   **Thực trạng Dữ liệu:** Khách hàng ghi nhận thời gian chờ giao hàng trung bình là 119 phút, trong đó khâu "Chờ xác nhận đơn" hiển thị 49 phút và khâu chuẩn bị bếp là 16 phút.
*   **Bản chất Kinh doanh:**
    *   Chỉ số 49 phút bị kéo dài giả tạo (Artificially Inflated) do tập dữ liệu gộp chung **Đơn hẹn giờ trước (Scheduled Orders)** với **Đơn giao ngay (Instant Orders)**. 
    *   Khoảng chênh lệch 28 phút (giữa 91 phút tổng các bước đơn lẻ và 119 phút Lead Time) chính là **Thời gian xử lý gom hàng nội bộ tại Hub TTTM (Expedition & Consolidation)**: nhân viên runner đi bộ lấy hàng từ các gian hàng trong mall về Hub trung tâm để đóng gói.
*   **Đề xuất Can thiệp:**
    *   Tách biệt bộ chỉ số SLA: Đo lường thời gian nhận đơn bằng **Trung vị (Median)** hoặc **P80** riêng cho nhóm Đơn giao ngay (mục tiêu dưới 5 phút).
    *   Bắt buộc bật chế độ **Tự động nhận đơn (Auto-Accept)** vào khung giờ cao điểm cho nhóm đối tác Tier-1.
    *   Tối ưu hóa sơ đồ lấy hàng (Picking Route) của Runner trong TTTM để rút ngắn 28 phút lưu kho trung tâm xuống dưới 15 phút.

### 3. Tối ưu Chiến lược Đa kênh (Omnichannel) trong bối cảnh Covid-19 Wave 2
*   **Thực trạng Dữ liệu:** Doanh thu tháng 03/2021 tăng vọt **+75.31%** (đạt đỉnh 12.5 triệu BRL), sau đó chững lại vào tháng 4 (-6.31%). Ngành FOOD phụ thuộc 97.5% vào Sàn trung gian (Marketplace), trong khi ngành GOOD tạo doanh thu trên Kênh tự doanh (Own Channel) cao gấp 2.8 lần so với Marketplace.
*   **Bản chất Kinh doanh:** Tháng 03/2021 là đỉnh điểm làn sóng phong tỏa Covid-19 tại Brazil. Các trung tâm thương mại đóng cửa hoàn toàn việc mua sắm trực tiếp:
    *   *Ngành FOOD:* Người dùng có thói quen tập trung trên các ứng dụng giao đồ ăn quen thuộc (iFood).
    *   *Ngành GOOD (Thời trang, Gia dụng):* Khách hàng đặt mua qua website/app riêng của thương hiệu (Own Channel) và Delivery Center đóng vai trò kho trung chuyển vi mô (Micro-fulfillment Hub) ngay tại TTTM để ship hàng trong ngày.
*   **Đề xuất Can thiệp:**
    *   *Ngành FOOD:* Ngừng ngân sách marketing tốn kém để lôi kéo khách hàng tải App riêng; tập trung tối ưu hóa chi phí quảng cáo hiển thị ngay trên các sàn Marketplace.
    *   *Ngành GOOD:* Đẩy mạnh liên kết API tồn kho theo thời gian thực (Real-time Inventory Sync) với website tự doanh của các nhãn hàng tại TTTM, áp dụng các gói vận chuyển thần tốc Same-Day Delivery để giữ chân khách hàng hậu phong tỏa.

---

## 🗄️ Mô hình Dữ liệu (Dimensional Model & Architecture)
Sơ đồ quan hệ thực thể (ERD) minh họa cách chuẩn hóa và liên kết dữ liệu giữa Fact và Dimension:

![Entity Relationship Diagram - ERD](images/ERD.drawio.png)

---

## 📁 Cấu trúc Thư mục Dự án (Project Structure)
Dự án được tổ chức khoa học theo vòng đời giải pháp BI/Analytics:

```text
├── 01_business_understanding/       # Bối cảnh nghiệp vụ, Problem Statement & Câu hỏi quản trị
├── 02_data_understanding/           # Từ điển dữ liệu (Data Dictionary) & Data Lineage
├── 03_database/                     # Script DDL khởi tạo cơ sở dữ liệu và schema (raw/clean)
├── 04_data_cleaning/                # Pipeline SQL làm sạch, khử trùng lặp và xử lý Outliers
├── 05_business_analysis/            # Bộ 5 chuyên đề phân tích chuyên sâu (SQL + Báo cáo .md)
│   ├── 05_01_revenue_and_growth/    # Doanh thu GMV, MoM Growth & Bối cảnh dịch bệnh
│   ├── 05_02_operations_bottlenecks/# Phân rã Lead Time, Hub Expedition & SLA
│   ├── 05_03_partner_hub_performance# Năng lực Hub, phát hiện gian lận & tỷ lệ hủy đơn
│   ├── 05_04_driver_analytics/      # Cơ cấu Gig-Economy & Thuật toán định tuyến tài xế
│   └── 05_05_cost_and_payment/      # Unit Economics, Trợ giá cước & Rủi ro cổng thanh toán
├── powerbi/                         # File báo cáo trực quan hóa (.pbix)
├── datasets/                        # Nguồn dữ liệu nguyên bản
└── images/                          # Dashboard mock-up và sơ đồ ERD
```

---
*Dự án được xây dựng với tư duy phản biện nghiệp vụ sắc bén, kết hợp hoàn hảo giữa năng lực kỹ thuật T-SQL / Power BI và tư duy hỗ trợ ra quyết định (Decision Support Systems).*