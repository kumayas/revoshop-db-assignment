CREATE TABLE users(
	id 				SERIAL 			PRIMARY KEY,
	full_name		VARCHAR(100) 	NOT NULL,
	email			VARCHAR(225)	NOT NULL UNIQUE,
	phone_number 	VARCHAR(20),	
	created_at		TIMESTAMPTZ		DEFAULT NOW()
);

CREATE TABLE products(
	id				SERIAL			PRIMARY KEY,
	seller_id		INTEGER			NOT NULL UNIQUE,
	product_name	VARCHAR(255)	NOT NULL,
	product_price	NUMERIC			NOT NULL,
	stock			INTEGER			
);

CREATE TABLE orders(
	id				SERIAL			PRIMARY KEY,
	user_id			INTEGER			NOT NULL UNIQUE,
	total			NUMERIC			NOT NULL,
	status			VARCHAR(20),		
	ordered_at		TIMESTAMPTZ		DEFAULT NOW()
);

CREATE TABLE order_items(
	id				SERIAL			PRIMARY KEY,
	order_id		INTEGER			NOT NULL,
	product_id		INTEGER			NOT NULL
);

