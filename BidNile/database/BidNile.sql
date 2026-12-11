CREATE DATABASE BidNile;
go
USE BidNile;
GO

CREATE SCHEMA Membership;
GO
CREATE SCHEMA Logistics;
GO
CREATE SCHEMA Catalogue;
GO
CREATE SCHEMA Sales;
GO

CREATE TABLE Membership.City (
    CityId       INT IDENTITY(1,1) NOT NULL,
    Name         NVARCHAR(60)      NOT NULL,
    CountryCode  CHAR(2)           NOT NULL,
    CONSTRAINT PK_City PRIMARY KEY (CityId),
    CONSTRAINT UQ_City_CountryCode_Name UNIQUE (CountryCode, Name),      
    CONSTRAINT CK_City_CountryCode CHECK (CountryCode IN ('EG','SA','AE'))
);
GO


CREATE TABLE Membership.Member (
    MemberId      UNIQUEIDENTIFIER NOT NULL
                  CONSTRAINT DF_Member_MemberId DEFAULT NEWSEQUENTIALID(),   -- server generates if the app didn't
    FullName      NVARCHAR(100)    NOT NULL,
    Email         VARCHAR(254)     NOT NULL,
    Mobile        VARCHAR(16)      NOT NULL,
    NationalId    VARCHAR(20)      NOT NULL,
    BirthDate     DATE             NOT NULL,
    IsVerified    BIT              NOT NULL CONSTRAINT DF_Member_IsVerified DEFAULT 0,
    RegisteredAt  DATETIME2(3)     NOT NULL CONSTRAINT DF_Member_RegisteredAt DEFAULT SYSUTCDATETIME(),
    CityId        INT              NOT NULL,
    InvitedById   UNIQUEIDENTIFIER NULL,                                     
    CONSTRAINT PK_Member PRIMARY KEY (MemberId),
    CONSTRAINT UQ_Member_Email UNIQUE (Email),                               
    CONSTRAINT UQ_Member_NationalId UNIQUE (NationalId),
    CONSTRAINT CK_Member_Email CHECK (Email LIKE '%_@_%._%'),
    CONSTRAINT CK_Member_Mobile CHECK (Mobile LIKE '+[0-9]%'),
    CONSTRAINT CK_Member_NationalId CHECK (NationalId NOT LIKE '%[^A-Za-z0-9]%'),   
    CONSTRAINT CK_Member_BirthDate CHECK (BirthDate <= DATEADD(YEAR, -18, CAST(GETDATE() AS DATE)))  
);
GO


CREATE TABLE Membership.Wallet 
(
    MemberId    UNIQUEIDENTIFIER NOT NULL,
    Balance     DECIMAL(12,2)    NOT NULL CONSTRAINT DF_Wallet_Balance DEFAULT 0
                                 CONSTRAINT CK_Wallet_Balance CHECK (Balance >= 0),          
    HeldAmount  DECIMAL(12,2)    NOT NULL CONSTRAINT DF_Wallet_HeldAmount DEFAULT 0
                                 CONSTRAINT CK_Wallet_HeldAmount CHECK (HeldAmount >= 0),    
    Currency    CHAR(3)          NOT NULL CONSTRAINT DF_Wallet_Currency DEFAULT 'EGP',
    UpdatedAt   DATETIME2(3)     NOT NULL CONSTRAINT DF_Wallet_UpdatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Wallet PRIMARY KEY (MemberId),
    CONSTRAINT CK_Wallet_HeldAmount_Balance CHECK (HeldAmount <= Balance)   
);
GO


CREATE TABLE Logistics.Warehouse (
    WarehouseId   INT IDENTITY(1,1) NOT NULL,
    Name          NVARCHAR(80)      NOT NULL,
    Capacity      INT               NOT NULL,
    CityId        INT               NOT NULL,
    Latitude      FLOAT             NOT NULL,
    Longitude     FLOAT             NOT NULL,
    ManagerId     UNIQUEIDENTIFIER  NULL,                                   
    ManagerSince  DATE              NULL,
    CONSTRAINT PK_Warehouse PRIMARY KEY (WarehouseId),
    CONSTRAINT UQ_Warehouse_Name UNIQUE (Name),
    CONSTRAINT UQ_Warehouse_ManagerId UNIQUE (ManagerId),                   
    CONSTRAINT CK_Warehouse_Capacity CHECK (Capacity > 0),
    CONSTRAINT CK_Warehouse_Latitude CHECK (Latitude BETWEEN -90 AND 90),
    CONSTRAINT CK_Warehouse_Longitude CHECK (Longitude BETWEEN -180 AND 180),
    CONSTRAINT CK_Warehouse_Manager CHECK ((ManagerId IS NULL AND ManagerSince IS NULL)
                                        OR (ManagerId IS NOT NULL AND ManagerSince IS NOT NULL))
);
GO

