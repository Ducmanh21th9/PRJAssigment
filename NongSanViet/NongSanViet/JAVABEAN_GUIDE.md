# 🫘 HƯỚNG DẪN SỬ DỤNG JAVABEAN - NÔNG SẢN VIỆT

## 📋 Mục lục
1. [JavaBean là gì?](#javabean-là-gì)
2. [Cấu trúc JavaBean](#cấu-trúc-javabean)
3. [Model Beans](#model-beans)
4. [Utility Beans](#utility-beans)
5. [Sử dụng trong JSP](#sử-dụng-trong-jsp)
6. [Sử dụng trong Servlet](#sử-dụng-trong-servlet)
7. [Best Practices](#best-practices)

---

## JavaBean là gì?

JavaBean là một Java class tuân theo các quy ước:
- ✅ Implements `Serializable`
- ✅ Có constructor không tham số (no-argument constructor)
- ✅ Các thuộc tính private với public getters/setters
- ✅ Tuân theo naming convention: `getXxx()`, `setXxx()`, `isXxx()` cho boolean

### Lợi ích của JavaBean:
- Tái sử dụng code
- Dễ bảo trì
- Tích hợp tốt với JSP và EL (Expression Language)
- Tách biệt logic và presentation

---

## Cấu trúc JavaBean

### Template cơ bản:
```java
package model;

import java.io.Serializable;

public class MyBean implements Serializable {
    private static final long serialVersionUID = 1L;
    
    // Private fields
    private String name;
    private int age;
    
    // No-argument constructor
    public MyBean() {}
    
    // Getters and Setters
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public int getAge() {
        return age;
    }
    
    public void setAge(int age) {
        this.age = age;
    }
    
    // Helper methods (computed properties)
    public String getDisplayName() {
        return name + " (" + age + " tuổi)";
    }
}
```

---

## Model Beans

### 1. User Bean (`model.User`)
**Mô tả:** Quản lý thông tin tài khoản người dùng

**Properties:**
- `userId` (int) - ID người dùng
- `username` (String) - Tên đăng nhập
- `fullName` (String) - Họ tên đầy đủ
- `email` (String) - Email
- `role` (String) - Vai trò (ADMIN/MEMBER)
- `active` (boolean) - Trạng thái hoạt động

**Usage:**
```jsp
<jsp:useBean id="user" class="model.User" scope="session"/>
<p>Xin chào, ${user.fullName}!</p>
<p>Email: ${user.email}</p>
```

---

### 2. Product Bean (`model.Product`)
**Mô tả:** Quản lý thông tin sản phẩm nông sản

**Properties:**
- `id` (int) - ID sản phẩm
- `name` (String) - Tên sản phẩm
- `category` (String) - Danh mục
- `description` (String) - Mô tả
- `price` (double) - Giá (VNĐ/kg)
- `quantityKg` (double) - Tồn kho (kg)
- `harvestDate` (LocalDate) - Ngày thu hoạch
- `imageUrl` (String) - URL hình ảnh

**Helper Methods:**
- `getFormattedPricePerKg()` - Giá định dạng: "150,000 ₫/kg"
- `getFormattedQuantityKg()` - Số lượng: "2.5 kg"
- `getFormattedHarvestDate()` - Ngày: "15/03/2024"

**Usage:**
```jsp
<c:forEach var="product" items="${products}">
    <div class="product-card">
        <h3>${product.name}</h3>
        <p>${product.formattedPricePerKg}</p>
        <p>Còn lại: ${product.formattedQuantityKg}</p>
        <p>Thu hoạch: ${product.formattedHarvestDate}</p>
    </div>
</c:forEach>
```

---

### 3. Order Bean (`model.Order`)
**Mô tả:** Quản lý thông tin đơn hàng

**Properties:**
- `orderId` (int) - Mã đơn hàng
- `userId` (Integer) - ID người dùng (null nếu khách vãng lai)
- `customerName` (String) - Tên khách hàng
- `phone` (String) - Số điện thoại
- `address` (String) - Địa chỉ giao hàng
- `shippingMethod` (String) - DELIVERY/PICKUP
- `paymentMethod` (String) - COD/BANK/MOMO/ZALOPAY/CARD
- `subtotal` (double) - Tổng tiền hàng
- `discountAmount` (double) - Giảm giá
- `shippingFee` (double) - Phí vận chuyển
- `total` (double) - Tổng thanh toán
- `status` (String) - PENDING/PROCESSING/COMPLETED/CANCELLED
- `orderItems` (List<OrderItem>) - Chi tiết đơn hàng

**Helper Methods:**
- `getFormattedTotal()` - "150,000đ"
- `getStatusLabel()` - "Chờ xử lý"
- `getStatusColor()` - "#f39c12"
- `getShippingMethodLabel()` - "Giao hàng tận nơi"
- `getPaymentMethodLabel()` - "Thanh toán khi nhận hàng"
- `isDelivery()` - true/false
- `getItemCount()` - Số lượng sản phẩm

**Usage:**
```jsp
<div class="order-card">
    <h3>Đơn hàng #${order.orderId}</h3>
    <p>Khách hàng: ${order.customerName}</p>
    <p>Tổng tiền: ${order.formattedTotal}</p>
    <span class="badge" style="background: ${order.statusColor}">
        ${order.statusLabel}
    </span>
</div>
```

---

### 4. OrderItem Bean (`model.OrderItem`)
**Mô tả:** Chi tiết sản phẩm trong đơn hàng

**Properties:**
- `orderItemId` (int) - ID chi tiết
- `orderId` (int) - Mã đơn hàng
- `productId` (int) - Mã sản phẩm
- `productName` (String) - Tên sản phẩm
- `unitPrice` (double) - Đơn giá
- `quantityKg` (double) - Số lượng
- `lineTotal` (double) - Thành tiền

**Helper Methods:**
- `getFormattedUnitPrice()` - "150,000đ"
- `getFormattedQuantityKg()` - "2.5 kg"
- `getFormattedLineTotal()` - "375,000đ"

---

### 5. Cart & CartItem Beans
**Mô tả:** Quản lý giỏ hàng

**Cart Methods:**
- `getItems()` - Danh sách sản phẩm
- `getTotalKg()` - Tổng khối lượng
- `getSubtotal()` - Tổng tiền
- `isEmpty()` - Kiểm tra giỏ trống

**Usage:**
```jsp
<c:if test="${not cart.isEmpty()}">
    <p>Tổng: ${cart.subtotal}đ</p>
    <p>Khối lượng: ${cart.totalKg} kg</p>
</c:if>
```

---

## Utility Beans

### 1. FormatUtils Bean (`bean.FormatUtils`)
**Mô tả:** Utility cho formatting dữ liệu

**Methods:**
- `formatCurrency(double)` - Format tiền: "150,000đ"
- `formatKg(double)` - Format kg: "2.5 kg"
- `formatNumber(double)` - Format số: "1,234,567.89"
- `formatDate(LocalDate)` - Format ngày: "15/03/2024"
- `formatDateTime(LocalDateTime)` - Format ngày giờ: "15/03/2024 14:30"
- `truncate(String, int)` - Rút gọn text
- `capitalize(String)` - Viết hoa chữ đầu
- `isEmpty(String)` - Kiểm tra chuỗi rỗng
- `isNotEmpty(String)` - Kiểm tra chuỗi không rỗng

**Usage:**
```jsp
<jsp:useBean id="fmt" class="bean.FormatUtils" scope="page"/>

<p>Giá: ${fmt.formatCurrency(150000)}</p>
<p>Khối lượng: ${fmt.formatKg(2.5)}</p>
<p>Mô tả: ${fmt.truncate(product.description, 100)}</p>
```

---

### 2. ValidationUtils Bean (`bean.ValidationUtils`)
**Mô tả:** Utility cho validation

**Methods:**
- `isValidEmail(String)` - Validate email
- `isValidPhone(String)` - Validate số điện thoại VN
- `isValidUsername(String)` - Validate username (3-20 ký tự)
- `isStrongPassword(String)` - Kiểm tra mật khẩu mạnh
- `isEmpty(String)` - Kiểm tra rỗng
- `isPositive(double)` - Kiểm tra số dương
- `isInRange(double, min, max)` - Kiểm tra trong khoảng
- `validateRequired(String, String)` - Validate bắt buộc
- `validateEmail(String)` - Validate email với message
- `validatePhone(String)` - Validate phone với message

**Usage:**
```jsp
<jsp:useBean id="validator" class="bean.ValidationUtils" scope="page"/>

<c:if test="${not validator.isValidEmail(email)}">
    <p class="error">Email không hợp lệ!</p>
</c:if>

<c:if test="${validator.isStrongPassword(password)}">
    <span class="badge badge-success">Mật khẩu mạnh</span>
</c:if>
```

---

## Sử dụng trong JSP

### 1. Khai báo Bean
```jsp
<!-- Scope: page (default), request, session, application -->
<jsp:useBean id="formatUtils" class="bean.FormatUtils" scope="page"/>
<jsp:useBean id="user" class="model.User" scope="session"/>
```

### 2. Set Properties
```jsp
<!-- Set single property -->
<jsp:setProperty name="user" property="fullName" value="Nguyễn Văn A"/>

<!-- Set all properties from request parameters -->
<jsp:setProperty name="user" property="*"/>

<!-- Set specific property from request parameter -->
<jsp:setProperty name="user" property="email" param="userEmail"/>
```

### 3. Get Properties với EL
```jsp
<!-- Simple property -->
${user.fullName}

<!-- Nested property -->
${order.orderItems[0].productName}

<!-- Method call -->
${product.formattedPricePerKg}

<!-- With JSTL -->
<c:if test="${user.role == 'ADMIN'}">
    <a href="/admin/dashboard">Admin Panel</a>
</c:if>
```

### 4. Loop với JSTL
```jsp
<c:forEach var="product" items="${products}">
    <div class="product">
        <h3>${product.name}</h3>
        <p>${product.formattedPricePerKg}</p>
    </div>
</c:forEach>
```

---

## Sử dụng trong Servlet

### 1. Tạo Bean và set vào request/session
```java
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) {
    // Tạo bean
    Product product = new Product();
    product.setName("Gạo ST25");
    product.setPrice(150000);
    
    // Set vào request
    req.setAttribute("product", product);
    
    // Set vào session
    req.getSession().setAttribute("user", user);
    
    // Forward to JSP
    req.getRequestDispatcher("/product-detail.jsp").forward(req, resp);
}
```

### 2. Sử dụng Utility Beans
```java
// Format trong servlet
FormatUtils formatUtils = new FormatUtils();
String formattedPrice = formatUtils.formatCurrency(150000);

// Validation trong servlet
ValidationUtils validator = new ValidationUtils();
if (!validator.isValidEmail(email)) {
    errors.add("Email không hợp lệ");
}
```

### 3. Populate Bean từ Request
```java
// Manual
Product product = new Product();
product.setName(req.getParameter("name"));
product.setPrice(Double.parseDouble(req.getParameter("price")));

// Hoặc dùng BeanUtils (Apache Commons)
Product product = new Product();
BeanUtils.populate(product, req.getParameterMap());
```

---

## Best Practices

### 1. Naming Conventions
✅ **DO:**
```java
public String getName() { return name; }
public void setName(String name) { this.name = name; }
public boolean isActive() { return active; }
```

❌ **DON'T:**
```java
public String fetchName() { return name; }
public void updateName(String name) { this.name = name; }
public boolean getActive() { return active; }
```

### 2. Serialization
✅ **DO:**
```java
public class User implements Serializable {
    private static final long serialVersionUID = 1L;
    // ...
}
```

### 3. Immutability cho Utility Beans
✅ **DO:**
```java
public class FormatUtils implements Serializable {
    // No mutable state
    public String formatCurrency(double amount) {
        // Stateless method
    }
}
```

### 4. Helper Methods
✅ **DO:**
```java
// Computed properties
public String getFormattedPrice() {
    return NumberFormat.getInstance().format(price) + "đ";
}

// Business logic
public boolean isInStock() {
    return quantityKg > 0;
}
```

### 5. Scope Selection
- **page**: Chỉ dùng trong 1 JSP (utility beans)
- **request**: Dùng trong 1 request (form data)
- **session**: Dùng xuyên suốt session (user info, cart)
- **application**: Dùng cho toàn app (config, constants)

### 6. Null Safety
✅ **DO:**
```java
public String getFormattedDate() {
    if (date == null) return "";
    return date.format(formatter);
}
```

### 7. Validation trong Bean
✅ **DO:**
```java
public void setEmail(String email) {
    if (email != null && email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
        this.email = email;
    } else {
        throw new IllegalArgumentException("Invalid email");
    }
}
```

---

## Demo Page

Truy cập trang demo để xem các ví dụ thực tế:
```
http://localhost:8080/NongSanViet/javabean-demo.jsp
```

---

## Tài liệu tham khảo

- [Oracle JavaBeans Specification](https://www.oracle.com/java/technologies/javase/javabeans-spec.html)
- [JSP Standard Tag Library (JSTL)](https://jakarta.ee/specifications/tags/)
- [Expression Language (EL)](https://jakarta.ee/specifications/expression-language/)

---

**Ngày cập nhật:** 2024  
**Phiên bản:** 1.0  
**Trạng thái:** ✅ Hoàn thiện
