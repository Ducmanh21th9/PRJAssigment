# 📊 PHÂN TÍCH PROJECT & KẾ HOẠCH PHÁT TRIỂN - NÔNG SẢN VIỆT

## 🎯 MỤC TIÊU NGHIỆP VỤ
- Website tra cứu nông sản, giá cả, xu hướng thị trường
- 2 roles: ADMIN, MEMBER
- Member có 3 gói: FREE, BASIC (499k), PREMIUM (999k)
- Phân quyền feature theo gói subscription

---

## ✅ PHẦN ĐÃ HOÀN THIỆN (KHÔNG SỬA)

### 1. Authentication & Authorization
- ✅ Login/Logout (LoginServlet, LogoutServlet)
- ✅ Register (RegisterServlet)
- ✅ AuthFilter (phân quyền ADMIN/MEMBER cơ bản)
- ✅ EncodingFilter (UTF-8)

### 2. User Management
- ✅ Model: User (userId, username, fullName, email, role, active)
- ✅ DAO: UserDAO (login, register, updateProfile, updatePassword, getAllUsers)
- ✅ Member pages: home, profile, change-password, delete-account, orders
- ✅ Admin pages: dashboard, members (list, lock/unlock)

### 3. Product Management
- ✅ Model: Product (id, name, category, price, quantityKg, harvestDate)
- ✅ DAO: ProductDAO (CRUD operations)
- ✅ Public: ProductsServlet + products.jsp (với filter theo vùng/giá/loại)
- ✅ Admin: AdminProductsServlet (CRUD interface)

### 4. Order Management
- ✅ Model: Order, OrderItem
- ✅ DAO: OrderDAO (create, getAllOrders, getOrdersByUserId, updateStatus)
- ✅ Cart: Cart, CartItem models
- ✅ Checkout flow: CartServlet, CheckoutServlet
- ✅ Admin: AdminOrdersServlet + orders.jsp
- ✅ Member: MemberOrdersServlet

### 5. Utilities
- ✅ JavaBeans: FormatUtils, ValidationUtils
- ✅ Database: DBUtil, CouponDAO
- ✅ ChatBot: ChatBotServlet (basic)

### 6. UI/UX
- ✅ Responsive design với Inter font
- ✅ Theme: #2c5f2d (green), #ffd93d (yellow)
- ✅ Font Awesome icons
- ✅ Gradient backgrounds, animations

---

## ⚠️ PHẦN ĐANG DỞ DANG (CẦN HOÀN THIỆN)

### 1. User Model - THIẾU SUBSCRIPTION
**Vấn đề:** User chỉ có role (ADMIN/MEMBER), chưa có subscription tier
**Cần thêm:**
- subscriptionTier: FREE, BASIC, PREMIUM
- subscriptionStartDate, subscriptionEndDate
- isSubscriptionActive()

### 2. AuthFilter - CHƯA CHECK SUBSCRIPTION
**Vấn đề:** Chỉ check role, chưa check subscription tier cho features
**Cần thêm:**
- SubscriptionFilter để check feature access
- Feature mapping theo tier

### 3. Database Schema - THIẾU TABLES
**Cần tạo:**
- Subscriptions table
- PriceHistory table (cho xu hướng giá)
- Watchlist table
- Alerts table
- Blog/Articles table

---

## ❌ PHẦN THIẾU HOÀN TOÀN (CẦN XÂY MỚI)

### Priority 1: SUBSCRIPTION SYSTEM ⭐⭐⭐
**Chưa có gì cả, cần:**
1. Model: Subscription
2. DAO: SubscriptionDAO
3. Servlet: SubscriptionServlet (upgrade, cancel)
4. Filter: SubscriptionFilter (check feature access)
5. Pages: subscription-plans.jsp, upgrade.jsp
6. Payment integration (VNPay/Momo - mock first)

### Priority 2: FEATURE ACCESS CONTROL ⭐⭐⭐
**Chưa có, cần:**
1. Enum: FeatureType (PRICE_HISTORY, WATCHLIST, ALERTS, TRENDS, REPORTS)
2. Service: FeatureAccessService
3. Annotation: @RequireSubscription(tier = "BASIC")
4. JSP tags: <c:if test="${hasFeature('WATCHLIST')}">

