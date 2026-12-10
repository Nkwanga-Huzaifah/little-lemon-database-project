# Little Lemon Database Project

This project includes a normalized MySQL schema, seed data, a reporting view, all five required stored procedures, a Python client and a Tableau connection guide.

## Required software
- MySQL Server 8.0+ and MySQL Workbench
- Python 3.10+
- Tableau Desktop
- Git and a GitHub account

## Required procedures
- `GetMaxQuantity()` returns the maximum quantity in `order_items`.
- `ManageBooking()` checks whether a confirmed booking already occupies a table/date/time; if free, it creates a demo booking for customer ID 1.
- `UpdateBooking()` updates an existing non-cancelled booking.
- `AddBooking()` creates a booking for a specified existing customer.
- `CancelBooking()` marks a booking cancelled, preserving its history.

## Data limitation
The course instructions refer to `LittleLemon_data.xlsx`, but that workbook was not attached to the screenshots supplied for this task. The SQL file includes synthetic demonstration rows so the workflow can be run and tested. Replace/supplement these with the official course dataset before making claims about actual Little Lemon performance.
