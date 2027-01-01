CREATE TABLE IF NOT EXISTS restaurant (
	ID CHAR(5) PRIMARY KEY CHECK (id ~ '^R[0-9]{4}$'),
	Name TEXT NOT NULL,
	Type TEXT NOT NULL,
	Total_tables INT NOT NULL CHECK (Total_tables >= 1),
	Total_seats INT NOT NULL CHECK (Total_seats >= 1),
	Street TEXT NOT NULL,
	House_Number INT NOT NULL,
	City TEXT NOT NULL,
	Postcode INT NOT NULL,
	Status TEXT NOT NULL DEFAULT 'open'
            CHECK (Status IN ('open', 'temporarily_closed', 'permanently_closed')),
	UNIQUE(Street, House_Number, City, Postcode)
);

CREATE TABLE IF NOT EXISTS menu_items (
	restaurant_ID CHAR(5) NOT NULL REFERENCES restaurant(ID),
	ID CHAR(4) PRIMARY KEY CHECK (ID ~ '^[A-Z][0-9]{3}$'),
	Name TEXT NOT NULL,
	Description TEXT,
	Price NUMERIC(10,2) NOT NULL CHECK (Price > 0),
    Availability TEXT NOT NULL DEFAULT 'available'
            CHECK (Availability IN ('available', 'unavailable')),
    Allergens TEXT[] NOT NULL DEFAULT '{no allergens}'
);
CREATE TABLE IF NOT EXISTS opening_hours
(
	restaurant_id CHAR(5) NOT NULL REFERENCES restaurant(id),
	open_day CHAR(3) NOT NULL CHECK (open_day IN('MON','TUE','WED','THU','FRI','SAT','SUN')),
	opening_hour TIME NOT NULL,
	closing_hour TIME NOT NULL CHECK ((closing_hour - opening_hour)<= Interval '9 hours'),

	CONSTRAINT open_before_close CHECK(closing_hour > opening_hour),
	PRIMARY KEY(restaurant_id , open_day)
); 

CREATE TABLE IF NOT EXISTS orders
(
	Order_id SERIAL PRIMARY KEY ,
	Restaurant_id CHAR(5) NOT NULL REFERENCES restaurant(id),
	Customer_name TEXT NOT NULL,
	Customer_phone_num TEXT NOT NULL CHECK(customer_phone_num ~ '^\+43 [0-9]{7,10}$' ),
	Street TEXT NOT NULL,
		House_Number INT NOT NULL,
		City TEXT NOT NULL,
		Postcode INT NOT NULL,
	Order_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
	Status TEXT NOT NULL DEFAULT ('received'),
			CHECK(Status IN('received','preparing','done','out for delivery','delivered','cancelled'))
);

CREATE TABLE IF NOT EXISTS order_items (
	Order_id INT NOT NULL REFERENCES orders(Order_id),
	Menu_item_id CHAR(4) NOT NULL REFERENCES menu_items(ID),
	Quantity INT NOT NULL CHECK (Quantity >= 1),
	Unit_price NUMERIC(10,2) NOT NULL CHECK (Unit_price > 0),
	PRIMARY KEY(Order_id, Menu_item_id)
);

CREATE TABLE IF NOT EXISTS booking (
	Booking_id SERIAL PRIMARY KEY,
	Restaurant_id CHAR(5) NOT NULL REFERENCES restaurant(id),
	Customer_name TEXT NOT NULL,
	Customer_phone_num TEXT NOT NULL CHECK(customer_phone_num ~ '^\+43 [0-9]{7,10}$' ),
	Booking_date DATE NOT NULL,
	Booking_time TIME NOT NULL,
	Num_people INT NOT NULL CHECK (Num_people >= 1),
	Status TEXT NOT NULL DEFAULT 'confirmed'
            CHECK (Status IN ('confirmed', 'cancelled')),
	CHECK (Booking_date <= CURRENT_DATE + INTERVAL '1 year')
);

CREATE TABLE IF NOT EXISTS ratings
(
Rating_id SERIAL PRIMARY KEY,
Restaurant_id CHAR(5) NOT NULL REFERENCES restaurant(id),
Stars INT NOT NULL CHECK(stars > 0 AND stars <= 5)
);


CREATE TABLE IF NOT EXISTS notifications 
(
Notification_id SERIAL PRIMARY KEY,
Customer_phone_num TEXT NOT NULL CHECK(Customer_phone_num  ~'^\+43 [0-9]{7,10}$'),
Remark TEXT NOT NULL,
Sent_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);