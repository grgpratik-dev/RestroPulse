# RestroPulse
## Product & Application Documentation

**Product:** RestroPulse  
**Platform:** Mobile application  
**Frontend:** Flutter  
**Backend:** Supabase / PostgreSQL  
**Release strategy:** Global  
**Current stage:** Backend schema, RLS and functions are built. Authentication, restaurant access, Menu management, and Sales entry and history are wired to Supabase.
**Last checked against the code and migrations:** 2026-12-04

This is the single product and application spec for RestroPulse. Where the product intent and the current build differ, the section says so. **§50 Decisions** records product calls and when they were made. Engineering conventions live in [AGENTS.md](AGENTS.md); UI tokens in [DESIGN.md](DESIGN.md); backend functions in [supabase/RestroPulse_RPC_Reference.md](supabase/RestroPulse_RPC_Reference.md).

---

# 1. Product Overview

RestroPulse is a **restaurant performance management and analytics application** designed for restaurant owners who want a clear picture of how their business is performing without relying on complicated accounting software, spreadsheets, or large traditional POS systems.

The core idea behind RestroPulse is:

> **Restaurant data → understandable performance → actionable decisions**

Rather than merely recording sales and expenses, RestroPulse is intended to help restaurant owners understand questions such as:

- How much did the restaurant sell today?
- How profitable is the restaurant?
- Which menu items sell the most?
- Which menu items generate the most contribution/profit?
- Which menu items have high demand but poor margins?
- Where is the restaurant spending money?
- Are expenses increasing?
- How much food or stock is being wasted?
- How is performance changing over weeks, months, quarters, and years?
- What areas of the restaurant require attention?

RestroPulse therefore combines **operational data entry** with **business analytics and decision support**.

---

# 2. Target Users

The primary target user is a:

- restaurant owner;
- small or medium restaurant operator;
- café owner;
- fast-food restaurant owner;
- independent food-service business owner.

RestroPulse is particularly useful for businesses that may not have advanced restaurant analytics systems but still want to understand their business using real operational data.

The application is being designed for **global release**, rather than being restricted to Nepal.

Each restaurant therefore has its own:

- country;
- currency;
- timezone.

---

# 3. Product Philosophy

RestroPulse is not intended to become an unnecessarily complicated restaurant ERP.

The product should remain focused around:

1. recording important restaurant activity;
2. converting that data into meaningful metrics;
3. highlighting performance problems and opportunities;
4. making those insights understandable to non-technical restaurant owners.

Operational screens should remain relatively simple.

Detailed historical analysis belongs primarily inside **Reports** and analytical views rather than being duplicated everywhere throughout the application.

---

# 4. Phase 1 Tenancy Model

RestroPulse Phase 1 uses a deliberately simple tenancy model.

## One User → One Restaurant

A user may be associated with a maximum of **one restaurant**.

A restaurant may have:

- one Owner;
- multiple Viewers.

RestroPulse Phase 1 does **not** support restaurant branches.

There is therefore no:

- branch selector;
- branch-level reporting;
- branch-specific staff structure;
- multi-location switching.

Multi-restaurant and multi-branch capabilities may be considered in later versions.

---

# 5. Authentication

Authentication is handled using Supabase Auth.

Supported authentication methods currently include:

- Email OTP;
- Google Sign-In.

RestroPulse uses passwordless authentication as its primary authentication model.

Authentication answers:

> **Who is the user?**

Restaurant membership separately answers:

> **Which restaurant can the user access, and what are they allowed to do there?**

These two concepts must remain separate.

---

# 6. Application Access Flow

The intended application launch flow is:

```text
App Launch
    ↓
Onboarding check
    ↓
Authentication check
    ↓
User authenticated?
    ├── No → Authentication Screen
    │
    └── Yes
          ↓
      Restaurant membership check
          ↓
      Active membership?
          ├── Yes
          │     ↓
          │  Load restaurant context
          │     ↓
          │  Main Application
          │
          └── No
                ↓
          Pending join request?
                ├── Yes → Waiting for Approval
                │
                └── No → Restaurant Access Screen
```

