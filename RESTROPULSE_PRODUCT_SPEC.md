# RestroPulse
## Product & Application Documentation

**Product:** RestroPulse  
**Platform:** Mobile application  
**Frontend:** Flutter  
**Backend:** Supabase / PostgreSQL  
**Release strategy:** Global  
**Current stage:** Backend schema, RLS and functions are built. Authentication, restaurant access, Menu management, and Sales entry and history are wired to Supabase.
**Last checked against the code and migrations:** 2026-12-04

This is the single product and application spec for RestroPulse. Where the product intent and the current build differ, the section says so. **§50 Decisions** records product calls and when they were made. Engineering conventions live in [CLAUDE.md](CLAUDE.md); UI tokens in [DESIGN.md](DESIGN.md); backend functions in [supabase/RestroPulse_RPC_Reference.md](supabase/RestroPulse_RPC_Reference.md).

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

**Current build:** Members & Access, Menu, Sales and Costs hide owner actions from viewers. RLS blocks viewer writes server-side.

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

An approved restructure of this navigation (Home, Sales, Costs, Menu, Insights) is described in §51; it is not built yet.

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

These 14 are shared RestroPulse **system categories** (`is_system = true`, no restaurant): every restaurant sees them, and users cannot edit or delete them. They are seeded by migration `20261204000000_expense_type_per_expense_and_system_categories.sql`. The app reads them from the table (Costs, 2026-12-05).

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

Datasources return raw Supabase data; repositories wrap every call in `runTask`, turn the data into entities and map errors to typed failures. The full conventions are in [CLAUDE.md](CLAUDE.md).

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
- Storage buckets and rules for logos, avatars, receipts and dish photos (`menu-images`, public read, owner-only writes in the restaurant's folder; migration `20261209000000_menu_images.sql`, local only);
- notifications written by the access functions;
- read functions for every analytics area (§47).

**App, wired to the backend:**

- Email OTP and Google sign-in, session restore, sign-out;
- onboarding (stored locally);
- restaurant access check and redirects;
- choose country, create restaurant (logo, currency and timezone pickers), join by code, waiting for approval;
- Members & Access (members, pending requests, join code).
- Menu item and category management, with period-based item performance, summary highlights, and detailed sales and historical contribution. Dish photos: picked in the dish form, shrunk on the phone to a 720 px photo and a 240 px thumbnail (JPEG), stored as `<restaurant>/<item>/<time>.jpg` and `…_thumb.jpg` in `menu-images`; the Menu highlight cards load the 720 px photo, every list and badge (including the dish screen's hero card, which has no large banner) the thumbnail; replacing or removing deletes the old files.
- Sales today, history, single-order and batch entry, and saved-order details that owners can edit or delete (`update_order`, `delete_order`), all on the restaurant's timezone (`get_restaurant_context` gives the restaurant's current date; totals, channels and trend come from the sales functions; orders are paged with `get_orders_page`).
- Costs: Expenses | Wastage on one tab over the shared period (1M by default), with totals, a breakdown by category or reason, fixed vs variable, and the period's entries paged; add, edit and delete both; expense categories (shared system ones plus the restaurant's own; one in use cannot be deleted). Expense dates are placed on the restaurant's clock by `save_expense`.
- Money in Menu, Sales, Expenses, Wastage, Dashboard and Reports shows the restaurant's currency symbol (from `get_restaurant_context`), not a fixed "Rs".

**App, still on mock data:**

- Email support (Help & Support says it is coming; Report a problem works).

**Terms of service and Privacy policy** are real screens (`core/shared/legal/`: `terms_of_service.dart`, `privacy_policy.dart`, shown by `LegalDocumentScreen`; routes `terms` and `privacy`), opened from Profile > Support and from the sign-in footer, reachable signed in or out. The wording is a **draft written from what the app does**, to be reviewed by a lawyer before release. Before release: replace the placeholder `SupportContact.email` (`support@restropulse.example`) and company name, confirm governing law and courts (draft says Nepal), name the hosting region and backup retention (all marked `TODO(release)`). Keep both texts in step with the app: new data, a new provider (analytics, crash reporting, push) or a change to who sees what must be written there first.

Profile's member counts and currency already come from the backend.

**Not built in the app yet:** push sending and a notification inbox screen.

---

# 47. Screens and Backend Functions

Every route is in `lib/src/app/routing/app_route.dart`. This is what each screen should read from once it is wired; ✅ marks screens already on the backend.

