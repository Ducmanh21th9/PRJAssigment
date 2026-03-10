# Hướng dẫn Debug và Fix trang Admin Orders

## Vấn đề
Trang `/admin/orders` không hiển thị gì (blank page)

## Nguyên nhân có thể
1. ✅ File `orders.jsp` bị mất hoặc trống → **ĐÃ FIX**: Đã tạo lại file
2. ⚠️ Bảng `Orders` chưa được tạo trong database
3. ⚠️ Project chưa được build lại sau khi tạo file mới
4. ⚠️ Server chưa được restart

## Các bước khắc phục

### Bước 1: Tạo bảng Orders trong database
1. Mở SQL Server Management Studio (SSMS)
2. Kết nối đến database của bạn
3. Mở file `create_orders_tables.sql`
4. Chạy toàn bộ script (F5)
5. Kiểm tra xem có thông báo "Hoàn tất tạo bảng Orders và OrderItems!" không

### Bước 2: Clean và Build lại project
1. Trong NetBeans, click chuột phải vào project
2. Chọn "Clean and Build"
3. Đợi build hoàn tất (xem Output window)
4. Kiểm tra không có lỗi compile

### Bước 3: Restart server
1. Trong NetBeans, stop server (nút Stop màu đỏ)
2. Start lại server (nút Run màu xanh)
3. Đợi server khởi động hoàn tất

### Bước 4: Test trang debug
1. Đăng nhập với tài khoản admin
2. Truy cập: `http://localhost:8080/NongSanViet/admin/test-orders.jsp`
3. Xem kết quả:
   - ✅ Nếu hiển thị "Test completed successfully" → Database OK
   - ❌ Nếu có lỗi → Đọc thông báo lỗi để biết vấn đề

### Bước 5: Kiểm tra trang chính
1. Truy cập: `http://localhost:8080/NongSanViet/admin/orders`
2. Nếu vẫn blank:
   - Mở Developer Tools (F12)
   - Xem tab Console có lỗi JavaScript không
   - Xem tab Network có request nào fail không
   - Kiểm tra server log trong NetBeans Output window

## Kiểm tra Database

### Kiểm tra bảng Orders có tồn tại không:
```sql
SELECT * FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_NAME = 'Orders'
```

### Kiểm tra dữ liệu trong bảng Orders:
```sql
SELECT * FROM dbo.Orders
```

### Nếu chưa có đơn hàng nào:
Trang sẽ hiển thị "Chưa có đơn hàng nào" - đây là bình thường!
Để tạo đơn hàng test:
1. Đăng xuất khỏi admin
2. Đăng nhập với tài khoản user thường
3. Thêm sản phẩm vào giỏ hàng
4. Thanh toán (checkout)
5. Quay lại trang admin orders để xem

## Debug với Console Log

File `AdminOrdersServlet.java` đã được thêm debug log:
```java
System.out.println("[AdminOrdersServlet] Starting doGet...");
System.out.println("[AdminOrdersServlet] Found " + orders.size() + " orders");
```

Kiểm tra NetBeans Output window để xem các log này.

## Các file đã được cập nhật

1. ✅ `web/admin/orders.jsp` - Tạo lại hoàn chỉnh
2. ✅ `src/java/controller/admin/AdminOrdersServlet.java` - Thêm debug logging
3. ✅ `web/admin/test-orders.jsp` - Trang test debug
4. ✅ `create_orders_tables.sql` - Script tạo bảng (đã có từ trước)

## Nếu vẫn không được

Hãy cung cấp thông tin sau:
1. Thông báo lỗi trong NetBeans Output window
2. Kết quả từ trang test-orders.jsp
3. Screenshot của trang blank
4. Kết quả query kiểm tra bảng Orders

## Liên hệ
Nếu cần hỗ trợ thêm, hãy cung cấp các thông tin trên để debug chi tiết hơn.
