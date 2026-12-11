USE [BidNile]
GO
SET IDENTITY_INSERT [Membership].[City] ON 

INSERT [Membership].[City] ([CityId], [Name], [CountryCode]) VALUES (6, N'Abu Dhabi', N'AE')
INSERT [Membership].[City] ([CityId], [Name], [CountryCode]) VALUES (5, N'Dubai', N'AE')
INSERT [Membership].[City] ([CityId], [Name], [CountryCode]) VALUES (2, N'Alexandria', N'EG')
INSERT [Membership].[City] ([CityId], [Name], [CountryCode]) VALUES (1, N'Cairo', N'EG')
INSERT [Membership].[City] ([CityId], [Name], [CountryCode]) VALUES (4, N'Jeddah', N'SA')
INSERT [Membership].[City] ([CityId], [Name], [CountryCode]) VALUES (3, N'Riyadh', N'SA')
SET IDENTITY_INSERT [Membership].[City] OFF
GO
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'ca6ea75b-10db-4b01-8eba-397ab7208173', N'Rashid Al-Mansoori', N'rashid.m@mail.com', N'+971501234567', N'C55512345', CAST(N'1988-12-30' AS Date), CAST(N'2025-03-07T10:44:00.0000000' AS DateTime2), 5, NULL, N'ar', CAST(N'2025-03-07T11:44:00.0000000' AS DateTime2))
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'd8528473-dc9c-4d17-961f-51ae52fc8301', N'Noura Al-Harbi', N'noura.harbi@mail.com', N'+966551234567', N'B98765432', CAST(N'1993-09-23' AS Date), CAST(N'2025-02-28T10:31:00.0000000' AS DateTime2), 4, N'94cae6c2-1d85-4721-b004-eb2c2e210e08', N'en', CAST(N'2025-02-28T11:31:00.0000000' AS DateTime2))
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'd0a45271-d170-46f7-9ece-6c8083d075f9', N'Layla Samir', N'layla.samir@mail.com', N'+201033344455', N'29909091234564', CAST(N'1999-09-09' AS Date), CAST(N'2025-03-28T11:23:00.0000000' AS DateTime2), 2, N'b598fc81-3c85-4d2e-bbc1-ea5276c5fa02', N'ar', NULL)
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'a6d2aabc-2c34-4f69-88a8-73f379351505', N'خالد إبراهيم فؤاد', N'khaled.ibrahim@mail.com', N'+201223456789', N'29703201234569', CAST(N'1997-03-20' AS Date), CAST(N'2025-01-24T09:26:00.0000000' AS DateTime2), 2, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', N'ar', CAST(N'2025-01-24T10:26:00.0000000' AS DateTime2))
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'c300c63e-7128-470a-bad2-9c6719964b83', N'يوسف طارق منصور', N'youssef.tarek@mail.com', N'+201277788899', N'30101011234563', CAST(N'2001-01-01' AS Date), CAST(N'2025-03-21T11:10:00.0000000' AS DateTime2), 1, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', N'en', CAST(N'2025-03-21T12:10:00.0000000' AS DateTime2))
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'de7b674e-6d8b-424d-8dd9-9d5f63600673', N'Mariam Al-Suwaidi', N'mariam.s@mail.com', N'+971551234567', N'D44498765', CAST(N'1994-07-07' AS Date), CAST(N'2025-03-14T10:57:00.0000000' AS DateTime2), 6, N'ca6ea75b-10db-4b01-8eba-397ab7208173', N'ar', CAST(N'2025-03-14T11:57:00.0000000' AS DateTime2))
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'db5d22f7-cdf3-4453-8f4d-a07d36ad13ec', N'فاطمة الزهراء كمال', N'fatma.kamal@mail.com', N'+201199887766', N'29508081234562', CAST(N'1995-08-08' AS Date), CAST(N'2025-02-14T10:05:00.0000000' AS DateTime2), 1, N'a6d2aabc-2c34-4f69-88a8-73f379351505', N'ar', CAST(N'2025-02-14T11:05:00.0000000' AS DateTime2))
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'074aeda6-5682-478b-a8c0-b2036baecbf6', N'Omar Hassan', N'omar.hassan@mail.com', N'+201066778899', N'29611121234561', CAST(N'1996-11-12' AS Date), CAST(N'2025-02-07T09:52:00.0000000' AS DateTime2), 2, N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', N'en', CAST(N'2025-02-07T10:52:00.0000000' AS DateTime2))
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', N'منى علي حسن', N'mona.ali@mail.com', N'+201112345678', N'29901011234568', CAST(N'1999-01-01' AS Date), CAST(N'2025-01-17T09:13:00.0000000' AS DateTime2), 1, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', N'en', CAST(N'2025-01-17T10:13:00.0000000' AS DateTime2))
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', N'أحمد محمود السيد', N'ahmed.elsayed@mail.com', N'+201001234567', N'29805151234567', CAST(N'1998-05-15' AS Date), CAST(N'2025-01-10T09:00:00.0000000' AS DateTime2), 1, NULL, N'ar', CAST(N'2025-01-10T10:00:00.0000000' AS DateTime2))
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'b598fc81-3c85-4d2e-bbc1-ea5276c5fa02', N'Sara Nabil', N'sara.nabil@mail.com', N'+201554321098', N'30002281234560', CAST(N'2000-02-28' AS Date), CAST(N'2025-01-31T09:39:00.0000000' AS DateTime2), 1, N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', N'ar', CAST(N'2025-01-31T10:39:00.0000000' AS DateTime2))
INSERT [Membership].[Member] ([MemberId], [FullName], [Email], [Mobile], [NationalId], [BirthDate], [RegisteredAt], [CityId], [InvitedById], [AppLanguage], [VerifiedAt]) VALUES (N'94cae6c2-1d85-4721-b004-eb2c2e210e08', N'عبدالله القحطاني', N'abdullah.q@mail.com', N'+966501234567', N'A12345678', CAST(N'1990-04-10' AS Date), CAST(N'2025-02-21T10:18:00.0000000' AS DateTime2), 3, NULL, N'ar', CAST(N'2025-02-21T11:18:00.0000000' AS DateTime2))
GO
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'ca6ea75b-10db-4b01-8eba-397ab7208173', CAST(1231.17 AS Decimal(12, 2)), CAST(246.23 AS Decimal(12, 2)), N'AED', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'd8528473-dc9c-4d17-961f-51ae52fc8301', CAST(10395.00 AS Decimal(12, 2)), CAST(2079.00 AS Decimal(12, 2)), N'SAR', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'd0a45271-d170-46f7-9ece-6c8083d075f9', CAST(2268.90 AS Decimal(12, 2)), CAST(453.78 AS Decimal(12, 2)), N'AED', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'a6d2aabc-2c34-4f69-88a8-73f379351505', CAST(13193.22 AS Decimal(12, 2)), CAST(2638.64 AS Decimal(12, 2)), N'EGP', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'c300c63e-7128-470a-bad2-9c6719964b83', CAST(1862.18 AS Decimal(12, 2)), CAST(372.44 AS Decimal(12, 2)), N'AED', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'de7b674e-6d8b-424d-8dd9-9d5f63600673', CAST(8956.09 AS Decimal(12, 2)), CAST(1791.22 AS Decimal(12, 2)), N'AED', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'db5d22f7-cdf3-4453-8f4d-a07d36ad13ec', CAST(7630.93 AS Decimal(12, 2)), CAST(1526.19 AS Decimal(12, 2)), N'EGP', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'074aeda6-5682-478b-a8c0-b2036baecbf6', CAST(10949.70 AS Decimal(12, 2)), CAST(2189.94 AS Decimal(12, 2)), N'EGP', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', CAST(3441.56 AS Decimal(12, 2)), CAST(688.31 AS Decimal(12, 2)), N'EGP', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', CAST(6814.74 AS Decimal(12, 2)), CAST(1362.95 AS Decimal(12, 2)), N'EGP', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'b598fc81-3c85-4d2e-bbc1-ea5276c5fa02', CAST(1912.51 AS Decimal(12, 2)), CAST(382.50 AS Decimal(12, 2)), N'EGP', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
INSERT [Membership].[Wallet] ([MemberId], [Balance], [HeldAmount], [Currency], [UpdatedAt]) VALUES (N'94cae6c2-1d85-4721-b004-eb2c2e210e08', CAST(1630.98 AS Decimal(12, 2)), CAST(300.00 AS Decimal(12, 2)), N'SAR', CAST(N'2026-12-01T12:00:00.0000000' AS DateTime2))
GO

