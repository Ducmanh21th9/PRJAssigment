# Tính năng Đăng ký Tài khoản

## Tổng quan
Hệ thống đăng ký tài khoản đã được hoàn thiện với đầy đủ validation, UI/UX hiện đại và tự động đăng nhập sau khi đăng ký thành công.

## Các tính năng chính

### 1. Validation phía Server
- ✅ Kiểm tra đầy đủ thông tin bắt buộc
- ✅ Validate format username (chỉ chữ, số, gạch dưới, 3-20 ký tự)
- ✅ Validate format email (regex pattern)
- ✅ Kiểm tra độ dài mật khẩu (tối thiểu 6 ký tự)
- ✅ Kiểm tra mật khẩu nhập lại khớp
- ✅ Kiểm tra username/email đã tồn tại

### 2. Validation phía Client
- ✅ HTML5 validation với pattern và required
- ✅ Password strength indicator (yếu/trung bình/mạnh)
- ✅ Real-time kiểm tra mật khẩu nhập lại
- ✅ Hiển thị gợi ý format cho từng trường

### 3. User Experience
- ✅ Giữ lại dữ liệu đã nhập khi có lỗi
- ✅ Thông báo lỗi rõ ràng, dễ hiểu
- ✅ Tự động đăng nhập sau khi đăng ký thành công
- ✅ Thông báo thành công trên trang member/home hoặc login
- ✅ Responsive design cho mobile

### 4. Giao diện
- ✅ Thiết kế hiện đại với gradient background
- ✅ Form đẹp mắt với shadow và border-radius
- ✅ Icon và màu sắc phù hợp
- ✅ Animation khi hover button
- ✅ Password strength bar với màu sắc trực quan

## Cấu trúc File

### Backend
- `src/java/controller/RegisterServlet.java` - Xử lý logic đăng ký
- `src/java/dao/UserDAO.java` - Tương tác database
- `src/java/model/User.java` - Model người dùng

### Frontend
- `web/register.jsp` - Giao diện đăng ký
- `web/login.jsp` - Hiển thị thông báo thành công

## Quy tắc Validation

### Username
- Chỉ chứa: chữ cái (a-z, A-Z), số (0-9), gạch dưới (_)
- Độ dài: 3-20 ký tự
- Không được trùng với username đã tồn tại

### Email
- Format chuẩn: example@domain.com
- Không được trùng với email đã tồn tại

### Password
- Tối thiểu 6 ký tự
- Phải khớp với mật khẩu nhập lại
- Có thanh đo độ mạnh:
  - Yếu (đỏ): < 6 ký tự hoặc chỉ chữ thường
  - Trung bình (vàng): 6-10 ký tự, có chữ hoa/thường
  - Mạnh (xanh): > 10 ký tự, có chữ hoa/thường/số/ký tự đặc biệt

## Flow Đăng ký

1. User truy cập `/register`
2. Điền form với username, họ tên, email, mật khẩu
3. Submit form → Validation phía client
4. Server nhận request → Validation phía server
5. Nếu có lỗi → Hiển thị lỗi + giữ lại dữ liệu đã nhập
6. Nếu thành công:
   - Tạo tài khoản mới với role MEMBER
   - Tự động đăng nhập
   - Redirect đến `/member/home` với thông báo thành công

## Testing

### Test Cases
1. ✅ Đăng ký với thông tin hợp lệ
2. ✅ Đăng ký với username đã tồn tại
3. ✅ Đăng ký với email đã tồn tại
4. ✅ Đăng ký với username không hợp lệ (có ký tự đặc biệt)
5. ✅ Đăng ký với email không hợp lệ
6. ✅ Đăng ký với mật khẩu < 6 ký tự
7. ✅ Đăng ký với mật khẩu không khớp
8. ✅ Đăng ký với trường bỏ trống

## Cải tiến trong tương lai

- [ ] Email verification (gửi link xác thực)
- [ ] CAPTCHA để chống bot
- [ ] OAuth login (Google, Facebook)
- [ ] Password hashing (BCrypt)
- [ ] Rate limiting để chống spam
- [ ] Username suggestions khi bị trùng
- [ ] Forgot password functionality

## Lưu ý bảo mật

⚠️ **Quan trọng**: Hiện tại mật khẩu đang lưu dạng plain text trong database. Trong môi trường production, cần:
- Sử dụng BCrypt hoặc Argon2 để hash password
- Implement HTTPS
- Thêm CSRF protection
- Rate limiting cho endpoint đăng ký