### Priority 3: WATCHLIST & ALERTS ⭐⭐
**Chưa có, cần:**
1. Model: Watchlist, WatchlistItem, Alert
2. DAO: WatchlistDAO, AlertDAO
3. Servlet: WatchlistServlet, AlertServlet
4. Pages: watchlist.jsp, alerts.jsp
5. Background job: AlertChecker (check price changes)

### Priority 4: PRICE TRENDS & PREDICTION ⭐⭐
**Chưa có, cần:**
1. Model: PriceHistory
2. DAO: PriceHistoryDAO
3. Service: TrendAnalysisService (simple moving average)
4. Servlet: TrendsServlet
5. Pages: trends.jsp (với charts)
6. Chart library: Chart.js

### Priority 5: ENHANCED MEMBER DASHBOARD ⭐
**Có cơ bản, cần thêm:**
1. Watchlist widget
2. Recent alerts widget
3. Price trends widget
4. Subscription status widget

### Priority 6: ENHANCED ADMIN DASHBOARD ⭐
**Có cơ bản, cần thêm:**
1. Subscription revenue stats
2. Active subscriptions by tier
3. Price update interface
4. Alert management

### Priority 7: BLOG & SEO
**Chưa có, cần:**
1. Model: Article, Category, Tag
2. DAO: ArticleDAO
3. Servlet: BlogServlet, ArticleServlet
4. Pages: blog.jsp, article-detail.jsp
5. Admin: article management
6. SEO: meta tags, sitemap.xml

### Priority 8: ADVANCED REPORTS
**Chưa có, cần:**
1. Service: ReportService
2. Servlet: ReportsServlet
3. Pages: reports.jsp
4. Export: PDF, Excel
5. Charts: revenue, subscriptions, products

---

## 📋 KẾ HOẠCH TRIỂN KHAI (THEO THỨ TỰ)

### PHASE 1: SUBSCRIPTION FOUNDATION (Ưu tiên cao nhất)
**Mục tiêu:** Có hệ thống subscription cơ bản hoạt động

#### Step 1.1: Database Schema
```sql
-- Thêm vào Users table
ALTER TABLE Users ADD SubscriptionTier VARCHAR(20) DEFAULT 'FREE'
ALTER TABLE Users ADD SubscriptionStartDate DATETIME NULL
ALTER TABLE Users ADD SubscriptionEndDate DATETIME NULL

-- Tạo Subscriptions table (lịch sử)
CREATE TABLE Subscriptions (
    SubscriptionID INT IDENTITY PRIMARY KEY,
    UserID INT FOREIGN KEY REFERENCES Users(UserID),
    Tier VARCHAR(20), -- FREE, BASIC, PREMIUM
    StartDate DATETIME,
    EndDate DATETIME,
    Price DECIMAL(18,2),
    Status VARCHAR(20), -- ACTIVE, EXPIRED, CANCELLED
    CreatedAt DATETIME DEFAULT GETDATE()
)

-- Tạo FeatureAccess table
CREATE TABLE FeatureAccess (
    FeatureID INT IDENTITY PRIMARY KEY,
    FeatureName VARCHAR(50) UNIQUE,
    RequiredTier VARCHAR(20), -- FREE, BASIC, PREMIUM
    Description NVARCHAR(200)
)
```

#### Step 1.2: Update User Model
- Thêm subscriptionTier, subscriptionStartDate, subscriptionEndDate
- Thêm helper methods: isSubscriptionActive(), canAccessFeature()

#### Step 1.3: Create Subscription Models & DAOs
- Model: Subscription
- DAO: SubscriptionDAO (create, getByUserId, upgrade, cancel)

#### Step 1.4: Create SubscriptionFilter
- Check feature access trước khi vào protected pages
- Redirect to upgrade page nếu không đủ quyền

#### Step 1.5: Create Subscription Pages
- subscription-plans.jsp (hiển thị 3 gói)
- upgrade.jsp (form upgrade)
- subscription-success.jsp

---

### PHASE 2: WATCHLIST & ALERTS
**Mục tiêu:** Member có thể theo dõi sản phẩm và nhận cảnh báo

