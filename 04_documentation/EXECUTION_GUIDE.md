# Step-by-step execution

## 1. Create the database
1. Start MySQL Server and open MySQL Workbench.
2. Connect to your local instance (for example, Local instance MySQL80).
3. Choose File > Open SQL Script and open `01_database/01_little_lemon_schema_and_procedures.sql`.
4. Execute the whole script with the lightning-bolt button.
5. Refresh SCHEMAS. Expand `little_lemon > Tables`; confirm customers, bookings, menu_items, orders and order_items.
6. Run `USE little_lemon; SHOW TABLES; CALL GetMaxQuantity(); SELECT * FROM vw_menu_sales;`.

## 2. Run the Python client (Windows)
1. Install Python 3.10+ and verify `python --version`.
2. Open Command Prompt in `02_python_client`.
3. Run `python -m venv .venv`.
4. Activate: `.venv\\Scripts\\activate`.
5. Install: `python -m pip install -r requirements.txt`.
6. Set your MySQL password for this Command Prompt: `set DB_PASSWORD=your_mysql_password`. If root has no password, leave it blank. Optional: `set DB_USER=root`.
7. Run `python little_lemon_client.py`.
8. Try options 1 and 2, then test add/update/cancel using a test booking.

## 3. Generate the ER diagram
1. In Workbench select Database > Reverse Engineer.
2. Choose the local MySQL connection and `little_lemon` schema.
3. Select all five tables and finish the wizard.
4. Arrange the diagram, then save as `Little_Lemon_ERD.mwb`.
5. Export a PNG using File > Export > Export as PNG (menu may vary by Workbench version).

## 4. Tableau
Follow `03_tableau/Tableau_Guide.md`. Keep MySQL running while connecting. Select the `vw_menu_sales` view.

## 5. GitHub
1. Create a GitHub repository named `little-lemon-database-project`.
2. Open a terminal at the project root and run:
   `git init`
   `git add .`
   `git commit -m "Complete Little Lemon database project"`
   `git branch -M main`
   `git remote add origin https://github.com/YOUR-USERNAME/little-lemon-database-project.git`
   `git push -u origin main`
3. Replace the sample URL with your real repository URL.

## 6. Final submission
Add the actual Workbench `.mwb`, ERD `.png`, SQL file, Tableau `.twbx`, and GitHub repository URL. Zip the complete project folder. Do not claim files were created until you have generated and tested them.
