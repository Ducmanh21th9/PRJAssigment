-- Script tạo bảng Orders và OrderItems cho hệ thống Nông Sản Việt

-- Tạo bảng Orders (Đơn hàng)
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Orders]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Orders] (
        [OrderID] INT IDENTITY(1,1) PRIMARY KEY,
        [UserID] INT NULL,  -- NULL nếu khách vãng lai
        [CustomerName] NVARCHAR(200) NOT NULL,
        [Phone] NVARCHAR(20) NOT NULL,
        [Address] NVARCHAR(500) NULL,  -- NULL nếu chọn nhận tại cửa hàng
        [PickupStore] NVARCHAR(200) NULL,  -- NULL nếu chọn giao hàng
        [ShippingMethod] NVARCHAR(50) NOT NULL,  -- DELIVERY hoặc PICKUP
        [PaymentMethod] NVARCHAR(50) NOT NULL,  -- COD, BANK, MOMO, ZALOPAY, CARD
        [CouponCode] NVARCHAR(50) NULL,
        [Subtotal] DECIMAL(18,2) NOT NULL,  -- Tổng tiền hàng
        [DiscountAmount] DECIMAL(18,2) DEFAULT 0,  -- Số tiền giảm giá
        [ShippingFee] DECIMAL(18,2) DEFAULT 0,  -- Phí vận chuyển
        [Total] DECIMAL(18,2) NOT NULL,  -- Tổng thanh toán
        [Status] NVARCHAR(50) DEFAULT 'PENDING',  -- PENDING, PROCESSING, COMPLETED, CANCELLED
        [CreatedAt] DATETIME DEFAULT GETDATE(),
        [UpdatedAt] DATETIME DEFAULT GETDATE(),
        FOREIGN KEY ([UserID]) REFERENCES [dbo].[Users]([UserID]) ON DELETE SET NULL
    );
    PRINT 'Đã tạo bảng Orders';
END
ELSE
BEGIN
    PRINT 'Bảng Orders đã tồn tại';
END
GO

-- Tạo bảng OrderItems (Chi tiết đơn hàng)
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[OrderItems]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[OrderItems] (
        [OrderItemID] INT IDENTITY(1,1) PRIMARY KEY,
        [OrderID] INT NOT NULL,
        [ProductID] INT NOT NULL,
        [ProductName] NVARCHAR(200) NOT NULL,  -- Lưu tên sản phẩm tại thời điểm đặt
        [UnitPrice] DECIMAL(18,2) NOT NULL,  -- Giá tại thời điểm đặt
        [QuantityKg] DECIMAL(10,2) NOT NULL,  -- Số lượng (kg)
        [LineTotal] DECIMAL(18,2) NOT NULL,  -- Thành tiền = UnitPrice * QuantityKg
        FOREIGN KEY ([OrderID]) REFERENCES [dbo].[Orders]([OrderID]) ON DELETE CASCADE,
        FOREIGN KEY ([ProductID]) REFERENCES [dbo].[Products]([ProductID])
    );
    PRINT 'Đã tạo bảng OrderItems';
END
ELSE
BEGIN
    PRINT 'Bảng OrderItems đã tồn tại';
END
GO

-- Tạo index để tăng hiệu suất truy vấn
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Orders_UserID')
BEGIN
    CREATE INDEX IX_Orders_UserID ON [dbo].[Orders]([UserID]);
    PRINT 'Đã tạo index IX_Orders_UserID';
END
GO

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Orders_Status')
BEGIN
    CREATE INDEX IX_Orders_Status ON [dbo].[Orders]([Status]);
    PRINT 'Đã tạo index IX_Orders_Status';
END
GO

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_OrderItems_OrderID')
BEGIN
    CREATE INDEX IX_OrderItems_OrderID ON [dbo].[OrderItems]([OrderID]);
    PRINT 'Đã tạo index IX_OrderItems_OrderID';
END
GO

-- Thêm dữ liệu mẫu (tùy chọn)
-- INSERT INTO [dbo].[Orders] (UserID, CustomerName, Phone, Address, ShippingMethod, PaymentMethod, Subtotal, Total, Status)
-- VALUES (1, N'Nguyễn Văn A', '0901234567', N'123 Đường ABC, Quận 1, TP.HCM', 'DELIVERY', 'COD', 150000, 150000, 'PENDING');

PRINT 'Hoàn tất tạo bảng Orders và OrderItems!';
GO
