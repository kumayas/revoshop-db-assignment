INSERT INTO categories (category_name) VALUES
	('Electronics'),
	('Fashion'),
	('Books');

INSERT INTO products (seller_id, category_id, product_name, product_price, stock) VALUES
	(1, 1, 'Wireless Earbuds',    350000, 40),
	(1, 2, 'Batik Shirt',         275000, 30),
	(1, 3, 'Python Crash Course', 185000, 12);

INSERT INTO orders (user_id, total, status) VALUES
	(1, 810000, 'paid');

INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
	(1, 1, 1, 350000),
	(1, 2, 1, 275000),
	(1, 3, 1, 185000);