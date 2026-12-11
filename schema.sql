CREATE TABLE users(
	id 				SERIAL 			PRIMARY KEY,
	full_name		VARCHAR(100) 	NOT NULL,
	email			VARCHAR(225)	NOT NULL UNIQUE,
	phone_number 	VARCHAR(20),
	created_at		TIMESTAMPTZ		DEFAULT NOW()
);

CREATE TABLE categories(
	id				SERIAL			PRIMARY KEY,
	category_name	VARCHAR(100)	NOT NULL
);

CREATE TABLE products(
	id				SERIAL			PRIMARY KEY,
	seller_id		INTEGER			NOT NULL REFERENCES users(id),
	category_id		INTEGER			NOT NULL REFERENCES categories(id),
	product_name	VARCHAR(255)	NOT NULL,
	product_price	NUMERIC			NOT NULL,
	stock			INTEGER
);

CREATE TABLE orders(
	id				SERIAL			PRIMARY KEY,
	user_id			INTEGER			NOT NULL REFERENCES users(id),
	total			NUMERIC			NOT NULL,
	status			VARCHAR(20),
	ordered_at		TIMESTAMPTZ		DEFAULT NOW()
);

CREATE TABLE order_items(
	id				SERIAL			PRIMARY KEY,
	order_id		INTEGER			NOT NULL REFERENCES orders(id),
	product_id		INTEGER			NOT NULL REFERENCES products(id),
	quantity		INTEGER			NOT NULL,
	price			NUMERIC			NOT NULL
);