CREATE TABLE Logistics.Employee (
    MemberId     UNIQUEIDENTIFIER NOT NULL,
    WarehouseId  INT              NOT NULL,
    CONSTRAINT PK_Employee PRIMARY KEY (MemberId)
);
GO


CREATE TABLE Catalogue.Category (
    CategoryCode   INT           NOT NULL,                                   
    NameEn         VARCHAR(50)   NOT NULL,
    NameAr         NVARCHAR(50)  NULL,
    CommissionPct  DECIMAL(4,2)  NOT NULL,
    ParentCode     INT           NULL,                                       
    CONSTRAINT PK_Category PRIMARY KEY (CategoryCode),
    CONSTRAINT UQ_Category_NameEn UNIQUE (NameEn),
    CONSTRAINT CK_Category_CommissionPct CHECK (CommissionPct BETWEEN 0 AND 30)
);
GO

CREATE TABLE Catalogue.Item (
    ItemId          INT IDENTITY(1,1) NOT NULL,
    Title           NVARCHAR(150)     NOT NULL,
    Description     NVARCHAR(MAX)     NULL,
    ConditionScore  TINYINT           NOT NULL,
    Specs           NVARCHAR(MAX)     NOT NULL,   
    ListedAt        DATETIME2(3)      NOT NULL CONSTRAINT DF_Item_ListedAt DEFAULT SYSUTCDATETIME(),
    SellerId        UNIQUEIDENTIFIER  NOT NULL,
    InspectorId     UNIQUEIDENTIFIER  NULL,
    CategoryCode    INT               NOT NULL,
    WarehouseId     INT               NULL,
    CONSTRAINT PK_Item PRIMARY KEY (ItemId),
    CONSTRAINT CK_Item_ConditionScore CHECK (ConditionScore BETWEEN 1 AND 10),
    CONSTRAINT CK_Item_Specs CHECK (ISJSON(Specs) = 1),
    CONSTRAINT CK_Item_Inspector CHECK (InspectorId IS NULL OR InspectorId <> SellerId)
);
GO


CREATE TABLE Catalogue.ItemPhoto (
    ItemId    INT          NOT NULL,
    Position  TINYINT      NOT NULL,
    Url       VARCHAR(500) NOT NULL,
    IsMain    BIT          NOT NULL CONSTRAINT DF_ItemPhoto_IsMain DEFAULT 0,
    CONSTRAINT PK_ItemPhoto PRIMARY KEY (ItemId, Position),                  -- composite PK
    CONSTRAINT CK_ItemPhoto_Position CHECK (Position BETWEEN 1 AND 20)
);
GO

CREATE TABLE Sales.Auction (
    AuctionId     INT IDENTITY(1,1) NOT NULL,
    ItemId        INT               NOT NULL,
    StartPrice    DECIMAL(12,2)     NOT NULL,
    ReservePrice  DECIMAL(12,2)     NULL,
    BidIncrement  DECIMAL(12,2)     NOT NULL CONSTRAINT DF_Auction_BidIncrement DEFAULT 50.00,
    StartAt       DATETIMEOFFSET    NOT NULL,
    EndAt         DATETIMEOFFSET    NOT NULL,
    Status        VARCHAR(15)       NOT NULL CONSTRAINT DF_Auction_Status DEFAULT 'Draft',
    CONSTRAINT PK_Auction PRIMARY KEY (AuctionId),
    CONSTRAINT CK_Auction_StartPrice CHECK (StartPrice > 0),
    CONSTRAINT CK_Auction_ReservePrice CHECK (ReservePrice >= StartPrice),   
    CONSTRAINT CK_Auction_BidIncrement CHECK (BidIncrement > 0),
    CONSTRAINT CK_Auction_EndAt CHECK (EndAt > StartAt),
    CONSTRAINT CK_Auction_Status CHECK (Status IN ('Draft','Live','Ended','Cancelled'))
);
GO