The Restaurant Access screen gives two choices:

```text
Create Restaurant
        OR
Join Restaurant
```

---

# 7. Restaurant Access Roles

RestroPulse Phase 1 has two restaurant roles:

## Owner

The Owner has full control over restaurant-owned data.

The Owner can:

- view restaurant data;
- add records;
- edit records;
- delete records;
- manage menu;
- manage menu categories;
- manage sales;
- manage expenses;
- manage expense categories;
- manage wastage;
- edit restaurant information;
- manage Viewer access;
- approve or decline join requests;
- generate (or regenerate) and disable the restaurant join code;
- remove a Viewer;
- transfer ownership to a Viewer;
- delete the restaurant.

## Viewer

A Viewer gets **read-only access to restaurant-owned information**.

The Viewer can:

- view Dashboard;
- view Sales;
- view Expenses;
- view Menu;
- view Wastage;
- view Reports;
- view analytics and insights.

The Viewer cannot:

- add restaurant data;
- edit restaurant data;
- delete restaurant data;
- change restaurant settings;
- manage categories;
- manage restaurant members;
- approve access requests.

A Viewer may still update information belonging personally to them, such as:

- name;
- phone;
- avatar;
- other personal account information.

---

# 8. Client and Backend Authorization

Role restrictions are enforced in two places.

## Flutter client

The frontend provides permission-aware UX.

For example, when the current role is Viewer:

- Add FAB buttons are hidden;
- Edit buttons are hidden or disabled;
- Delete actions are unavailable;
- Owner-only screens are inaccessible.

**Current build:** Members & Access, Menu, and Sales hide owner actions from viewers. Expenses and Wastage still use mock data. RLS blocks viewer writes server-side.

## Backend

Supabase Row Level Security provides actual authorization.

The client is not considered a security boundary.

Conceptually:

```text
Owner:
SELECT  ✓
INSERT  ✓
UPDATE  ✓
DELETE  ✓

Viewer:
SELECT  ✓
INSERT  ✗
UPDATE  ✗
DELETE  ✗
```

for restaurant-owned records.

---

# 9. Restaurant Creation

When a user chooses **Create Restaurant**, RestroPulse creates:

```text
Restaurant
+
Owner Membership
```

The creator automatically becomes the restaurant Owner. This happens in one database function, `create_restaurant`, which also rejects the call if the user already belongs to a restaurant. A logo, if picked, is uploaded right after.

Default expense categories are **not** created per restaurant: they are meant to be shared RestroPulse "system" categories (see §27). The join code is also not created here; the Owner generates it from Members & Access.

Restaurant information stored in the database:

- restaurant name (required);
- business phone (optional);
- address;
- country (`country_code`);
- currency (`currency_code`);
- timezone;
- restaurant logo (`logo_path`, Supabase Storage);
- active flag.

The join code lives in its own table (§38).

There is no business email or city: the address covers the city, and nothing needs a separate email (decided 2026-12-04, §50).

---

# 10. Global Currency Support

RestroPulse is intended for global use.

Currency is therefore stored at the restaurant level using a standard currency code.

Examples:

```text
NPR
USD
GBP
EUR
AUD
CAD
JPY
```

During setup the Owner first picks the restaurant's **country** from a searchable list (`assets/data/countries.json`, documented in [docs/COUNTRY_DATA.md](docs/COUNTRY_DATA.md)). The currency is suggested from that country's default:

```text
Nepal → NPR
United States → USD
United Kingdom → GBP
Germany → EUR
Australia → AUD
```

The app does not detect the country or currency from the device locale.