| Area | Screens (routes) | Backend |
|------|------------------|---------|
| Launch | Splash, Onboarding | ✅ local only |
| Auth | Auth `/auth`, Verify OTP `/verify-otp` | ✅ Supabase Auth |
| Access | Restaurant Access, Choose Country, Create Restaurant, Join Restaurant | ✅ `create_restaurant`, `resolve_restaurant_join_code`, `request_restaurant_join_by_code`, Storage |
| Members | Members & Access `/profile/members-access` | ✅ `get_restaurant_members_access`, `generate_/disable_restaurant_join_code`, `approve_/decline_join_request`, `remove_restaurant_viewer` |
| Home | removed (§50 #15) | Pulse and alert on Insights (`get_dashboard_snapshot`); today's top dishes on Sales (`get_menu_items_performance`) |
| Sales | Sales, Sales History, Add Order, Batch Entry, Order Details | ✅ `get_restaurant_context`, `get_sales_summary`, `get_sales_trend`, `get_sales_by_channel`, `get_orders_page`, `menu_items` table (sellable items), `create_order`, `create_orders_batch` |
| Costs · Expenses | Costs tab (Expenses side), Add/Edit Expense, Expense Details, Expense Categories | ✅ `get_expense_summary`, `get_expenses_by_category`, `get_expenses_page`, `save_expense`, `expenses` (delete) / `expense_categories` tables. receipt photos in the private `receipts` bucket (`<restaurant id>/<expense id>.<ext>`, 1 MB) with `expenses.receipt_path`, `clear_expense_receipt_path` to remove |
| Menu | Menu, Add Item, Item Details, Categories | ✅ `get_menu_performance_summary`, `get_menu_items_performance`, `get_menu_item_performance_detail`, `menu_items`/`menu_categories` tables |
| Costs · Wastage | Costs tab (Wastage side), Record/Edit Wastage, Wastage Details | ✅ `get_wastage_summary`, `get_wastage_by_reason`, `wastage_entries` table |
| Insights | Insights `/insights` | ✅ `get_report_overview` (profit breakdown, health), `get_report_drivers` (what stood out). `get_report_revenue_expense_trend` is not used yet |
| Profile | Profile, Edit Restaurant, Personal Information | ✅ `restaurants` (name, phone, address, logo; owners only) and `profiles` (full name, phone, avatar) tables; private `restaurant-logos` and `avatars` buckets shown by signed links (1 hour). `transfer_restaurant_ownership`, `delete_owned_restaurant` and removing a logo or avatar are not in the app yet |
| Support | Help & Support, Report a Problem | ✅ `support_reports` table (insert only; sender and restaurant filled in by the database; migration `20261208000000_support_reports.sql`, local only). Reports are read in the Supabase dashboard |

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
| 8 | Expenses and Wastage navigation | One **Costs** tab with an Expenses \| Wastage switch | §51 |
| 9 | Tab names | Dashboard → **Home**, Reports → **Insights** | §51 |
| 10 | Period options | Same everywhere: Today, 7D, 1M, 3M, 1Y, Custom; each screen picks its default | §51 |
| 11 | UI redesign scope | Restructure (§51) plus a new visual direction, chosen from mockups before building | §51, DESIGN.md once chosen |
| 12 | Redesign approach | Start the app UI from scratch (current screens are not a constraint). Claude owns the design; references to food/delivery apps are flavour only, the app stays an analytics platform | §51 |
| 13 | Screens kept as they are | Auth and Onboarding keep their current design (small pre-release tweaks only). Splash may be improved | §51 |
| 14 | Bottom navigation style | Floating white pill bar with a sliding selected pill and a page-colour fade behind it, same as the saas app's `AppBottomNavBar` | §51, DESIGN.md |
| 15 | Home tab (2026-12-05) | Removed: it only repeated other tabs. Tabs are Sales · Costs · Menu · Insights · Profile and the app opens on Sales (Today). The Pulse and the alert worth a look move to the top of Insights; today's top dishes move to Sales (Today only); Profile becomes the last tab, so tab headers have no avatar. Recording stays on each tab's header button | §51 |
| 16 | Replaced photos (2026-12-05) | A dish, restaurant logo or profile keeps one photo (full + thumbnail) in Storage. Changing or removing it deletes the old files; a change that fails part-way removes what it uploaded, so nothing is left behind. Deleting a dish hides it (past orders still refer to it) and deletes its photo; past sales show the placeholder for it | Rollout #11, `photo_storage_extension.dart` |
| 17 | Account deletion (2026-12-05) | Anyone can delete their account from Personal information (type DELETE to confirm). A viewer's records stay with the restaurant without their name. An owner's restaurant is deleted with them, with all its data and files, and its viewers lose access; the backend's `transfer_restaurant_ownership()` is not offered in the app yet | `delete_my_account()`, migration `20261210000000` |
| 18 | Editing and deleting saved orders (2026-12-05) | Owners can edit a saved order (dishes, quantities, channel, discount, note) or delete it from Order details; viewers cannot. Dishes already on the order keep the price and cost they were sold at; dishes added while editing take today's menu price. The order number and time never change. Deleting is permanent (confirm step) | `update_order()`, `delete_order()`, migration `20261211000000` |

---

# 51. Navigation and screen restructure

> **Status: structure approved by the owner on 2026-12-04 (§50 #8–11); not built yet.** The visual direction is still to be designed. Once built, fold this into §12 and keep only what still describes the app.

## Why

The app works but feels scattered:

1. Every tab spends its top area on the same big logo header, then repeats a second title below it.
2. Screens don't lead to each other: Dashboard numbers aren't tappable; each tab is an island.
3. The same information appears in several places: Sales Today vs Sales History, Dashboard vs Reports, Menu management mixed with Menu analytics.
4. The main daily job (recording a sale) takes four steps.
5. Each screen has its own period options (Sales 1W–1Y, Menu 1M–1Y, Today none).
6. Wastage is only reachable from a Dashboard quick action; menu and expense categories live under Profile.

## Principles

1. **One place per question.** Each screen answers one question (§1). No screen repeats another's numbers in a different layout.
2. **Every number leads somewhere.** Tapping a summary opens the screen that explains it.
3. **Recording is one tap away.** A single Record button on Home; each tab's own + for its own records. Owner only.
4. **One period control everywhere**, same options and behaviour.
5. **Same screen for Owner and Viewer**; the Viewer simply has no add/edit/delete (§7).
6. **Depth of three at most:** tab → detail → edit form.

## New bottom navigation

| Tab | Answers | Replaces |
|-----|---------|----------|
| **Home** | How is the restaurant doing right now, and what needs attention? | Dashboard |
| **Sales** | What did we sell? | Sales + Sales History |
| **Costs** | Where is money going? (Expenses \| Wastage) | Expenses tab + Wastage (no tab today) |
| **Menu** | What is on the menu and how is each item doing? | Menu |
| **Insights** | Are we profitable, and why? | Reports |

Profile opens from a small avatar at the top right of every tab (as today), not from the bottom bar.

## Screen by screen

**Home** (from `get_dashboard_snapshot`)
- Restaurant Pulse (score, health, change) → taps to Insights.
- Today: sales, orders, average order → taps to Sales (period Today).
- This month: revenue, costs, estimated profit → taps to Insights.
- *Needs attention*: short list from real signals (items with `reviewCost`, expenses up vs last period, wastage up) → each opens its screen.
- **Record** button (owner): sheet with Sale, Batch of sales, Expense, Wastage.

**Sales** (one screen, replaces Sales History)
- Period control, default **Today**.
- Summary (total, orders, average, vs previous), trend (hidden for a single day), channels, orders list (paged, grouped by day).
- + → New Order; Batch entry inside the same sheet as today.
- Order → Order details (owners: Edit, Delete).

**Costs** (segmented: Expenses | Wastage)
- Same layout for both: period control, total + change, breakdown (by category / by reason), entries list.
- Expense History and Wastage History merge into this screen.
- + adds an expense or a wastage entry depending on the segment.
- Expense categories are managed from this screen's menu (⋯), not from Profile.

**Menu**
- Management first: item list with search and category chips (including Uncategorized).
- Compact highlights (best seller, most profitable) for the selected period at the top.
- Menu categories are managed from this screen's menu (⋯), not from Profile.
- Item → Item details (pricing, performance, status) → Edit.

**Insights** (from `get_report_overview`, `get_report_revenue_expense_trend`, `get_report_drivers`)
- Profit picture: revenue, food cost, expenses, wastage, estimated profit, vs previous period.
- Revenue vs costs trend.
- What drove it: top items, cost categories, wastage reasons; each taps to its tab.
- Restaurant Pulse explained: which signals raised or lowered the score.

**Profile** (unchanged in content): personal information, restaurant, members & access (owner), help & support, sign out. Loses the two category links.

## Shared patterns (to write into DESIGN.md)

- **Compact header:** screen title on the left, avatar on the right. The full logo only on splash, onboarding and sign-in.
- **Period control:** one widget, options `Today · 7D · 1M · 3M · 1Y · Custom`, all ending on the restaurant's date (`RestaurantContextCubit`). Each screen picks its default (Sales and Home: Today; Costs, Menu, Insights: 1M).
- **Summary card:** one style for "big number + change + 2 small numbers".
- **Empty state:** one style, one primary action (owner) or plain text (viewer).
- **Lists:** one row style per record type, tappable, newest first.

## Routes that change

| Today | After |
|-------|-------|
| `dashboard` | `home` |
| `salesHistory` | removed (Sales period control) |
| `expenses`, `expenseHistory` | `costs` (Expenses segment) |
| `wastage`, `wastageHistory` | `costs` (Wastage segment) |
| `reports` | `insights` |
| `menuCategories`, `expenseCategories` | same screens, opened from Menu / Costs instead of Profile |

## Rollout (each step is its own reviewable change)

1. ✅ Design language in DESIGN.md and `core/theme/` (colours, one font: Plus Jakarta Sans, spacing, radius); shared pieces: `AppBottomNavBar`, `AppPeriodControl` + `AppPeriod`, `AppScreenHeader`, `AppPillButton`, `AppAvatarButton`, `AppSurfaceCard`, `AppSectionHeader`, `AppStatChip` (2026-12-04).
2. ✅ New shell: five tabs (Home, Sales, Costs, Menu, Insights) with the floating bar. Old screens sit in a temporary `LegacyTabFrame` (app/wrappers) until rebuilt. `get_restaurant_context()` now also returns the restaurant name and logo path for headers (migration `20261206000000_restaurant_context_name.sql`, local only).
3. ✅ Sales rebuilt in the new design (2026-12-04): one screen, Today by default, any period via `AppPeriodControl`; `SalesCubit` replaces the Today and History cubits; the `salesHistory` route is gone. Order entry (single and batch), the Record sheet and order details were restyled the same day (`AppPageHeader`, `AppChoicePill`).
4. ✅ Menu rebuilt in the new design (2026-12-05): period control (1M by default, any `AppPeriod`), best seller and most profitable highlights, search and category pills over one dish list. `MenuCubit` uses `AppPeriod`; `MenuAnalysisPeriod` and the old Menu bloc are gone. Dish details take the Menu tab's range (`MenuItemDetailsArgs`). The dish form and Categories screen were restyled the same day (`AppPageHeader`, grouped cards, pill buttons; Categories opens from the Menu tab's "Categories" link).
5. ✅ Splash redesigned (2026-12-05, replaces the round 3 splash the owner did not like): deep green with soft saffron and mint glows, the logo on a white app-icon tile, a saffron heartbeat running across the screen that makes the tile beat and ripple as it passes, "RestroPulse" with "Pulse" in saffron, a one-line tagline and the four tab names at the foot. Still when the phone asks for reduced motion. The old 3-second jump to onboarding and the empty splash bloc were removed: the router leaves the splash once the session knows where to go, but never before 1.2 s after launch (`AppSessionController` holds the status; startup checks run during that time). The native launch screens (iOS `LaunchScreen.storyboard`, Android `launch_background.xml` and `values-v31` splash) are the same deep green (`#01563A`) with no logo, so the Flutter splash fades its logo in without a jump.
6. ✅ Costs built and wired to Supabase (2026-12-05): one `costs` feature replaces the mock `expenses` and `wastage` features; routes live under `/costs` (`costs`, `addExpense`, `expenseDetails`, `expenseCategories`, `addWastage`, `wastageDetails`; `?segment=wastage` opens the Wastage side). New migration `20261207000000_expenses_page_and_save.sql` (`get_expenses_page`, `save_expense`), local only. Receipts are not built yet.
7. ✅ Home built and wired (2026-12-05): `features/home` replaces the mock `dashboard` feature; route `dashboard` is now `home` (`/home`). Today's sales vs yesterday with a 7-day strip, orders, average order and estimated profit; the Pulse score (last 7 days vs the 7 before) with sales, food cost and profit signals; today's top 5 dishes; the one alert worth a look (wording and destination decided in the app from the database's alert code). Home always shows today, so it has no period control. Dish photos moved to `core/shared/widgets/app_dish_thumb.dart` (Menu and Home both use them). **Superseded the same day by #10 below (§50 #15).**
8. ✅ Insights built and wired (2026-12-05): `features/insights` replaces the mock `reports` feature; route `reports` is now `insights` (`/insights`). Estimated profit for the period with a breakdown (sales minus food cost, expenses, wastage) and its change; "How the period looks" shows the four things the Pulse weighs (sales trend, food cost %, profit margin, wastage % of sales), each Good / Watch / High using the Pulse's ranges (the database does not return the Pulse's part scores, so none are shown); "What stood out" turns the top dish, leading channel and expense share into sentences. `LegacyTabFrame` and seven unused old shared widgets were removed: all five tabs are on the new design.
9. ✅ Profile and support restyled and wired (2026-12-05): Profile shows the real restaurant, logo, person and role; Edit Restaurant and Personal Information load and save to Supabase, with logo and photo upload; Report a problem saves to `support_reports`. Expense receipts added to Costs (add, replace, remove in the form; view on the expense). The old colour tokens were removed except a short Auth & Onboarding block in `AppColors` for the screens kept as designed.
10. ✅ Home tab removed (2026-12-05, §50 #15): tabs are Sales · Costs · Menu · Insights · Profile, opening on Sales. `features/home` was deleted; its Pulse and alert cards now live in `features/insights` (`get_dashboard_snapshot`, above the period control) and its top-dish cards in `features/sales` (`get_menu_items_performance`, Today only). Route `home` is gone; after sign-in the app lands on `sales`. Profile is a shell tab (`/profile`), its sub-screens still open over the bar.
11. ✅ Photos and names (2026-12-05): every photo (dish, logo, profile, receipt) is optimized on the phone before upload (`core/shared/helpers/image_optimizer.dart`: upright, shrunk, JPEG). Dish photos, logos and profile photos are stored as a full size plus a `_thumb.jpg` (`PhotoSizes`, uploaded and deleted through `replacePhotoPair` in `core/services/supabase/photo_storage_extension.dart`; replaced files are deleted, §50 #16); logos are `<restaurant>/logo_<time>.jpg` (384 px, 192 px thumb; logos and profile photos are always circles, DESIGN.md), profile photos `<user>/avatar_<time>.jpg` (same sizes). Older single-file `logo.png`/`avatar.jpg` keep working without a thumb. Signed-in people without a name are asked once per launch, right after the tabs open ("What should we call you?", name required, phone optional, "Later" allowed); Profile's Personal information row asks for a name until one is set.
12. ✅ Account deletion (2026-12-05, §50 #17): a "Delete account" button at the bottom of Personal information opens a sheet that lists what goes and asks for DELETE. The app empties the person's avatar folder (and, for an owner, the restaurant's `menu-images`, `restaurant-logos` and `receipts` folders), then calls `delete_my_account()` (migration `20261210000000`, local only) and signs out of Supabase and Google.
13. ✅ Edit and delete saved orders (2026-12-05, §50 #18): Order details shows Edit and Delete order to owners. Edit opens order entry (`editOrder` route, `OrderEntryScreen(editing:)`) prefilled, with the order's dishes listed at their sold price (`OrderEntryCubit.withSoldPrices`); Save stays off until something changes. Delete confirms first. Either one closes the details and Sales reloads. Migration `20261211000000` is local only.
14. ✅ Terms and Privacy (2026-12-05): draft Terms of service and Privacy policy written from the app's real behaviour (`core/shared/legal/`), opened from Profile and the sign-in footer. Pending review before release (see Build status).

## Decided (2026-12-04)

1. Expenses and Wastage merge into one **Costs** tab (Expenses | Wastage).
2. Dashboard becomes **Home**; Reports becomes **Insights**.
3. The same period options everywhere, including Today on Menu and Costs.
5. **From scratch (2026-12-04, later):** the current UI is scrapped; Claude designs the whole app UI. Food/delivery apps are a light reference only: RestroPulse is an analytics platform, not ordering. Auth and Onboarding stay as designed; Splash may improve; bottom bar is the saas floating pill with a fade behind it (§50 #12–14).
4. **New visual direction too**, not only a simpler layout. **Light theme only:** dark mode is out for now (owner, 2026-12-04). First round (Ledger, Night Shift, Tiles) rejected as too plain and static; the owner wants a warm, photo-led, lively feel closer to food and delivery apps. Next step: show the owner a few visual directions on Home and Sales before rollout step 1, then write the chosen one into DESIGN.md.
