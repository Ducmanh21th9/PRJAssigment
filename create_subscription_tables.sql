-- Subscription & Feature Access schema for Nông Sản Việt
-- Dựa trên PROJECT_ANALYSIS_AND_ROADMAP.md

-- Thêm cột subscription vào bảng Users (nếu chưa có)
IF COL_LENGTH('dbo.Users', 'SubscriptionTier') IS NULL
BEGIN
    ALTER TABLE dbo.Users
        ADD SubscriptionTier VARCHAR(20) DEFAULT 'FREE',
            SubscriptionStartDate DATETIME NULL,
            SubscriptionEndDate DATETIME NULL;
END
GO

-- Bảng lịch sử subscription
IF OBJECT_ID('dbo.Subscriptions', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Subscriptions (
        SubscriptionID INT IDENTITY PRIMARY KEY,
        UserID INT NOT NULL FOREIGN KEY REFERENCES dbo.Users(UserID),
        Tier VARCHAR(20) NOT NULL, -- FREE, BASIC, PREMIUM
        StartDate DATETIME NOT NULL,
        EndDate DATETIME NULL,
        Price DECIMAL(18,2) NOT NULL,
        Status VARCHAR(20) NOT NULL, -- ACTIVE, EXPIRED, CANCELLED
        CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
    );
END
GO

