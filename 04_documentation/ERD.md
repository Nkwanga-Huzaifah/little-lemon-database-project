# Entity relationship overview

`customers 1---many bookings`

`customers 1---many orders`

`bookings 1---zero/many orders` (an order may have no booking)

`orders 1---many order_items`

`menu_items 1---many order_items`

Use MySQL Workbench Database > Reverse Engineer to create the native ER diagram from the deployed schema. Save the `.mwb` and export a PNG; this text outline is not a substitute for the Workbench diagram.
