CREATE TABLE restaurant (
	ID CHAR(5) PRIMARY KEY CHECK (id ~ '^R[0-9]{4}$'),
	Name TEXT NOT NULL,
	Type TEXT NOT NULL,
	Street TEXT NOT NULL,
	House_Number INT NOT NULL,
	City TEXT NOT NULL,
	Postcode INT NOT NULL,
	Status BOOL NOT NULL,
	UNIQUE(Street, House_Number, City, Postcode)
);

CREATE TABLE menu_items (
	restaurant_ID CHAR(5) NOT NULL REFERENCES restaurant(ID),
	ID CHAR(4) PRIMARY KEY CHECK (ID ~ '^[A-Z][0-9]{3}$'),
	Name TEXT NOT NULL,
	Description TEXT,
	Price NUMERIC(10,2) NOT NULL CHECK (Price > 0),
    Availability TEXT NOT NULL DEFAULT 'available'
                 CHECK (Availability IN ('available', 'unavailable')),
    Allergens TEXT[] NOT NULL DEFAULT '{no allergens}'
);