CREATE TABLE Sales.Bid (
    BidId       BIGINT IDENTITY(1,1) NOT NULL,
    AuctionId   INT                  NOT NULL,
    MemberId    UNIQUEIDENTIFIER     NOT NULL,
    Amount      DECIMAL(12,2)        NOT NULL,
    PlacedAt    DATETIME2(3)         NOT NULL CONSTRAINT DF_Bid_PlacedAt DEFAULT SYSUTCDATETIME(),
    IpAddress   VARCHAR(45)          NOT NULL,
    CONSTRAINT PK_Bid PRIMARY KEY (BidId),
    CONSTRAINT UQ_Bid_AuctionId_Amount UNIQUE (AuctionId, Amount),           -- same amount twice in one auction = error
    CONSTRAINT CK_Bid_Amount CHECK (Amount > 0)
);
GO

CREATE TABLE Sales.AuctionFollow (
    MemberId    UNIQUEIDENTIFIER NOT NULL,
    AuctionId   INT              NOT NULL,
    FollowedAt  DATETIME2(3)     NOT NULL CONSTRAINT DF_AuctionFollow_FollowedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_AuctionFollow PRIMARY KEY (MemberId, AuctionId)
);
GO



 --TASK 3 
 --3.1
ALTER TABLE Membership.Member    ADD CONSTRAINT FK_Member_City           FOREIGN KEY (CityId)       REFERENCES Membership.City(CityId)          ON DELETE NO ACTION;
ALTER TABLE Membership.Member    ADD CONSTRAINT FK_Member_Member         FOREIGN KEY (InvitedById)  REFERENCES Membership.Member(MemberId)      ON DELETE NO ACTION;
ALTER TABLE Membership.Wallet    ADD CONSTRAINT FK_Wallet_Member         FOREIGN KEY (MemberId)     REFERENCES Membership.Member(MemberId)      ON DELETE NO ACTION;
ALTER TABLE Logistics.Warehouse  ADD CONSTRAINT FK_Warehouse_City        FOREIGN KEY (CityId)       REFERENCES Membership.City(CityId)          ON DELETE NO ACTION;
ALTER TABLE Logistics.Warehouse  ADD CONSTRAINT FK_Warehouse_Employee    FOREIGN KEY (ManagerId)    REFERENCES Logistics.Employee(MemberId)     ON DELETE NO ACTION;
ALTER TABLE Logistics.Employee   ADD CONSTRAINT FK_Employee_Member       FOREIGN KEY (MemberId)     REFERENCES Membership.Member(MemberId)      ON DELETE NO ACTION;
ALTER TABLE Logistics.Employee   ADD CONSTRAINT FK_Employee_Warehouse    FOREIGN KEY (WarehouseId)  REFERENCES Logistics.Warehouse(WarehouseId) ON DELETE NO ACTION;
ALTER TABLE Catalogue.Category   ADD CONSTRAINT FK_Category_Category     FOREIGN KEY (ParentCode)   REFERENCES Catalogue.Category(CategoryCode) ON DELETE NO ACTION;
ALTER TABLE Catalogue.Item       ADD CONSTRAINT FK_Item_MemberSeller     FOREIGN KEY (SellerId)     REFERENCES Membership.Member(MemberId)      ON DELETE NO ACTION;
ALTER TABLE Catalogue.Item       ADD CONSTRAINT FK_Item_MemberInspector  FOREIGN KEY (InspectorId)  REFERENCES Membership.Member(MemberId)      ON DELETE NO ACTION;
ALTER TABLE Catalogue.Item       ADD CONSTRAINT FK_Item_Category         FOREIGN KEY (CategoryCode) REFERENCES Catalogue.Category(CategoryCode) ON DELETE NO ACTION;
ALTER TABLE Catalogue.Item       ADD CONSTRAINT FK_Item_Warehouse        FOREIGN KEY (WarehouseId)  REFERENCES Logistics.Warehouse(WarehouseId) ON DELETE NO ACTION;
ALTER TABLE Catalogue.ItemPhoto  ADD CONSTRAINT FK_ItemPhoto_Item        FOREIGN KEY (ItemId)       REFERENCES Catalogue.Item(ItemId)           ON DELETE CASCADE;
ALTER TABLE Sales.Auction        ADD CONSTRAINT FK_Auction_Item          FOREIGN KEY (ItemId)       REFERENCES Catalogue.Item(ItemId)           ON DELETE NO ACTION;
ALTER TABLE Sales.Bid            ADD CONSTRAINT FK_Bid_Auction           FOREIGN KEY (AuctionId)    REFERENCES Sales.Auction(AuctionId)         ON DELETE NO ACTION;
ALTER TABLE Sales.Bid            ADD CONSTRAINT FK_Bid_Member            FOREIGN KEY (MemberId)     REFERENCES Membership.Member(MemberId)      ON DELETE NO ACTION;
ALTER TABLE Sales.AuctionFollow  ADD CONSTRAINT FK_AuctionFollow_Member  FOREIGN KEY (MemberId)     REFERENCES Membership.Member(MemberId)      ON DELETE NO ACTION;
ALTER TABLE Sales.AuctionFollow  ADD CONSTRAINT FK_AuctionFollow_Auction FOREIGN KEY (AuctionId)    REFERENCES Sales.Auction(AuctionId)         ON DELETE NO ACTION;
GO

