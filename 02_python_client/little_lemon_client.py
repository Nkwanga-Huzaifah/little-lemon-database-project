"""Small interactive Python client for the Little Lemon MySQL database."""
import os
import mysql.connector

def main():
    db = mysql.connector.connect(
        host=os.getenv("DB_HOST", "localhost"),
        port=int(os.getenv("DB_PORT", "3306")),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD", "xypher@2026#"),
        database=os.getenv("DB_NAME", "little_lemon"))
    cur = db.cursor()
    print("Connected to Little Lemon.")
    try:
        while True:
            print("\n1 Bookings  2 Maximum quantity  3 Add booking  4 Update booking  5 Cancel booking  6 Sales report  0 Exit")
            choice = input("Select: ").strip()
            if choice == "1":
                cur.execute("SELECT booking_id,booking_date,booking_time,table_no,guests,booking_status FROM bookings ORDER BY booking_date")
                for row in cur.fetchall(): print(row)
            elif choice == "2":
                cur.callproc("GetMaxQuantity")
                for result in cur.stored_results():
                    for row in result.fetchall(): print("Maximum quantity:", row[0])
            elif choice == "3":
                args = [int(input("Customer ID: ")),input("Date YYYY-MM-DD: "),input("Time HH:MM:SS: "),int(input("Table number: ")),int(input("Guests: "))]
                cur.callproc("AddBooking", args)
                for result in cur.stored_results():
                    print("Created:", result.fetchall())
                db.commit()
            elif choice == "4":
                args = [int(input("Booking ID: ")),input("New date YYYY-MM-DD: "),input("New time HH:MM:SS: "),int(input("New table: ")),int(input("Guests: "))]
                cur.callproc("UpdateBooking", args)
                for result in cur.stored_results(): print("Updated:", result.fetchall())
                db.commit()
            elif choice == "5":
                cur.callproc("CancelBooking", [int(input("Booking ID: "))])
                for result in cur.stored_results(): print("Cancelled:", result.fetchall())
                db.commit()
            elif choice == "6":
                cur.execute("SELECT sales_date,item_name,category,quantity,net_sales FROM vw_menu_sales ORDER BY sales_date")
                for row in cur.fetchall(): print(row)
            elif choice == "0":
                break
            else: print("Choose one of the listed options.")
    finally:
        cur.close()
        db.close()
        print("Connection closed.")

if __name__ == "__main__":
    main()
