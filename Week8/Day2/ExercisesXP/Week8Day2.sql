
CREATE TABLE items (
	item_id SERIAL PRIMARY KEY,
	item_type VARCHAR NOT NULL,
	price NUMERIC (5,2) NOT NULL
);
CREATE TABLE customers (
	id SERIAL PRIMARY KEY,
	first_name VARCHAR (50) NOT NULL,
	surname VARCHAR (50) NOT NULL
);

INSERT INTO items (item_type, price)
VALUES
	('small desk', 100),
	('large desk', 300),
	('fan', 80);

INSERT INTO customers (first_name, surname)
VALUES
	('Greg', 'Jones'),
	('Sandra', 'Jones'),
	('Scott', 'Scott'),
	('Trevor', 'Green'),
	('Melanie', 'Johnson');

SELECT * FROM items;

SELECT * FROM items
WHERE price > 80;

SELECT * FROM items
WHERE price <= 300;

SELECT * FROM customers
WHERE surname = 'Smith';

SELECT * FROM customers
WHERE surname = 'Jones';

SELECT * FROM customers
WHERE first_name <> 'Scott';