-- 3.2 
ALTER TABLE Membership.Member
    ADD AppLanguage CHAR(2) NOT NULL
        CONSTRAINT DF_Member_AppLanguage DEFAULT 'ar'
        CONSTRAINT CK_Member_AppLanguage CHECK (AppLanguage IN ('ar','en'));
GO

--3.3
ALTER TABLE Catalogue.Item
    ADD IsFeatured BIT NOT NULL CONSTRAINT DF_Item_IsFeatured DEFAULT 0;
GO


-- 3.4
EXEC sp_rename 'Sales.Bid.IpAddress', 'DeviceIp', 'COLUMN';
GO
ALTER TABLE Logistics.Warehouse DROP CONSTRAINT CK_Warehouse_Capacity;
GO
EXEC sp_rename 'Logistics.Warehouse.Capacity', 'MaxItems', 'COLUMN';
GO
ALTER TABLE Logistics.Warehouse
    ADD CONSTRAINT CK_Warehouse_MaxItems CHECK (MaxItems > 0);
GO


--3.5
ALTER TABLE Membership.Member ALTER COLUMN FullName NVARCHAR(150) NOT NULL;
GO


-- 3.6 MaxItems -> SMALLINT (max 32,767 covers 30,000; TINYINT only reaches 255)
-- The next statement FAILS: "The object 'CK_Warehouse_MaxItems' is dependent on column 'MaxItems'"
-- (a CHECK constraint is attached to the column, so its type cannot change).
-- ALTER TABLE Logistics.Warehouse ALTER COLUMN MaxItems SMALLINT NOT NULL;
-- Fix: drop the dependent CHECK, change the type, re-create it keeping "> 0" and adding the 30,000 limit.
ALTER TABLE Logistics.Warehouse DROP CONSTRAINT CK_Warehouse_MaxItems;
GO
ALTER TABLE Logistics.Warehouse ALTER COLUMN MaxItems SMALLINT NOT NULL;
GO
ALTER TABLE Logistics.Warehouse
    ADD CONSTRAINT CK_Warehouse_MaxItems CHECK (MaxItems > 0 AND MaxItems <= 30000);
GO


-- 3.7 Max commission 25%  drop the old CHECK and add the new one
ALTER TABLE Catalogue.Category DROP CONSTRAINT CK_Category_CommissionPct;
GO
ALTER TABLE Catalogue.Category
    ADD CONSTRAINT CK_Category_CommissionPct CHECK (CommissionPct BETWEEN 0 AND 25);
GO

-- 3.8 New status PendingReview + new default (the DEFAULT constraint must be dropped first)
ALTER TABLE Sales.Auction DROP CONSTRAINT CK_Auction_Status;
ALTER TABLE Sales.Auction DROP CONSTRAINT DF_Auction_Status;
GO
ALTER TABLE Sales.Auction
    ADD CONSTRAINT CK_Auction_Status CHECK (Status IN ('PendingReview','Draft','Live','Ended','Cancelled'));
ALTER TABLE Sales.Auction
    ADD CONSTRAINT DF_Auction_Status DEFAULT 'PendingReview' FOR Status;
GO

-- 3.9 Optional Buy Now price
ALTER TABLE Sales.Auction ADD BuyNowPrice DECIMAL(12,2) NULL;
GO
ALTER TABLE Sales.Auction WITH CHECK
    ADD CONSTRAINT CK_Auction_BuyNowPrice CHECK (BuyNowPrice > StartPrice);
GO

---- 3.10 Mobile must be unique (will fail if duplicates exist: clean them first)
ALTER TABLE Membership.Member ADD CONSTRAINT UQ_Member_Mobile UNIQUE (Mobile);
GO

-- 3.11 VerifiedAt replaces IsVerified
ALTER TABLE Membership.Member ADD VerifiedAt DATETIME2(3) NULL;
GO
ALTER TABLE Membership.Member DROP CONSTRAINT DF_Member_IsVerified;
GO
ALTER TABLE Membership.Member DROP COLUMN IsVerified;
GO

CREATE SCHEMA Marketing;
GO
ALTER SCHEMA Marketing TRANSFER Sales.AuctionFollow;
GO