INSERT INTO users (full_name, email, phone_number) VALUES
	('Budi Santoso',   'budi.santoso@example.com', '081234567801'),
	('Siti Rahmawati', 'siti.rahma@example.com',   '081234567802'),
	('Andi Pratama',   'andi.pratama@example.com', '081234567803');

INSERT INTO categories (category_name) VALUES
	('Electronics'),
	('Fashion'),
	('Books');

INSERT INTO products (seller_id, category_id, product_name, product_price, stock) VALUES
	(1, 1, 'Wireless Earbuds',    350000, 40),
	(2, 2, 'Batik Shirt',         275000, 30),
	(2, 3, 'Python Crash Course', 185000, 12);

INSERT INTO orders (user_id, total, status) VALUES
	(3, 700000, 'delivered'),
	(3, 275000, 'shipped'),
	(1, 185000, 'pending');

INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
	(1, 1, 2, 350000),
	(2, 2, 1, 275000),
	(3, 3, 1, 185000);
