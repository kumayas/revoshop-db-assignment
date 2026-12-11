SELECT id, product_name, product_price, stock
FROM products
WHERE stock > 0
ORDER BY product_price DESC
LIMIT 3;
