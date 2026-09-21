# 3. Dataset Overview & Data Lineage

## 1. Nguồn Dữ liệu & Bối cảnh Thu thập
Dự án sử dụng bộ dữ liệu thực tế **Brazilian Delivery Center Dataset** (nguồn: [Kaggle](https://www.kaggle.com/datasets/nosbielcs/brazilian-delivery-center/data)). Tập dữ liệu ghi nhận hoạt động giao nhận tập trung từ các Trung tâm Thương mại lớn tại các thành phố São Paulo, Rio de Janeiro, Curitiba và Porto Alegre trong giai đoạn **tháng 01 đến tháng 04 năm 2021** (giai đoạn bùng phát dịch Covid-19 đợt 2 tại Brazil).

Toàn bộ dữ liệu được tổ chức theo kiến trúc **Modern Data Pipeline** 2 tầng (`raw` và `clean`) trên Microsoft SQL Server để đảm bảo tính toàn vẹn tài chính và khả năng tái lập (Reproducibility).

---

## 2. Kiến trúc Luồng Dữ liệu (Data Lineage)

```text
[7 File CSV Gốc] 
       │ 
       ▼ BULK INSERT
[Schema: raw] (Bảo lưu dữ liệu nguyên bản, không sửa đổi)
       │
       ▼ T-SQL Transformation, Outlier Cleansing & Logic Checks
[Schema: clean] (Single Source of Truth - Lớp dữ liệu sạch)
       │
       ├─────────────────────────┬─────────────────────────┐
       ▼                         ▼                         ▼
[Chuyên đề SQL Phân tích]    [Power BI Star Schema]    [DSS What-if Models]
```

### Các nguyên tắc xử lý dữ liệu từ `raw` sang `clean`:
1. **Khử trùng lặp khóa nghiệp vụ (Deduplication):** Sử dụng Window Function (`ROW_NUMBER()`) loại bỏ hơn 20.000 dòng trùng lặp mã giao hàng (`delivery_order_id`) trong bảng `Deliveries`.
2. **Bảo toàn Dòng tiền & Doanh thu:** Sử dụng `ISNULL(order_delivery_cost, 0)` để xử lý hơn 7.000 dòng khuyết thiếu chi phí vận chuyển, tránh làm mất mát doanh thu khi thực hiện các phép tổng hợp (`SUM`).
3. **Chuẩn hóa Tính logic về Thời gian (Chronological Checks):**
   *   Loại bỏ các đơn hàng vi phạm thứ tự thời gian tự nhiên (thời điểm nhận đơn xảy ra trước thời điểm tạo đơn).
   *   Loại bỏ các đơn hàng hoàn tất giả tạo (trạng thái `FINISHED` nhưng không có mốc thời gian hoàn tất).
   *   Lọc bỏ các đơn hàng có thời gian giao hàng âm hoặc kéo dài bất thường (>200 phút do lỗi thiết bị GPS).
4. **Bảo tồn Bản chất Nghiệp vụ Đơn Tự Giao:** Giữ nguyên các đơn hàng có `driver_id IS NULL` vì đây là các đơn khách hàng tự đến lấy tại TTTM (Takeaway/Self-pickup) hoặc cửa hàng tự điều phối nhân viên đi giao (Merchant Delivery), không phải do lỗi thiếu dữ liệu.

---

## 3. Vòng đời Đơn hàng & Định nghĩa 8 Mốc Thời gian (Order Timestamp Lifecycle)

Mô hình Delivery Center tại Shopping Mall có chu trình vận hành độc đáo gồm 8 mốc thời gian:

```text
[Created] ──(1)──> [Accepted] ──(2)──> [Ready] ──(3)──> [Collected]
   │                                                         │
Khách đặt              Quán nhận            Bếp xong            Runner lấy về Hub
   │                                                         │
   └───────────────────(4) In Expedition (Hub Mall)──────────┘
                                 │
                            [Delivering] ──(5)──> [Delivered] ──(6)──> [Finished]
                                 │                       │                 │
                            Tài xế nhận             Khách nhận        Đóng đơn
```

*   `order_moment_created`: Thời điểm khách gửi đơn thành công.
*   `order_moment_accepted`: Thời điểm cửa hàng bấm nhận đơn. *(Lưu ý: Đối với đơn đặt trước hẹn giờ - Scheduled Orders, mốc này sẽ cách xa mốc tạo đơn, làm kéo dài thời gian chờ số học).*
*   `order_moment_ready`: Bếp hoặc gian hàng chuẩn bị xong món hàng.
*   `order_moment_collected`: Nhân viên Runner gom đơn từ gian hàng mang về Hub trung tâm trong TTTM.
*   `order_moment_in_expedition`: Đơn hàng được kiểm đếm, phân loại và đóng gói tại Hub TTTM trước khi bàn giao cho tài xế chặng cuối. *(Đây là khâu ngốn khoảng 28 phút thời gian nội bộ).*
*   `order_moment_delivering`: Tài xế nhận hàng từ Hub và bắt đầu di chuyển trên đường.
*   `order_moment_delivered`: Tài xế giao thành công tận tay khách hàng.
*   `order_moment_finished`: Hệ thống quyết toán và kết thúc giao dịch.

### Các Chỉ số Thời gian Tính sẵn (Pre-calculated Operational Metrics):
*   `order_metric_production_time`: Thời gian chế biến của cửa hàng (`accepted` → `ready`).
*   `order_metric_walking_time`: Thời gian Runner đi bộ từ cửa hàng về Hub TTTM.
*   `order_metric_expediton_speed_time`: Tốc độ xử lý đóng gói và phân bổ tài xế tại Hub.
*   `order_metric_transit_time`: Thời gian tài xế chạy xe trên đường (`delivering` → `delivered`).
*   `order_metric_cycle_time`: Tổng chu kỳ xử lý đơn hàng từ lúc nhận đến lúc hoàn tất.

---

## 4. Cấu trúc Mô hình Quan hệ (Relational & Dimensional Schema)

Hệ thống bao gồm 7 bảng cốt lõi tuân thủ nguyên lý Kimball:

### Bảng Fact (Sự kiện & Giao dịch):
*   `clean.Orders`: Bảng Fact trung tâm. **Grain:** Mỗi dòng đại diện cho 1 đơn hàng tại 1 thời điểm. Lưu trữ giá trị hàng hóa (`order_amount`), cước thu khách (`order_delivery_fee`), cước trả tài xế (`order_delivery_cost`) và toàn bộ chuỗi mốc thời gian.
*   `clean.Deliveries`: Fact vận chuyển chặng cuối. **Grain:** Mỗi dòng đại diện cho 1 lần giao vận. Lưu trữ khoảng cách di chuyển (`delivery_distance_meters`), tài xế phụ trách và trạng thái giao.
*   `clean.Payments`: Fact giao dịch tài chính. **Grain:** Mỗi dòng đại diện cho 1 lượt thanh toán (1 đơn hàng có thể thanh toán kết hợp nhiều hình thức). Lưu trữ phương thức (`payment_method`), số tiền (`payment_amount`) và trạng thái (`payment_status`).

### Bảng Dimension (Bối cảnh & Thuộc tính):
*   `clean.Stores`: Danh mục cửa hàng đối tác (Tên quán, phân khúc `FOOD` / `GOOD`, tọa độ địa lý, giá gói dịch vụ).
*   `clean.Hubs`: Danh mục Trung tâm vận hành tại các TTTM (Tên TTTM, thành phố, bang, tọa độ GPS).
*   `clean.Drivers`: Danh mục tài xế (Loại phương tiện `MOTOBOY` / `BIKER`, hình thức hợp tác `FREELANCE` / `LOGISTIC OPERATOR`).
*   `clean.Channels`: Danh mục kênh bán hàng (Loại kênh `MARKETPLACE` / `OWN CHANNEL`).