-- Group 2


GO
SET IDENTITY_INSERT [Logistics].[Warehouse] ON 

INSERT [Logistics].[Warehouse] ([WarehouseId], [Name], [MaxItems], [CityId], [Latitude], [Longitude], [ManagerId], [ManagerSince]) VALUES (1, N'مخزن القاهرة الرئيسي', 20000, 1, 30.0444196, 31.2357116, NULL, NULL)
INSERT [Logistics].[Warehouse] ([WarehouseId], [Name], [MaxItems], [CityId], [Latitude], [Longitude], [ManagerId], [ManagerSince]) VALUES (2, N'Alexandria Hub', 12000, 2, 31.2000924, 29.9187387, NULL, NULL)
INSERT [Logistics].[Warehouse] ([WarehouseId], [Name], [MaxItems], [CityId], [Latitude], [Longitude], [ManagerId], [ManagerSince]) VALUES (3, N'Riyadh Central Depot', 25000, 3, 24.7135517, 46.6752957, NULL, NULL)
INSERT [Logistics].[Warehouse] ([WarehouseId], [Name], [MaxItems], [CityId], [Latitude], [Longitude], [ManagerId], [ManagerSince]) VALUES (4, N'Jeddah Port Warehouse', 15000, 4, 21.5433, 39.1728, NULL, NULL)
INSERT [Logistics].[Warehouse] ([WarehouseId], [Name], [MaxItems], [CityId], [Latitude], [Longitude], [ManagerId], [ManagerSince]) VALUES (5, N'Dubai Logistics Park', 30000, 5, 25.2048493, 55.2707828, NULL, NULL)
SET IDENTITY_INSERT [Logistics].[Warehouse] OFF
GO

