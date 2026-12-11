# NOTES.md - BidNile

## 1. The 4 schemas, their tables, and why

| Schema | Tables | Why |
|---|---|---|
| **Membership** | City, Member, Wallet | Everything about *who* the people are and their money. |
| **Logistics** | Warehouse, Employee | The physical side: warehouses and the staff working in them. |
| **Catalog** | Category, Item, ItemPhoto | *What* is sold: the category tree, the items and their photos. |
| **Sales** | Auction, Bid, AuctionFollower | *How* it is sold: auctions, bids and followers. (In 3.12 `AuctionFollower` moves to the new `Marketing` schema.) |

## 2. Relationships and how I mapped them

| Type | Where in BidNile | Mapping |
|---|---|---|
| **1:1** | Member - Wallet | `Wallet.MemberId` is both PK and FK to `Member`, so a member can't have two wallets and a wallet can't be shared. |
| **1:N** | City-Member, City-Warehouse, Warehouse-Employee, Category-Item, Member(seller)-Item, Member(inspector)-Item, Warehouse-Item, Item-Auction, Auction-Bid, Member-Bid | FK on the "many" side. |
| **M:N** | Member - Auction (bids) and Member - Auction (follows) | Junction tables: `Bid` (own PK `BidId`, because a member can bid many times on the same auction) and `AuctionFollower` (composite PK `AuctionId + MemberId`, so nobody follows twice). |
| **Recursive** | Member invited by Member; Category under Category | Self FK: `Member.InvitedByMemberId -> Member`, `Category.ParentCategoryId -> Category` (NULL = no inviter / top level). |
| **Circular** | Warehouse <-> Employee | `Employee.WarehouseId -> Warehouse` (works in) and `Warehouse.ManagerId -> Employee` (manages). `ManagerId` is nullable and has a filtered unique index (a person manages at most one warehouse). |
| **Weak entity** | ItemPhoto | No own ID: PK is composite `(ItemId, Position)`, FK to `Item` with `ON DELETE CASCADE`. |

Also: `Employee.MemberId` is PK + FK to `Member` (an employee *is* a member).

## 3. Data-type choices

- **GUID for members:** the mobile app generates the ID on the phone before the request reaches the server, so it must be globally unique without asking the database. The server fills it with `NEWID()` if the app didn't.
- **BIGINT for bids:** `INT` stops at 2,147,483,647 (about 2.1 billion) and we expect hundreds of millions of bids per year, so it would overflow within a few years. `BIGINT IDENTITY` is also 8 bytes vs 16 for a GUID and always increases.
- **FLOAT for GPS, DECIMAL for money:** GPS values are approximate measurements with many decimals, so the tiny binary rounding of `FLOAT` doesn't matter. Money must be exact (no 0.1 + 0.2 problems), so it uses `DECIMAL(12,2)`.
- **DATETIMEOFFSET for auctions:** members are in +02:00, +03:00 and +04:00, and the offset must be stored with the value. The instants are still compared correctly (end after start) because they are compared as UTC.

## 4. Why the circular relationship can't be created inside CREATE TABLE

`Warehouse` needs `Employee` to exist (manager FK) and `Employee` needs `Warehouse` to exist (works-in FK). `CREATE TABLE` can only reference a table that already exists, and whichever table is created first fails. So both tables are created without those FKs and the FKs are added with `ALTER TABLE` in 3.1. In the data, `Warehouse.ManagerId` is nullable so a warehouse can be inserted before its employees.

## 5. Order I filled the tables (FKs are already on)

1. `Membership.City`
2. `Membership.Member` (inviters first, invited members after them; or leave `InvitedByMemberId` empty and fill it after)
3. `Membership.Wallet`
4. `Logistics.Warehouse` (`ManagerId` empty for now)
5. `Logistics.Employee` (needs Member + Warehouse)
6. Go back to `Warehouse` and fill `ManagerId` + `ManagerSince`
7. `Catalog.Category` (parents before children)
8. `Catalog.Item` (needs Member, Category, Warehouse)
9. `Catalog.ItemPhoto`
10. `Sales.Auction`
11. `Sales.Bid`
12. `Marketing.AuctionFollower`

Rule: a parent row must exist before the row that references it.

## 6. The errors in 3.6 and 3.11

- **3.6** - `ALTER COLUMN MaxItems SMALLINT` failed with *"The object 'CK_Warehouse_Capacity' is dependent on column 'MaxItems'"* (Msg 5074 / 4922). A CHECK constraint is attached to the column. Fix: drop the CHECK, change the type, re-create the CHECK (`> 0` kept, plus `<= 30000`).
- **3.11** - `DROP COLUMN IsVerified` failed with *"The object 'DF_Member_IsVerified' is dependent on column 'IsVerified'"* (Msg 5074 / 4922). The DEFAULT constraint is attached to the column. Fix: drop the DEFAULT constraint first, then drop the column.

## 7. Hand trace - LeetCode 238 with `[1, 2, 3, 4]`

`prefix[i]` = product of everything before `i`; `suffix[i]` = product of everything after `i`.

| i | nums[i] | prefix[i] | suffix[i] | result = prefix * suffix |
|---|---|---|---|---|
| 0 | 1 | 1 | 24 | 24 |
| 1 | 2 | 1 | 12 | 12 |
| 2 | 3 | 2 | 4 | 8 |
| 3 | 4 | 6 | 1 | 6 |

Prefix: `prefix[0]=1`, `prefix[1]=1*1=1`, `prefix[2]=1*2=2`, `prefix[3]=2*3=6`.
Suffix: `suffix[3]=1`, `suffix[2]=1*4=4`, `suffix[1]=4*3=12`, `suffix[0]=12*2=24`.
Result: `[24, 12, 8, 6]`.

---

## Appendix - relational schema (to draw in docs/mapping.png)

PK = underlined, FK = arrow to the PK.

**Membership**
- City(<u>CityId</u>, Name, CountryCode)
- Member(<u>MemberId</u>, FullName, Email, Mobile, NationalId, BirthDate, IsVerified, RegisteredAt, CityId -> City, InvitedByMemberId -> Member)
- Wallet(<u>MemberId</u> -> Member, Balance, HeldAmount, Currency, UpdatedAt)

**Logistics**
- Warehouse(<u>WarehouseId</u>, Name, Capacity, CityId -> City, Latitude, Longitude, ManagerId -> Employee, ManagerSince)
- Employee(<u>MemberId</u> -> Member, WarehouseId -> Warehouse)

**Catalog**
- Category(<u>CategoryId</u>, NameEn, NameAr, ParentCategoryId -> Category, CommissionPct)
- Item(<u>ItemId</u>, Title, Description, ConditionScore, Specifications, SellerId -> Member, InspectorId -> Member, CategoryId -> Category, WarehouseId -> Warehouse, ListedAt)
- ItemPhoto(<u>ItemId</u> -> Item, <u>Position</u>, Url, IsMain)

**Sales**
- Auction(<u>AuctionId</u>, ItemId -> Item, StartingPrice, ReservePrice, BidIncrement, StartsAt, EndsAt, Status)
- Bid(<u>BidId</u>, AuctionId -> Auction, MemberId -> Member, Amount, PlacedAt, IpAddress)
- AuctionFollower(<u>AuctionId</u> -> Auction, <u>MemberId</u> -> Member, FollowedAt)
