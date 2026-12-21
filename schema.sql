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
)