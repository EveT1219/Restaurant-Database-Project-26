# # Food Delivery and Restaurant Booking System 

This project aims to create an application where customers can order online delivery and book a reservation at a restaurant. 

# # Features 

# ## Admin only interactions 

# **Add restaurants** 

The admin can add restaurants with their name, identifier, address, and type. 

- The identifier must be exactly 5 characters, letter R followed by any 4 digits (eg ,R1002). 

- Two restaurants cannot have the same identifier. 

- Each restaurant must have exactly one type: fast food, buffet, à la carte or combo meals. 

- Same name allowed if identifiers are unique. 

- A full address is required: (street, house number, postcode and city). 

- Two restaurants cannot have the same address. 

- operation fails if any of these rules are broken. 

# **Edit restaurant** 

The admin can edit restaurant features such as its name, address or the type of an already existing restaurant 

- The same rules apply as when adding a restaurant. 

- Identifiers can never be changed. 

- Previous orders and bookings made will be kept. 

- A closed restaurant can never be edited. 

- All bookings made before the new change will be automatically notified. 

# **Restaurant's opening hours** 

The admin can determine the opening hours of a restaurant each day of the week. 

- The opening hours should not be more than 9 hours a day 

   - Orders and bookings can only be made during operating hours 

- Customers can make a booking at any time, even when the restaurant is closed. 

   - The booked time must be within the restaurant's opening hours. 

- **Temporarily close / reopen restaurant** 

The admin can temporarily close a restaurant (e.g. for holidays, renovation) and reopen it later. 

- Only an open restaurant can be temporarily closed. 

- Only a temporarily closed restaurant can be reopened. 

- While temporarily closed, no orders can be made. 

- Bookings can only be made for times when the restaurant is open again. 

- Customers with bookings during the closed period are automatically notified, and those bookings are cancelled. 

# ## Customer Interactions 

# **Browse Restaurant** 

The customer can browse through the list of restaurants and select one they favour. Ratings of each restaurant are shown. 

- The customer only has viewing privileges and will not be able to edit restaurant features. 

- Customers can't see permanently closed restaurants. 

- Ratings of each restaurant are shown. 

- For each restaurant, the name, type, address and opening hours are shown. 

- Temporarily closed restaurants are shown but marked as closed. 

# **View menu** 

The user can view the restaurant menu. 

- The user can see the name, description, price, and availability of each menu items. 

- Food allergens are stated clearly in red in every food item listed. 

- Temporarily unavailable food is listed as” unavailable.” 

- Removed items are not showed at all. 

- Seasonal discounts are displayed in bold. 

- Promotions are displayed next to the item. 

# **Add orders** 

The customer can order menu items from the selected restaurant for delivery. 

- All items in one order must be from the same restaurant. 

- Each item must have a quantity of at least 1. 

- Items marked "Currently unavailable" cannot be ordered. 

- The customer must give a name, phone number and delivery address. 

- Orders can only be made during opening hours, and not while the restaurant is temporarily closed. 

- The price of each item is saved at the moment of ordering. 

- The total price is shown before the order is confirmed. 

- Orders are only for delivery. Dine-in guests order at the restaurant, which is not handled by the application. 

# **Add restaurant booking** 

The user books a table from their selected restaurant. 

- The customer must give a name, phone number, date, time and number of people. 

- The user cannot reserve more than the number of tables and seats available in the restaurant. 

- If the reservation is made during closing hours, booked time is only during the next opening hours of the selected restaurant. 

- Table bookings can't be made for more than 1 year ahead. 

   - Walk-in guests without a booking are not handled by the application. 

   - All bookings are done strictly on the application. 

- Bookings cannot be made at an already closed /temporarily closed restaurant. 

# ## Restaurant interactions 

# **View Customer Order** 

The restaurant can view the orders that customers made in their own restaurant. 

- Restaurants can only view orders made to their restaurant. 

- Restaurants cannot modify the orders made by the customers. 

- For each order, the items, quantities, total price, delivery address, customer name, phone number and order time are shown. 

- Cancelled orders are shown but marked as cancelled. 

- Restaurants cannot change orders made by customers. 

- Restaurant updates status of item in the app (preparing, done, out for delivery). 

**View Customer Booking** 

The restaurant can view the reservations made by the customers. 

- A restaurant can only view bookings made to its own restaurant. 

- For each booking, the customer's name, phone number, date, time and number of people are shown. 

- Cancelled bookings are shown but marked as cancelled. 

- Restaurants cannot change bookings made by customers. 

**Add menu items** 

The restaurant can add new menu items. 

- -Each menu item has a name, description, price and availability. 

- Each item has a 4-character unique identifier (letter followed by 3 digits – L123). 

- Each item must be clearly labelled on allergens 

- The price must be more than 0 and is always in EUR. 

- Two menu items in the same restaurant cannot have the same unique identifier. 

- Different restaurants can have menu items with the same name. 

- A permanently closed restaurant cannot add menu items. 

**Edit menu items** 

The restaurant can change the name, description, price and availability of its own menu items. 

- The same rules apply as when adding a menu item. 

- Changes do not affect orders made before the change (e.g. old orders keep the old price). 

- If an item becomes unavailable, orders with that item that are not yet delivered are cancelled automatically, and the customers are notified. 

-- 

**Remove menu items** 

The restaurant can remove a menu item from its own menu. 

- A removed item is not deleted; previous orders with this item are still kept. 

- A removed item is no longer shown to customers and cannot be ordered. 

- A removed item cannot be added back. 

- The unique identifiers cannot be recycled for new items 

