# Tableau Desktop guide

1. Start MySQL Server and open Tableau Desktop.
2. Select Connect > To a Server > MySQL.
3. Server: `localhost`; Port: `3306`; Database: `little_lemon`; enter your MySQL credentials.
4. Select `vw_menu_sales` as the data source.
5. Build these worksheets:
   - Sales by menu item: `item_name` Rows, `SUM(net_sales)` Columns.
   - Sales by category: `category` Rows, `SUM(net_sales)` Columns.
   - Sales over time: `sales_date` Columns, `SUM(net_sales)` Rows, mark type Line.
   - Quantity by item: `item_name` Rows, `SUM(quantity)` Columns.
6. Create a dashboard named `Little Lemon Menu Sales Overview`; add the worksheets and useful filters for date, category and payment method.
7. Save as `.twbx` if you create a workbook.

The SQL file contains demonstration records. The assignment mentions a course XLSX named `LittleLemon_data`; import that official data when available, then refresh Tableau. Do not report demo figures as official course results.