GO
INSERT [Logistics].[Employee] ([MemberId], [WarehouseId]) VALUES (N'ca6ea75b-10db-4b01-8eba-397ab7208173', 5)
INSERT [Logistics].[Employee] ([MemberId], [WarehouseId]) VALUES (N'a6d2aabc-2c34-4f69-88a8-73f379351505', 2)
INSERT [Logistics].[Employee] ([MemberId], [WarehouseId]) VALUES (N'074aeda6-5682-478b-a8c0-b2036baecbf6', 4)
INSERT [Logistics].[Employee] ([MemberId], [WarehouseId]) VALUES (N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', 1)
INSERT [Logistics].[Employee] ([MemberId], [WarehouseId]) VALUES (N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', 1)
INSERT [Logistics].[Employee] ([MemberId], [WarehouseId]) VALUES (N'b598fc81-3c85-4d2e-bbc1-ea5276c5fa02', 3)
GO


-- Group 3

GO
INSERT [Catalogue].[Category] ([CategoryCode], [NameEn], [NameAr], [CommissionPct], [ParentCode]) VALUES (100, N'Vehicles', N'مركبات', CAST(5.00 AS Decimal(4, 2)), NULL)
INSERT [Catalogue].[Category] ([CategoryCode], [NameEn], [NameAr], [CommissionPct], [ParentCode]) VALUES (110, N'Cars', N'سيارات', CAST(7.50 AS Decimal(4, 2)), 100)
INSERT [Catalogue].[Category] ([CategoryCode], [NameEn], [NameAr], [CommissionPct], [ParentCode]) VALUES (200, N'Electronics', N'إلكترونيات', CAST(6.00 AS Decimal(4, 2)), NULL)
INSERT [Catalogue].[Category] ([CategoryCode], [NameEn], [NameAr], [CommissionPct], [ParentCode]) VALUES (210, N'Mobiles', N'موبايلات', CAST(4.50 AS Decimal(4, 2)), 200)
INSERT [Catalogue].[Category] ([CategoryCode], [NameEn], [NameAr], [CommissionPct], [ParentCode]) VALUES (220, N'Laptops', N'لابتوبات', CAST(5.50 AS Decimal(4, 2)), 200)
INSERT [Catalogue].[Category] ([CategoryCode], [NameEn], [NameAr], [CommissionPct], [ParentCode]) VALUES (300, N'Antiques', N'تحف وأنتيكات', CAST(10.00 AS Decimal(4, 2)), NULL)
INSERT [Catalogue].[Category] ([CategoryCode], [NameEn], [NameAr], [CommissionPct], [ParentCode]) VALUES (310, N'Watches', N'ساعات', CAST(12.00 AS Decimal(4, 2)), 300)
GO
SET IDENTITY_INSERT [Catalogue].[Item] ON 

INSERT [Catalogue].[Item] ([ItemId], [Title], [Description], [ConditionScore], [Specs], [ListedAt], [SellerId], [InspectorId], [CategoryCode], [WarehouseId], [IsFeatured]) VALUES (1, N'تويوتا كورولا 2019 بحالة ممتازة', N'Single owner, full service history', 8, N'{"brand":"Toyota","model":"Corolla","year":2019,"mileageKm":85000}', CAST(N'2026-11-01T10:00:00.0000000' AS DateTime2), N'db5d22f7-cdf3-4453-8f4d-a07d36ad13ec', N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', 110, 1, 0)
INSERT [Catalogue].[Item] ([ItemId], [Title], [Description], [ConditionScore], [Specs], [ListedAt], [SellerId], [InspectorId], [CategoryCode], [WarehouseId], [IsFeatured]) VALUES (2, N'iPhone 14 Pro 256GB', N'Used 1 year with box', 9, N'{"storageGb":256,"color":"Deep Purple"}', CAST(N'2026-11-02T11:00:00.0000000' AS DateTime2), N'db5d22f7-cdf3-4453-8f4d-a07d36ad13ec', N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', 210, 1, 1)
INSERT [Catalogue].[Item] ([ItemId], [Title], [Description], [ConditionScore], [Specs], [ListedAt], [SellerId], [InspectorId], [CategoryCode], [WarehouseId], [IsFeatured]) VALUES (3, N'Hyundai Elantra 2021', NULL, 7, N'{"brand":"Hyundai","model":"Elantra","year":2021,"mileageKm":42000}', CAST(N'2026-11-03T09:30:00.0000000' AS DateTime2), N'94cae6c2-1d85-4721-b004-eb2c2e210e08', N'a6d2aabc-2c34-4f69-88a8-73f379351505', 110, 2, 0)
INSERT [Catalogue].[Item] ([ItemId], [Title], [Description], [ConditionScore], [Specs], [ListedAt], [SellerId], [InspectorId], [CategoryCode], [WarehouseId], [IsFeatured]) VALUES (4, N'Samsung Galaxy S23', N'Minor scratches on the back', 8, N'{"storageGb":128,"color":"Black"}', CAST(N'2026-11-04T15:00:00.0000000' AS DateTime2), N'94cae6c2-1d85-4721-b004-eb2c2e210e08', N'b598fc81-3c85-4d2e-bbc1-ea5276c5fa02', 210, 3, 0)
INSERT [Catalogue].[Item] ([ItemId], [Title], [Description], [ConditionScore], [Specs], [ListedAt], [SellerId], [InspectorId], [CategoryCode], [WarehouseId], [IsFeatured]) VALUES (5, N'MacBook Air M2', N'Like new', 9, N'{"ramGb":16,"storageGb":512}', CAST(N'2026-11-05T16:00:00.0000000' AS DateTime2), N'd8528473-dc9c-4d17-961f-51ae52fc8301', N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', 220, 3, 0)
INSERT [Catalogue].[Item] ([ItemId], [Title], [Description], [ConditionScore], [Specs], [ListedAt], [SellerId], [InspectorId], [CategoryCode], [WarehouseId], [IsFeatured]) VALUES (6, N'ساعة أنتيك سويسرية 1950', N'قطعة نادرة', 6, N'{"brand":"Omega","year":1950,"material":"Gold"}', CAST(N'2026-11-06T12:00:00.0000000' AS DateTime2), N'ca6ea75b-10db-4b01-8eba-397ab7208173', N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', 310, 5, 1)
INSERT [Catalogue].[Item] ([ItemId], [Title], [Description], [ConditionScore], [Specs], [ListedAt], [SellerId], [InspectorId], [CategoryCode], [WarehouseId], [IsFeatured]) VALUES (7, N'Xiaomi 13T', N'Used 6 months', 9, N'{"storageGb":256,"color":"Blue"}', CAST(N'2026-11-07T13:00:00.0000000' AS DateTime2), N'de7b674e-6d8b-424d-8dd9-9d5f63600673', N'074aeda6-5682-478b-a8c0-b2036baecbf6', 210, 4, 0)
INSERT [Catalogue].[Item] ([ItemId], [Title], [Description], [ConditionScore], [Specs], [ListedAt], [SellerId], [InspectorId], [CategoryCode], [WarehouseId], [IsFeatured]) VALUES (8, N'Dell XPS 15', N'Not arrived yet', 7, N'{"ramGb":32,"storageGb":1024}', CAST(N'2026-11-08T14:00:00.0000000' AS DateTime2), N'c300c63e-7128-470a-bad2-9c6719964b83', NULL, 220, NULL, 0)
SET IDENTITY_INSERT [Catalogue].[Item] OFF
GO
INSERT [Catalogue].[ItemPhoto] ([ItemId], [Position], [Url], [IsMain]) VALUES (1, 1, N'https://cdn.bidnile.com/items/1/photo1.jpg', 1)
INSERT [Catalogue].[ItemPhoto] ([ItemId], [Position], [Url], [IsMain]) VALUES (1, 2, N'https://cdn.bidnile.com/items/1/photo2.jpg', 0)
INSERT [Catalogue].[ItemPhoto] ([ItemId], [Position], [Url], [IsMain]) VALUES (2, 1, N'https://cdn.bidnile.com/items/2/photo1.jpg', 1)
INSERT [Catalogue].[ItemPhoto] ([ItemId], [Position], [Url], [IsMain]) VALUES (2, 2, N'https://cdn.bidnile.com/items/2/photo2.jpg', 0)
INSERT [Catalogue].[ItemPhoto] ([ItemId], [Position], [Url], [IsMain]) VALUES (3, 1, N'https://cdn.bidnile.com/items/3/photo1.jpg', 1)
INSERT [Catalogue].[ItemPhoto] ([ItemId], [Position], [Url], [IsMain]) VALUES (3, 2, N'https://cdn.bidnile.com/items/3/photo2.jpg', 0)
INSERT [Catalogue].[ItemPhoto] ([ItemId], [Position], [Url], [IsMain]) VALUES (4, 1, N'https://cdn.bidnile.com/items/4/photo1.jpg', 1)
INSERT [Catalogue].[ItemPhoto] ([ItemId], [Position], [Url], [IsMain]) VALUES (4, 2, N'https://cdn.bidnile.com/items/4/photo2.jpg', 0)
INSERT [Catalogue].[ItemPhoto] ([ItemId], [Position], [Url], [IsMain]) VALUES (5, 1, N'https://cdn.bidnile.com/items/5/photo1.jpg', 1)
INSERT [Catalogue].[ItemPhoto] ([ItemId], [Position], [Url], [IsMain]) VALUES (5, 2, N'https://cdn.bidnile.com/items/5/photo2.jpg', 0)
GO

--
-- Group 4

GO
SET IDENTITY_INSERT [Sales].[Auction] ON 

INSERT [Sales].[Auction] ([AuctionId], [ItemId], [StartPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (1, 2, CAST(25000.00 AS Decimal(12, 2)), CAST(28000.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(12, 2)), CAST(N'2026-12-06T20:00:00.0000000+03:00' AS DateTimeOffset), CAST(N'2026-12-13T20:00:00.0000000+03:00' AS DateTimeOffset), N'Live', CAST(40000.00 AS Decimal(12, 2)))
INSERT [Sales].[Auction] ([AuctionId], [ItemId], [StartPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (4, 3, CAST(200000.00 AS Decimal(12, 2)), CAST(210000.00 AS Decimal(12, 2)), CAST(1000.00 AS Decimal(12, 2)), CAST(N'2026-11-20T10:00:00.0000000+04:00' AS DateTimeOffset), CAST(N'2026-11-27T10:00:00.0000000+04:00' AS DateTimeOffset), N'Ended', NULL)
INSERT [Sales].[Auction] ([AuctionId], [ItemId], [StartPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (5, 4, CAST(12000.00 AS Decimal(12, 2)), NULL, CAST(50.00 AS Decimal(12, 2)), CAST(N'2026-11-22T09:00:00.0000000+03:00' AS DateTimeOffset), CAST(N'2026-11-29T09:00:00.0000000+03:00' AS DateTimeOffset), N'Ended', CAST(18000.00 AS Decimal(12, 2)))
INSERT [Sales].[Auction] ([AuctionId], [ItemId], [StartPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (6, 5, CAST(30000.00 AS Decimal(12, 2)), CAST(35000.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(12, 2)), CAST(N'2026-12-20T18:00:00.0000000+02:00' AS DateTimeOffset), CAST(N'2026-12-27T18:00:00.0000000+02:00' AS DateTimeOffset), N'Draft', NULL)
INSERT [Sales].[Auction] ([AuctionId], [ItemId], [StartPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (7, 6, CAST(8000.00 AS Decimal(12, 2)), CAST(10000.00 AS Decimal(12, 2)), CAST(50.00 AS Decimal(12, 2)), CAST(N'2026-12-01T18:30:00.0000000+04:00' AS DateTimeOffset), CAST(N'2026-12-08T18:30:00.0000000+04:00' AS DateTimeOffset), N'Cancelled', NULL)
INSERT [Sales].[Auction] ([AuctionId], [ItemId], [StartPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (8, 7, CAST(9000.00 AS Decimal(12, 2)), NULL, CAST(50.00 AS Decimal(12, 2)), CAST(N'2026-12-25T12:00:00.0000000+03:00' AS DateTimeOffset), CAST(N'2027-01-01T12:00:00.0000000+03:00' AS DateTimeOffset), N'PendingReview', NULL)
INSERT [Sales].[Auction] ([AuctionId], [ItemId], [StartPrice], [ReservePrice], [BidIncrement], [StartAt], [EndAt], [Status], [BuyNowPrice]) VALUES (9, 1, CAST(150000.00 AS Decimal(12, 2)), CAST(160000.00 AS Decimal(12, 2)), CAST(500.00 AS Decimal(12, 2)), CAST(N'2026-12-05T18:30:00.0000000+02:00' AS DateTimeOffset), CAST(N'2026-12-12T18:30:00.0000000+02:00' AS DateTimeOffset), N'Live', NULL)
SET IDENTITY_INSERT [Sales].[Auction] OFF
GO
SET IDENTITY_INSERT [Sales].[Bid] ON 

INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (1, 1, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', CAST(150500.00 AS Decimal(12, 2)), CAST(N'2026-11-12T10:00:00.0000000' AS DateTime2), N'2001:db8::1b2c')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (2, 1, N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', CAST(151000.00 AS Decimal(12, 2)), CAST(N'2026-11-12T10:17:00.0000000' AS DateTime2), N'197.16.212.145')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (3, 1, N'a6d2aabc-2c34-4f69-88a8-73f379351505', CAST(151500.00 AS Decimal(12, 2)), CAST(N'2026-11-12T10:34:00.0000000' AS DateTime2), N'197.32.243.58')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (4, 1, N'b598fc81-3c85-4d2e-bbc1-ea5276c5fa02', CAST(152000.00 AS Decimal(12, 2)), CAST(N'2026-11-12T10:51:00.0000000' AS DateTime2), N'197.162.161.150')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (5, 1, N'074aeda6-5682-478b-a8c0-b2036baecbf6', CAST(152500.00 AS Decimal(12, 2)), CAST(N'2026-11-12T11:08:00.0000000' AS DateTime2), N'2001:db8::3f6')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (6, 1, N'ca6ea75b-10db-4b01-8eba-397ab7208173', CAST(153000.00 AS Decimal(12, 2)), CAST(N'2026-11-12T11:25:00.0000000' AS DateTime2), N'197.148.150.102')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (7, 1, N'de7b674e-6d8b-424d-8dd9-9d5f63600673', CAST(153500.00 AS Decimal(12, 2)), CAST(N'2026-11-12T11:42:00.0000000' AS DateTime2), N'197.13.250.57')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (8, 1, N'c300c63e-7128-470a-bad2-9c6719964b83', CAST(154000.00 AS Decimal(12, 2)), CAST(N'2026-11-12T11:59:01.0000000' AS DateTime2), N'197.12.143.220')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (9, 1, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', CAST(154500.00 AS Decimal(12, 2)), CAST(N'2026-11-12T12:16:01.0000000' AS DateTime2), N'2001:db8::886')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (10, 1, N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', CAST(155000.00 AS Decimal(12, 2)), CAST(N'2026-11-12T12:33:01.0000000' AS DateTime2), N'197.75.108.37')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (11, 1, N'a6d2aabc-2c34-4f69-88a8-73f379351505', CAST(155500.00 AS Decimal(12, 2)), CAST(N'2026-11-12T12:50:01.0000000' AS DateTime2), N'197.139.31.147')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (12, 5, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', CAST(25100.00 AS Decimal(12, 2)), CAST(N'2026-11-12T10:00:00.0000000' AS DateTime2), N'2001:db8::13bf')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (13, 5, N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', CAST(25200.00 AS Decimal(12, 2)), CAST(N'2026-11-12T10:17:00.0000000' AS DateTime2), N'197.144.209.175')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (14, 5, N'a6d2aabc-2c34-4f69-88a8-73f379351505', CAST(25300.00 AS Decimal(12, 2)), CAST(N'2026-11-12T10:34:00.0000000' AS DateTime2), N'197.47.27.149')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (15, 5, N'b598fc81-3c85-4d2e-bbc1-ea5276c5fa02', CAST(25400.00 AS Decimal(12, 2)), CAST(N'2026-11-12T10:51:00.0000000' AS DateTime2), N'197.147.164.49')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (16, 6, N'074aeda6-5682-478b-a8c0-b2036baecbf6', CAST(25500.00 AS Decimal(12, 2)), CAST(N'2026-11-12T11:08:00.0000000' AS DateTime2), N'2001:db8::17d6')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (17, 6, N'd8528473-dc9c-4d17-961f-51ae52fc8301', CAST(25600.00 AS Decimal(12, 2)), CAST(N'2026-11-12T11:25:00.0000000' AS DateTime2), N'197.25.141.183')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (18, 5, N'c300c63e-7128-470a-bad2-9c6719964b83', CAST(25700.00 AS Decimal(12, 2)), CAST(N'2026-11-12T11:42:00.0000000' AS DateTime2), N'197.17.145.16')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (19, 5, N'd0a45271-d170-46f7-9ece-6c8083d075f9', CAST(25800.00 AS Decimal(12, 2)), CAST(N'2026-11-12T11:59:01.0000000' AS DateTime2), N'197.159.53.128')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (20, 6, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', CAST(25900.00 AS Decimal(12, 2)), CAST(N'2026-11-12T12:16:01.0000000' AS DateTime2), N'2001:db8::2208')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (21, 6, N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', CAST(26000.00 AS Decimal(12, 2)), CAST(N'2026-11-12T12:33:01.0000000' AS DateTime2), N'197.110.199.81')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (22, 6, N'a6d2aabc-2c34-4f69-88a8-73f379351505', CAST(26100.00 AS Decimal(12, 2)), CAST(N'2026-11-12T12:50:01.0000000' AS DateTime2), N'197.120.150.237')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (23, 8, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', CAST(201000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T10:00:00.0000000' AS DateTime2), N'2001:db8::1d01')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (24, 8, N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', CAST(202000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T10:17:00.0000000' AS DateTime2), N'197.93.77.64')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (25, 8, N'a6d2aabc-2c34-4f69-88a8-73f379351505', CAST(203000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T10:34:00.0000000' AS DateTime2), N'197.204.47.179')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (26, 7, N'db5d22f7-cdf3-4453-8f4d-a07d36ad13ec', CAST(204000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T10:51:00.0000000' AS DateTime2), N'197.200.63.21')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (27, 8, N'd8528473-dc9c-4d17-961f-51ae52fc8301', CAST(205000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T11:08:00.0000000' AS DateTime2), N'2001:db8::24c4')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (28, 8, N'ca6ea75b-10db-4b01-8eba-397ab7208173', CAST(206000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T11:25:00.0000000' AS DateTime2), N'197.77.135.127')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (29, 8, N'de7b674e-6d8b-424d-8dd9-9d5f63600673', CAST(207000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T11:42:00.0000000' AS DateTime2), N'197.225.88.187')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (30, 8, N'd0a45271-d170-46f7-9ece-6c8083d075f9', CAST(208000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T11:59:01.0000000' AS DateTime2), N'197.115.74.156')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (31, 8, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', CAST(209000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T12:16:01.0000000' AS DateTime2), N'2001:db8::4b0')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (32, 8, N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', CAST(210000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T12:33:01.0000000' AS DateTime2), N'197.31.132.108')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (33, 8, N'a6d2aabc-2c34-4f69-88a8-73f379351505', CAST(211000.00 AS Decimal(12, 2)), CAST(N'2026-11-25T12:50:01.0000000' AS DateTime2), N'197.43.194.88')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (34, 4, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', CAST(12050.00 AS Decimal(12, 2)), CAST(N'2026-11-25T10:00:00.0000000' AS DateTime2), N'2001:db8::9bb')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (35, 4, N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', CAST(12100.00 AS Decimal(12, 2)), CAST(N'2026-11-25T10:17:00.0000000' AS DateTime2), N'197.239.126.108')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (36, 4, N'b598fc81-3c85-4d2e-bbc1-ea5276c5fa02', CAST(12150.00 AS Decimal(12, 2)), CAST(N'2026-11-25T10:34:00.0000000' AS DateTime2), N'197.11.247.172')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (37, 4, N'074aeda6-5682-478b-a8c0-b2036baecbf6', CAST(12200.00 AS Decimal(12, 2)), CAST(N'2026-11-25T10:51:00.0000000' AS DateTime2), N'197.20.196.143')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (38, 4, N'db5d22f7-cdf3-4453-8f4d-a07d36ad13ec', CAST(12250.00 AS Decimal(12, 2)), CAST(N'2026-11-25T11:08:00.0000000' AS DateTime2), N'2001:db8::24ad')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (39, 4, N'ca6ea75b-10db-4b01-8eba-397ab7208173', CAST(12300.00 AS Decimal(12, 2)), CAST(N'2026-11-25T11:25:00.0000000' AS DateTime2), N'197.203.225.210')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (40, 4, N'de7b674e-6d8b-424d-8dd9-9d5f63600673', CAST(12350.00 AS Decimal(12, 2)), CAST(N'2026-11-25T11:42:00.0000000' AS DateTime2), N'197.81.88.178')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (41, 4, N'd0a45271-d170-46f7-9ece-6c8083d075f9', CAST(12400.00 AS Decimal(12, 2)), CAST(N'2026-11-25T11:59:01.0000000' AS DateTime2), N'197.90.153.128')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (42, 4, N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', CAST(12450.00 AS Decimal(12, 2)), CAST(N'2026-11-25T12:16:01.0000000' AS DateTime2), N'2001:db8::251e')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (43, 4, N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', CAST(12500.00 AS Decimal(12, 2)), CAST(N'2026-11-25T12:33:01.0000000' AS DateTime2), N'197.205.117.18')
INSERT [Sales].[Bid] ([BidId], [AuctionId], [MemberId], [Amount], [PlacedAt], [DeviceIp]) VALUES (44, 4, N'b598fc81-3c85-4d2e-bbc1-ea5276c5fa02', CAST(12550.00 AS Decimal(12, 2)), CAST(N'2026-11-25T12:50:01.0000000' AS DateTime2), N'197.216.24.242')
SET IDENTITY_INSERT [Sales].[Bid] OFF
GO
INSERT [Marketing].[AuctionFollow] ([MemberId], [AuctionId], [FollowedAt]) VALUES (N'ca6ea75b-10db-4b01-8eba-397ab7208173', 5, CAST(N'2026-12-02T16:00:00.0000000' AS DateTime2))
INSERT [Marketing].[AuctionFollow] ([MemberId], [AuctionId], [FollowedAt]) VALUES (N'd8528473-dc9c-4d17-961f-51ae52fc8301', 1, CAST(N'2026-12-02T15:00:00.0000000' AS DateTime2))
INSERT [Marketing].[AuctionFollow] ([MemberId], [AuctionId], [FollowedAt]) VALUES (N'a6d2aabc-2c34-4f69-88a8-73f379351505', 5, CAST(N'2026-12-02T10:00:00.0000000' AS DateTime2))
INSERT [Marketing].[AuctionFollow] ([MemberId], [AuctionId], [FollowedAt]) VALUES (N'db5d22f7-cdf3-4453-8f4d-a07d36ad13ec', 4, CAST(N'2026-12-02T13:00:00.0000000' AS DateTime2))
INSERT [Marketing].[AuctionFollow] ([MemberId], [AuctionId], [FollowedAt]) VALUES (N'074aeda6-5682-478b-a8c0-b2036baecbf6', 6, CAST(N'2026-12-02T12:00:00.0000000' AS DateTime2))
INSERT [Marketing].[AuctionFollow] ([MemberId], [AuctionId], [FollowedAt]) VALUES (N'5b7488ce-d9bd-4690-b2c9-c91f4e9d4043', 1, CAST(N'2026-12-02T09:00:00.0000000' AS DateTime2))
INSERT [Marketing].[AuctionFollow] ([MemberId], [AuctionId], [FollowedAt]) VALUES (N'3cb5d0cb-902e-4c37-bbc7-df7169b59884', 1, CAST(N'2026-12-02T08:00:00.0000000' AS DateTime2))
INSERT [Marketing].[AuctionFollow] ([MemberId], [AuctionId], [FollowedAt]) VALUES (N'b598fc81-3c85-4d2e-bbc1-ea5276c5fa02', 5, CAST(N'2026-12-02T11:00:00.0000000' AS DateTime2))
GO