#### Step 2.1: Database Schema
```sql
CREATE TABLE Watchlist (
    WatchlistID INT IDENTITY PRIMARY KEY,
    UserID INT FOREIGN KEY REFERENCES Users(UserID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    AddedAt DATETIME DEFAULT GETDATE()
)

CREATE TABLE Alerts (
    AlertID INT IDENTITY PRIMARY KEY,
    UserID INT FOREIGN KEY REFERENCES Users(UserID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    AlertType VARCHAR(20), -- PRICE_DROP, PRICE_RISE, STOCK_LOW
    Threshold DECIMAL(18,2),
    IsActive BIT DEFAULT 1,
    CreatedAt DATETIME DEFAULT GETDATE()
)

CREATE TABLE AlertHistory (
    HistoryID INT IDENTITY PRIMARY KEY,
    AlertID INT FOREIGN KEY REFERENCES Alerts(AlertID),
    TriggeredAt DATETIME DEFAULT GETDATE(),
    OldValue DECIMAL(18,2),
    NewValue DECIMAL(18,2),
    IsRead BIT DEFAULT 0
)
```

#### Step 2.2: Create Models & DAOs
- Model: Watchlist, WatchlistItem, Alert, AlertHistory
- DAO: WatchlistDAO, AlertDAO

#### Step 2.3: Create Servlets & Pages
- WatchlistServlet (add, remove, list)
- AlertServlet (create, update, delete, list)
- watchlist.jsp, alerts.jsp

#### Step 2.4: Background Alert Checker
- Scheduled task check price changes
- Trigger alerts when conditions met
- Store in AlertHistory

---

### PHASE 3: PRICE TRENDS & PREDICTION
**Mục tiêu:** Hiển thị xu hướng giá và dự đoán đơn giản

#### Step 3.1: Database Schema
```sql
CREATE TABLE PriceHistory (
    HistoryID INT IDENTITY PRIMARY KEY,
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Price DECIMAL(18,2),
    RecordedAt DATETIME DEFAULT GETDATE()
)

-- Index for performance
CREATE INDEX IX_PriceHistory_ProductID_Date 
ON PriceHistory(ProductID, RecordedAt DESC)
```

#### Step 3.2: Price History Tracking
- Scheduled job: record prices daily
- Trigger: update PriceHistory when product price changes

#### Step 3.3: Trend Analysis Service
- Calculate moving averages (7-day, 30-day)
- Detect trends (rising, falling, stable)
- Simple prediction (linear regression)

#### Step 3.4: Trends Pages
- trends.jsp (list products with trends)
- product-trend-detail.jsp (chart + analysis)
- Use Chart.js for visualization

---

### PHASE 4: ENHANCED DASHBOARDS
**Mục tiêu:** Dashboard phong phú hơn với widgets

#### Step 4.1: Member Dashboard Enhancements
- Watchlist widget (top 5 products)
- Recent alerts widget
- Price trends widget (trending up/down)
- Subscription status card

#### Step 4.2: Admin Dashboard Enhancements
- Subscription revenue chart
- Active subscriptions by tier (pie chart)
- Price update interface
- Alert statistics

---

### PHASE 5: BLOG & SEO
**Mục tiêu:** Content marketing và SEO

#### Step 5.1: Database Schema
```sql
CREATE TABLE Articles (
    ArticleID INT IDENTITY PRIMARY KEY,
    Title NVARCHAR(200),
    Slug VARCHAR(200) UNIQUE,
    Content NVARCHAR(MAX),
    Excerpt NVARCHAR(500),
    FeaturedImage VARCHAR(500),
    AuthorID INT FOREIGN KEY REFERENCES Users(UserID),
    Status VARCHAR(20), -- DRAFT, PUBLISHED
    PublishedAt DATETIME,
    CreatedAt DATETIME DEFAULT GETDATE()
)

CREATE TABLE ArticleCategories (
    CategoryID INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100),
    Slug VARCHAR(100) UNIQUE
)

CREATE TABLE ArticleTags (
    TagID INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(50)
)
```

#### Step 5.2: Blog System
- Models & DAOs
- BlogServlet, ArticleServlet
- blog.jsp, article-detail.jsp
- Admin: article CRUD

#### Step 5.3: SEO Optimization
- Meta tags (title, description, keywords)
- Open Graph tags
- Sitemap.xml generator
- Robots.txt

---

### PHASE 6: ADVANCED REPORTS
**Mục tiêu:** Báo cáo chi tiết cho admin

#### Step 6.1: Report Service
- Revenue reports
- Subscription reports
- Product performance reports
- User activity reports

