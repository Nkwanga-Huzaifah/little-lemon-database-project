# Data dictionary

| Table | Purpose | Primary key | Relationships |
|---|---|---|---|
| customers | Customer details | customer_id | One-to-many with bookings and orders |
| bookings | Restaurant reservations | booking_id | Many-to-one with customers |
| menu_items | Menu catalogue and prices | menu_item_id | One-to-many with order_items |
| orders | Order header and payment details | order_id | References customers and optional booking |
| order_items | Individual menu lines in each order | order_item_id | References orders and menu_items |

`vw_menu_sales` combines orders, customers, order_items and menu_items. `net_sales = quantity * unit_price - discount_amount`.