On Create Restaurant the Owner can change the suggestion with a searchable picker (the country's own currencies first, then every currency in the country list).

**The currency is locked once the restaurant exists.** Changing it later would relabel every past amount without converting it. Profile shows it read-only ("Set when your restaurant was created").

RestroPulse does not need to convert restaurant transactions using live foreign-exchange rates.

A restaurant operating in USD records and analyzes its business in USD.

---

# 11. Restaurant Timezone

Every restaurant has a configured timezone.

Examples:

```text
Asia/Kathmandu
America/New_York
Europe/London
Asia/Tokyo
```

The timezone determines what RestroPulse considers:

- today;
- yesterday;
- week;
- month;
- report periods;
- order dates;
- dashboard boundaries.

RestroPulse must not use the Supabase server timezone to determine business-day boundaries.

Create Restaurant suggests the device's timezone and lets the Owner pick another (useful when setting up from a different country). The database validates it against the IANA list.

**The timezone is locked once the restaurant exists**, because it moves every "today" boundary. All analytics functions take period boundaries as dates in the restaurant's timezone.

For Phase 1:

> A business day is the restaurant's normal local calendar day from local midnight to local midnight.

---

# 12. Main Application Navigation

The main application currently uses five primary navigation sections:

```text
Dashboard
Sales
Expenses
Menu
Reports
```

Additional functionality includes:

- Wastage;
- Profile;
- Restaurant Settings;
- Members & Access;
- Notifications (backend only so far: no in-app inbox screen yet);
- Help & Support.

---

# 13. Dashboard / Restaurant Pulse

The Dashboard is intended to answer:

> **How healthy is my restaurant right now?**

It provides a high-level operational snapshot.

Possible dashboard information includes:

- Restaurant Pulse score;
- today's revenue;
- today's orders;
- average order value;
- estimated profit;
- food-cost percentage;
- sales health;
- profitability status;
- cost warnings;
- important insights.

The Dashboard does not own independent transactional data.

Its values should be calculated from:

```text
Orders
Order Items
Expenses
Menu data
Wastage
```

---

# 14. Restaurant Pulse

Restaurant Pulse is the high-level health indicator for the restaurant.

It is intended to summarize multiple areas of restaurant performance into an understandable score or health state.

Example:

```text
Restaurant Pulse
84 / 100
Excellent Health
```

Possible contributing signals may eventually include:

- sales performance;
- profitability;
- food cost;
- expenses;
- menu performance;
- wastage.

The score is computed in the database by `get_dashboard_snapshot`, which returns `pulse_score`, `pulse_health`, `pulse_change` (against the previous period) and `pulse_data_status` (whether there is enough data). The algorithm should be versioned if it changes.

Restaurant Pulse is **derived data**, not a manually editable database record.

---

# 15. Sales Module

RestroPulse sales are **order-based**.

The application does not store only one daily revenue total.

Every sale is represented as an individual order containing one or more items.

Example:

```text
Order #1042

Chicken Momo ×2
Coke ×1
Fresh Mint Lemonade ×1
```

This design enables much richer restaurant analytics.

---

# 16. Sales Entry Modes

There are two primary manual entry workflows.

## Single Order Entry

This behaves somewhat like a lightweight POS.

The restaurant records an order while normal restaurant operations are occurring.

```text
Customer places order
        ↓
Add items
        ↓
Select quantities
        ↓
Select order channel
        ↓
Apply optional discount
        ↓
Save Order
```

## Batch Entry

Batch Entry is intended for restaurants that do not want to use RestroPulse continuously during service.

At the end of the day, they can enter all orders one by one in one session.

Example:

```text
Order 1
  Item A
  Item B

Order 2
  Item C

Order 3
  Item A
  Item D
```

Batch Entry still creates normal individual orders.

There is no separate "batch sale" transactional model.

---

# 17. Future AI-Assisted Sales Entry

A future capability may reduce manual entry using AI/OCR.

Possible inputs include:

- printed bills;
- handwritten order notebooks;
- photographed order sheets;
- receipt images;
- imported POS records.

Example:

```text
Photograph notebook
        ↓
AI/OCR extracts text
        ↓
RestroPulse creates draft orders
        ↓
User reviews extracted data
        ↓
User confirms
        ↓
Normal Orders + Order Items saved
```

AI is therefore another **input method**, not a separate sales model.

The final authoritative records remain regular Orders and Order Items.

---

# 18. Orders

Each Order represents one customer order.

Core concepts include:

- restaurant;
- visible order number;
- order time;
- order channel;
- discount;
- optional notes.

Supported Phase 1 channels include:

```text
Dine-in
Takeaway
Delivery
```

Orders have a restaurant-specific sequential display number. `create_order` / `create_orders_batch` assign it as the restaurant's highest number + 1, and the app shows it zero-padded.

Examples:

```text
#0041
#0042
#0043
```

Internally, the database still uses its normal unique identifier.

Each order also stores `subtotal`, `discount_amount` and `total_amount` (the database checks that the discount is not above the subtotal and that total = subtotal − discount), the order time (`ordered_at`) and who recorded it.

---

# 19. Order Items

Each Order contains one or more Order Items.

An Order Item stores the historical economics of the item when it was sold.

Important snapshots include:

- menu item reference;
- item name at time of sale;
- quantity;
- unit selling price;
- estimated unit cost (optional);
- line total (checked to equal quantity × unit price).

Example:

```text
Chicken Burger
Quantity: 2
Unit price: $10
Unit cost: $4
```

If Chicken Burger later changes to:

```text
Price: $12
Cost: $5
```

the historical order must continue showing:

```text
Price: $10
Cost: $4
```

This prevents historical reports from changing when the current menu changes.

---

# 20. Menu Module

The Menu module maintains the restaurant's current sellable menu.

Each Menu Item includes concepts such as:

- name;
- category;
- selling price;
- estimated cost (optional);
- optional image;
- optional description;
- available flag (temporarily off the menu, e.g. sold out);
- active flag (soft deletion, §22).

Menu item names must be unique inside the same restaurant.

Different restaurants may use the same menu item names.

---

# 21. Menu Categories

Restaurants organize Menu Items into categories.

Examples:

```text
Momo
Burgers
Pizza
Drinks
Snacks
```

Owners may create and manage categories, and order them (`sort_order`). Category names are unique within the restaurant.

Deleting a category that still has items is allowed: its items become **uncategorized** (`category_id` set to null) and stay on the menu. The Menu screen shows them under an "Uncategorized" group (decided 2026-12-04; to build when Menu is wired to the backend).

---

# 22. Menu Item Deletion

Menu Items use **soft deletion**.

This is important because historical orders may reference that item.

Deleting the current menu item should therefore not destroy historical sales.

Conceptually:

```text
Menu Item removed from active menu
        ↓
Hidden from new-order selection
        ↓
Historical orders remain intact
```

---

# 23. Menu Performance

Menu Performance is derived from Orders and Order Items.

RestroPulse can calculate metrics such as:

- units sold;
- revenue;
- estimated historical cost;
- contribution;
- orders containing item;
- food-cost percentage;
- contribution per unit;
- menu performance status.

Example formulas:

```text
Units Sold
= SUM(order item quantity)
```

```text
Revenue
= SUM(quantity × historical unit price)
```

```text
Historical Cost
= SUM(quantity × historical unit cost)
```

```text
Contribution
= Revenue - Historical Cost
```

---

# 24. Best Seller

Best Seller is not stored permanently on the Menu Item.

It is calculated for the selected reporting period.

Conceptually:

```text
Best Seller
= Menu Item with highest units sold
```

The Best Seller can therefore differ depending on the period.

Example:

```text
1 Month → Chicken Momo
3 Months → Chicken Burger
1 Year → Pizza
```

---

# 25. Most Profitable Item

Most Profitable is similarly derived.

Conceptually:

```text
Most Profitable
= Menu Item with highest contribution
```

It is period-dependent and should not be stored as a permanent menu property.

---

# 26. Expense Module

The Expense module records restaurant operating expenses.

Each Expense contains concepts such as:

- amount (greater than zero);
- category;
- description (required);
- date and time;
- fixed/variable type (§28);
- optional notes;
- optional receipt.

Expenses belong to the restaurant.

---

# 27. Expense Categories

RestroPulse provides useful expense categories automatically when a restaurant is created.

Suggested defaults include:

```text
Ingredients / Stock      variable
Salaries / Wages         fixed
Rent                     fixed
Electricity              variable
Water                    variable
Gas                      variable
Packaging                variable
Delivery Fees            variable
Marketing                variable
Repairs & Maintenance    variable
Equipment                fixed
Cleaning Supplies        variable
Internet / Phone         fixed
Miscellaneous            variable
```

These 14 are shared RestroPulse **system categories** (`is_system = true`, no restaurant): every restaurant sees them, and users cannot edit or delete them. They are seeded by migration `20261204000000_expense_type_per_expense_and_system_categories.sql`. The app's mock list switches to them when Expenses is wired to the backend.

Owners may also create custom categories, which belong to their restaurant.

Examples:

```text
Vegetables
Seafood
Staff Transport
Pest Control
Bakery Supplies
```

Category names must be unique within the restaurant.

An Expense Category cannot be deleted while Expenses reference it.

---

# 28. Fixed vs Variable Expenses

Expense Categories may define a default classification:

```text
fixed
variable
```

For example:

```text
Rent → fixed
Salaries → fixed
Ingredients → variable
Gas → variable
```

This is only a suggested default. Each Expense stores its own classification (`expenses.expense_type`): when an expense is saved without one, the database copies the category's type, and the Owner may override it. Changing a category's type later never rewrites past expenses. `get_expenses_by_category` groups by category **and** the expense's own type, so an overridden expense appears as its own row.

---

# 29. Expense Receipts

An Expense may optionally contain a receipt image.

The database stores a reference/path to the receipt.

The actual image is stored through Supabase Storage.

---

# 30. Wastage Module

RestroPulse allows restaurants to record wastage and food-loss events.

A Wastage Entry includes:

- item name;
- estimated monetary loss;
- reason;
- optional quantity;
- optional measurement unit;
- date;
- optional notes.

Phase 1 keeps `item_name` as free text.

This is deliberate because wastage may involve ingredients or stock that are not Menu Items.

Examples:

```text
Tomatoes
Chicken breast
Milk
Cooking oil
Prepared momo
Bread
```

---

# 31. Wastage Reasons

Supported reasons include:

```text
Overproduction
Expired
Preparation Mistake
Customer Return
Damaged
Other
```

Possible quantity units include:

```text
kg
g
pcs
portions
litres
other
```

When quantity is supplied, the unit must also be supplied (the database enforces the pair).

"Staff Meal" is not a reason: the database has no such value, and the app's form already hides the leftover `staffMeal` option.

---

# 32. Wastage Analytics

Analytics are derived from Wastage Entries.

Examples include:

- total wastage value;
- wastage trend;
- top wasted item;
- main wastage reason;
- wastage reason distribution;
- change compared with previous periods.

These metrics should not be stored as independent editable data.

---

# 33. Reports

Reports provide historical business analysis.

Supported report periods currently include:

```text
1 Month
3 Months
6 Months
1 Year
```

Reports may include:

- total revenue;
- total expenses;
- estimated food cost;
- estimated gross profit;
- estimated net contribution/profit;
- order count;
- average order value;
- revenue trends;
- expense trends;
- sales-channel breakdown;
- menu performance;
- wastage performance;
- previous-period comparisons;
- operational insights.

Reports are **read models derived from transactional data**.

There is no need for a primary editable `reports` table.

---

# 34. Dashboard and Reports Data Philosophy

The primary sources of truth are:

```text
Orders
Order Items
Menu Items
Expenses
Wastage Entries
```

From these, RestroPulse derives:

```text
Dashboard metrics
Reports
Best Seller
Most Profitable
Revenue trends
Expense trends
Menu analytics
Wastage analytics
Average Order Value
Food Cost %
Profit
Restaurant Pulse
Insights
```

This avoids storing duplicated totals that could become inconsistent.

---

# 35. Notifications

Phase 1 supports persistent in-app notifications.

A Notification belongs to a user and may optionally relate to a restaurant or another entity.

Initial notification events include:

```text
Join request received
Join request approved
Join request declined
Viewer access removed
Ownership transferred
```

These are created by the database functions themselves (approve, decline, remove, transfer). The app has no notification inbox yet.

Future business notifications may include:

```text
High food cost
Unusual expense increase
High wastage
Menu performance warning
Report ready
```

---

# 36. Push Notifications

Phase 1 also supports push-notification infrastructure.

A user may have multiple devices.

For example:

```text
User
├── iPhone
├── Android phone
└── Tablet
```

Each device registers a push token.

Push tokens are separate from Notification records. They are stored in `user_devices` (token, platform `ios`/`android`, active flag). Sending pushes is not built yet.

Conceptually:

```text
Something happens
      ↓
Notification record created
      ↓
Recipient devices located
      ↓
Push sent
      ↓
User opens RestroPulse
      ↓
Notification/deep-link destination opened
```

---

# 37. Join Request Notification Example

```text
Viewer enters restaurant join code
        ↓
Join Request created
        ↓
Owner receives notification
        ↓
Owner approves request
        ↓
Viewer Membership created
        ↓
Viewer receives approval notification
        ↓
Viewer enters Main Application
```

---

# 38. Restaurant Join Code

Each restaurant has one active join code during Phase 1.

The code is stored in `restaurant_join_codes` (one row per restaurant).

The Owner may:

- copy the code;
- generate or regenerate the code;
- disable the code.

Regenerating the code invalidates the previous one; a disabled code cannot be used until the Owner generates one again.

Entering a valid code does **not** automatically give restaurant access.

It only allows the user to submit a join request.

Owner approval is still required.

---

# 39. Profile

Each authenticated user has a RestroPulse Profile.

Profile information includes:

- full name;
- phone;
- avatar.

Authentication email remains authoritative in Supabase Auth rather than being duplicated as the authoritative email in Profile.

Profile information belongs to the user.

Both Owner and Viewer may manage their own personal profile.

A profile row is created automatically when the auth user is created (`handle_new_user`).

There is no password to change: sign-in is passwordless (the old Change Password screen was removed on 2026-12-04).

---

# 40. Core Persistent Entities

RestroPulse Phase 1 currently contains **14 application tables**.

## Identity & Access

```text
profiles
restaurants
restaurant_memberships
restaurant_join_requests
restaurant_join_codes
```

## Menu & Sales

```text
menu_categories
menu_items
orders
order_items
```

## Expenses

```text
expense_categories
expenses
```

## Wastage

```text
wastage_entries
```

## Notifications

```text
notifications
user_devices
```

Additionally:

```text
auth.users
```

is owned and managed by Supabase Auth.

---

# 41. High-Level Entity Relationships

```text
AUTH USER
    │
    ▼
PROFILE
    │
    ├──────── RESTAURANT MEMBERSHIP
    │                │
    │                ▼
    │           RESTAURANT
    │                │
    │                ├── MENU CATEGORIES
    │                │       └── MENU ITEMS
    │                │                └── ORDER ITEMS
    │                │
    │                ├── ORDERS
    │                │       └── ORDER ITEMS
    │                │
    │                ├── EXPENSE CATEGORIES
    │                │       └── EXPENSES
    │                │
    │                ├── WASTAGE ENTRIES
    │                │
    │                ├── JOIN REQUESTS
    │                ├── JOIN CODE
    │                │
    │                └── NOTIFICATIONS
    │
    ├── JOIN REQUESTS
    ├── NOTIFICATIONS
    └── USER DEVICES (push tokens)
```

---

# 42. Phase 1 Business Rules

The major confirmed rules are:

1. One user may belong to at most one restaurant.
2. Restaurants do not have branches in Phase 1.
3. Restaurant roles are Owner and Viewer.
4. Owners have full restaurant CRUD access.
5. Viewers have restaurant read-only access.
6. Both roles may edit their own personal profile.
7. A join request must be approved before Viewer membership exists.
8. One active restaurant join code exists per restaurant.
9. Currency belongs to the restaurant.
10. Timezone belongs to the restaurant.
11. "Today" means the restaurant's local day.
12. Sales are always order-based.
13. Batch Entry still creates individual orders.
14. Every Order contains at least one Order Item.
15. Order Items preserve historical name, price, and cost.
16. Order numbers are sequential and restaurant-specific.
17. Menu Item names are unique per restaurant.
18. Menu Items use soft deletion.
19. Deleting a Menu Category leaves its items uncategorized; they stay on the menu.
20. RestroPulse provides 14 shared system Expense Categories.
21. Restaurants may create additional custom Expense Categories.
22. Expense Categories cannot be deleted while referenced by Expenses.
23. Wastage Item names remain free text in Phase 1.
24. Notifications and device push tokens are separate concepts.
25. Analytics are derived rather than stored as editable records.
26. Each Expense stores its own fixed/variable type, defaulted from its category.
27. Currency and timezone are chosen at restaurant setup and locked afterwards.

---

# 43. Data Ownership

RestroPulse divides data into three major ownership categories.

## User-owned

```text
Profile
User Devices (push tokens)
Personal Notification State
```

## Restaurant-owned

```text
Restaurant
Menu Categories
Menu Items
Orders
Order Items
Expense Categories
Expenses
Wastage
Restaurant-related notifications
```

## Membership/access-owned

```text
Restaurant Membership
Restaurant Join Request
Restaurant Join Code
Role
Access lifecycle
```

This separation is important for authorization and RLS.

---

# 44. Backend Architecture Direction

The intended application architecture follows:

```text
Flutter Widget
     ↓
Cubit / Bloc
     ↓
Use Case
     ↓
Repository
     ↓
Remote Data Source
     ↓
Supabase
```

Datasources return raw Supabase data; repositories wrap every call in `runTask`, turn the data into entities and map errors to typed failures. The full conventions are in [AGENTS.md](AGENTS.md).

Authentication and restaurant access already follow it. Operational modules replace their mock data using the same structure, with `features/restaurant_access` as the reference.

---

# 45. Application Bootstrap

After authentication, RestroPulse must resolve restaurant access before allowing the user into the operational application.

Conceptually:

```text
Supabase Session
      ↓
Restaurant Access Check
      ↓
Membership exists?
      ├── Yes → retrieve restaurant + role
      │           ↓
      │       Application Ready
      │
      └── No
            ↓
      Pending Join Request?
            ├── Yes → Waiting
            └── No → Restaurant Access
```

For Phase 1, because one user can belong to only one restaurant, this lookup remains simple.

---

# 46. Current Implementation Status

**Backend (Supabase), built:**

- all 14 tables with constraints, indexes and RLS;
- profile creation on sign-up;
- restaurant creation, join codes, join requests (request, approve, decline), Viewer removal, ownership transfer, restaurant deletion;
- order creation, single and batch, with historical price/cost snapshots;
- per-expense fixed/variable type and the 14 system expense categories;
- Storage buckets and rules for logos, avatars and receipts;
- notifications written by the access functions;
- read functions for every analytics area (§47).

**App, wired to the backend:**

- Email OTP and Google sign-in, session restore, sign-out;
- onboarding (stored locally);
- restaurant access check and redirects;
- choose country, create restaurant (logo, currency and timezone pickers), join by code, waiting for approval;
- Members & Access (members, pending requests, join code).
- Menu item and category management, with period-based item performance, summary highlights, and detailed sales and historical contribution. Photo uploads remain pending.
- Sales today, history, single-order and batch entry, and read-only saved-order details. The app currently groups sales using the device's time zone.

**App, still on mock data:**

- Dashboard and Restaurant Pulse;
- Expenses and expense categories;
- Wastage;
- Reports;
- Edit Restaurant, Personal Information, Help & Support, Report a Problem.

Profile's member counts and currency already come from the backend.

**Not built in the app yet:** push sending, a notification inbox screen, and editing or deleting saved orders.

---

# 47. Screens and Backend Functions

Every route is in `lib/src/app/routing/app_route.dart`. This is what each screen should read from once it is wired; ✅ marks screens already on the backend.

| Area | Screens (routes) | Backend |
|------|------------------|---------|
| Launch | Splash, Onboarding | ✅ local only |
| Auth | Auth `/auth`, Verify OTP `/verify-otp` | ✅ Supabase Auth |
| Access | Restaurant Access, Choose Country, Create Restaurant, Join Restaurant | ✅ `create_restaurant`, `resolve_restaurant_join_code`, `request_restaurant_join_by_code`, Storage |
| Members | Members & Access `/profile/members-access` | ✅ `get_restaurant_members_access`, `generate_/disable_restaurant_join_code`, `approve_/decline_join_request`, `remove_restaurant_viewer` |
| Dashboard | Dashboard `/dashboard` | `get_dashboard_snapshot` |
| Sales | Sales, Sales History, Add Order, Batch Entry, Order Details | `get_sales_summary`, `get_sales_trend`, `get_sales_by_channel`, `create_order`, `create_orders_batch`, `orders`/`order_items` tables |
| Expenses | Expenses, History, Add, Details, Category Details, Categories | `get_expense_summary`, `get_expenses_by_category`, `expenses`/`expense_categories` tables, `clear_expense_receipt_path` |
| Menu | Menu, Add Item, Item Details, Categories | ✅ `get_menu_performance_summary`, `get_menu_items_performance`, `get_menu_item_performance_detail`, `menu_items`/`menu_categories` tables |
| Wastage | Wastage, History, Record, Details | `get_wastage_summary`, `get_wastage_by_reason`, `wastage_entries` table |
| Reports | Reports `/reports` | `get_report_overview`, `get_report_revenue_expense_trend`, `get_report_drivers` |
| Profile | Profile, Edit Restaurant, Personal Information | `profiles`/`restaurants` tables, `clear_own_avatar_path`, `clear_restaurant_logo_path`, `transfer_restaurant_ownership`, `delete_owned_restaurant` |
| Support | Help & Support, Report a Problem | none yet (mock) |

Parameters and return shapes for each function are in [supabase/RestroPulse_RPC_Reference.md](supabase/RestroPulse_RPC_Reference.md).

---

# 48. Future Opportunities

Potential later additions include:

## AI-assisted order capture

- bill scanning;
- handwritten notebook recognition;
- receipt/order OCR;
- automatic menu-item matching.

## Advanced restaurant insights

- unusual expense detection;
- pricing recommendations;
- menu optimization;
- wastage alerts;
- margin deterioration warnings.

## Additional operational capabilities

- restaurant branches;
- multiple restaurant ownership;
- inventory;
- ingredients;
- recipes;
- supplier management;
- payment integrations;
- POS integrations;
- accounting integrations.

These should only be introduced when they improve the core RestroPulse purpose rather than making the product unnecessarily complex.

---

# 49. Product Definition

RestroPulse can be summarized as:

> **A mobile-first restaurant performance and analytics platform that lets restaurant owners record operational data such as orders, expenses, menu economics and wastage, then transforms that information into understandable performance metrics, reports, insights and actionable business decisions.**

The objective is not simply to tell a restaurant owner:

> “You made $10,000 this month.”

The objective is to help them understand:

> “You made $10,000, these items generated most of it, this item has strong demand but weak margins, ingredient costs are increasing, wastage rose compared with last month, and these are the areas that deserve attention.”

That is the core value proposition of **RestroPulse**.

---

# 50. Decisions

Product calls, newest first. When a new rule conflicts with the build, add it here and fix the build or this document in the same change.

**2026-12-04**

| # | Question | Decision | Where it lives |
|---|----------|----------|----------------|
| 1 | Delete a menu category that still has items? | Allowed; items become uncategorized and stay on the menu | Database already does this (`on delete set null`); Menu screen needs an "Uncategorized" group when wired (§21) |
| 2 | Fixed/variable per expense or per category? | Per expense, defaulted from the category, Owner can override | `expenses.expense_type` + insert trigger, `get_expenses_by_category` (§28) |
| 3 | Default expense categories | The 14 in §27, as shared system categories | Seeded by migration (§27) |
| 4 | Restaurant business email and city | Not stored; removed from Edit Restaurant | §9 |
| 5 | Change currency? | At setup only, with a picker; locked afterwards | Create Restaurant screen (§10) |
| 6 | Change timezone? | Shown at setup with the device's as default, editable there; locked afterwards | Create Restaurant screen (§11) |
| 7 | Change Password screen | Removed (sign-in is passwordless) | §39 |
