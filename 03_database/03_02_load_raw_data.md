# 02 - Nạp dữ liệu thô (Import Flat Files to SQL Server)

##  Mục tiêu (Objective)
Tài liệu này hướng dẫn quy trình nạp dữ liệu nguyên bản từ các file CSV phẳng (Flat files) vào trực tiếp schema `raw` của cơ sở dữ liệu `DeliveryCenter`. 

Quá trình này tuân thủ nguyên tắc bảo toàn dữ liệu: Dữ liệu được đưa vào kho ở trạng thái nguyên thủy nhất, chưa qua bất kỳ bước chuẩn hóa nào, nhằm phục vụ cho việc đối soát và làm sạch ở schema `clean` sau này[cite: 1].

---

##  Phương pháp 1: Sử dụng Giao diện SSMS (Khuyên dùng cho Initial Load)
Việc sử dụng tính năng **Import Flat File Wizard** của SQL Server Management Studio (SSMS) giúp bạn dễ dàng mapping các cột và tự động nhận diện kiểu dữ liệu mà không cần viết code.

### Các bước thực hiện:
1. **Kết nối và chọn Database:** Mở SSMS, mở rộng thư mục *Databases*.
2. **Khởi động Wizard:** Click chuột phải vào database `DeliveryCenter`, chọn **Tasks** ➔ **Import Flat File...**
3. **Chỉ định nguồn file (Specify Input File):** 
   * Bấm **Browse** và chọn file CSV cần nạp (ví dụ: `orders.csv`).
   * Ở mục *New table name*, nhập tên bảng tương ứng (ví dụ: `orders`).
   * ** Quan trọng:** Ở mục *Table schema*, đổi từ `dbo` sang `raw` để đảm bảo dữ liệu vào đúng lớp thiết kế[cite: 1].
4. **Xem trước dữ liệu (Preview Data):** Kiểm tra xem các cột có bị lệch định dạng hay lỗi font tiếng Việt không.
5. **Chỉnh sửa cấu trúc cột (Modify Columns):** 
   * Đảm bảo các cột ID được thiết lập là `Primary Key` (nếu có).
   * Điều chỉnh kiểu dữ liệu (Data Type) cho phù hợp: Cột chuỗi dài chọn `NVARCHAR(MAX)`, cột số chọn `INT` hoặc `FLOAT`, ngày tháng chọn `DATETIME`.
   * Cho phép `Allow Nulls` đối với các cột có khả năng bị trống dữ liệu.
6. **Hoàn tất (Summary & Finish):** Nhấn **Finish** để hệ thống tiến hành nạp dữ liệu. Lặp lại quá trình này cho các file tiếp theo (stores, hubs, channels, drivers, deliveries, payments).

---

##  Phương pháp 2: Sử dụng T-SQL (Dành cho tự động hóa)
Nếu bạn muốn lưu lại script để chạy đồng loạt cho các lần sau, hãy sử dụng lệnh `BULK INSERT`. 

*Lưu ý: Đường dẫn file CSV phải là đường dẫn tuyệt đối (Absolute Path) trên máy tính hoặc server đang chạy SQL Server.*

```sql
USE DeliveryCenter;
GO

-- Ví dụ: Nạp dữ liệu vào bảng raw.orders
-- Yêu cầu: Phải dùng lệnh CREATE TABLE raw.orders (...) trước khi chạy lệnh này.

BULK INSERT raw.orders
FROM 'C:\Đường_dẫn_của_bạn\data\orders.csv'
WITH (
    FORMAT = 'CSV',          -- Định dạng file
    FIRSTROW = 2,            -- Bỏ qua dòng header
    FIELDTERMINATOR = ',',   -- Ký tự phân cách cột
    ROWTERMINATOR = '\n',    -- Ký tự phân cách dòng
    CODEPAGE = '65001',      -- Hỗ trợ chuẩn UTF-8
    TABLOCK                  -- Khóa bảng để tối ưu tốc độ Import
);
GO