#### Step 6.2: Export Functionality
- PDF export (iText library)
- Excel export (Apache POI)

---

## 🎨 FEATURE ACCESS MATRIX

| Feature | FREE | BASIC (499k) | PREMIUM (999k) |
|---------|------|--------------|----------------|
| Xem sản phẩm | ✅ | ✅ | ✅ |
| Mua hàng | ✅ | ✅ | ✅ |
| Xem giá hiện tại | ✅ | ✅ | ✅ |
| Lịch sử giá (7 ngày) | ❌ | ✅ | ✅ |
| Lịch sử giá (30 ngày) | ❌ | ❌ | ✅ |
| Watchlist (5 sản phẩm) | ❌ | ✅ | ✅ |
| Watchlist (unlimited) | ❌ | ❌ | ✅ |
| Cảnh báo giá | ❌ | ✅ | ✅ |
| Xu hướng cơ bản | ❌ | ✅ | ✅ |
| Dự đoán xu hướng | ❌ | ❌ | ✅ |
| Báo cáo xuất Excel | ❌ | ❌ | ✅ |
| API access | ❌ | ❌ | ✅ |

---

## 📁 CẤU TRÚC FILE MỚI CẦN TẠO

```
src/java/
├── model/
│   ├── Subscription.java ⭐ NEW
│   ├── Watchlist.java ⭐ NEW
│   ├── WatchlistItem.java ⭐ NEW
│   ├── Alert.java ⭐ NEW
│   ├── AlertHistory.java ⭐ NEW
│   ├── PriceHistory.java ⭐ NEW
│   ├── Article.java ⭐ NEW
│   └── FeatureAccess.java ⭐ NEW
├── dao/
│   ├── SubscriptionDAO.java ⭐ NEW
│   ├── WatchlistDAO.java ⭐ NEW
│   ├── AlertDAO.java ⭐ NEW
│   ├── PriceHistoryDAO.java ⭐ NEW
│   └── ArticleDAO.java ⭐ NEW
├── service/
│   ├── FeatureAccessService.java ⭐ NEW
│   ├── TrendAnalysisService.java ⭐ NEW
│   ├── AlertCheckerService.java ⭐ NEW
│   └── ReportService.java ⭐ NEW
├── filter/
│   └── SubscriptionFilter.java ⭐ NEW
├── controller/
│   ├── SubscriptionServlet.java ⭐ NEW
│   ├── WatchlistServlet.java ⭐ NEW
│   ├── AlertServlet.java ⭐ NEW
│   ├── TrendsServlet.java ⭐ NEW
│   ├── BlogServlet.java ⭐ NEW
│   └── ReportsServlet.java ⭐ NEW
└── enums/
    ├── SubscriptionTier.java ⭐ NEW
    ├── FeatureType.java ⭐ NEW
    └── AlertType.java ⭐ NEW

web/
├── subscription/
│   ├── plans.jsp ⭐ NEW
│   ├── upgrade.jsp ⭐ NEW
│   └── success.jsp ⭐ NEW
├── member/
│   ├── watchlist.jsp ⭐ NEW
│   ├── alerts.jsp ⭐ NEW
│   ├── trends.jsp ⭐ NEW
│   └── reports.jsp ⭐ NEW
├── blog/
│   ├── index.jsp ⭐ NEW
│   └── article.jsp ⭐ NEW
└── admin/
    ├── subscriptions.jsp ⭐ NEW
    ├── price-history.jsp ⭐ NEW
    └── articles.jsp ⭐ NEW
```

---

## 🚀 BƯỚC TIẾP THEO

### Immediate Actions (Bắt đầu ngay):
1. ✅ Tạo file phân tích này
2. ⏭️ Tạo SQL script cho subscription tables
3. ⏭️ Update User model với subscription fields
4. ⏭️ Tạo Subscription model & DAO
5. ⏭️ Tạo subscription plans page

### Quy tắc thực hiện:
- ✅ Không sửa code đã hoàn thiện
- ✅ Tái sử dụng components có sẵn
- ✅ Giữ naming convention nhất quán
- ✅ Code có comment rõ ràng
- ✅ Test từng phase trước khi sang phase tiếp

---

**Prepared by:** Senior Full-Stack Developer  
**Date:** 2024  
**Status:** Ready for Phase 1 Implementation
