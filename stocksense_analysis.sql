-- 1. Total products in each category
SELECT category, COUNT(*) AS total_products FROM zepto GROUP BY category ORDER BY total_products DESC;

-- 2. Top 10 products with highest discounts
SELECT name, mrp, discount_percent FROM zepto ORDER BY discount_percent DESC LIMIT 10;

-- 3. Total inventory value
SELECT SUM(discounted_selling_price * available_quantity) AS inventory_value FROM zepto;

-- 4. Category-wise out-of-stock products
SELECT category, COUNT(*) AS total_products, SUM(CASE WHEN out_of_stock = TRUE THEN 1 ELSE 0 END) AS out_of_stock_products FROM zepto GROUP BY category;

-- 5. Products currently out of stock
SELECT name, category, available_quantity FROM zepto WHERE out_of_stock = TRUE;

-- 6. Category-wise inventory value
WITH category_stock AS (SELECT category, SUM(discounted_selling_price * available_quantity) AS stock_value FROM zepto GROUP BY category) SELECT * FROM category_stock ORDER BY stock_value DESC;

-- 7. Products with price above average
SELECT name, mrp FROM zepto WHERE mrp > (SELECT AVG(mrp) FROM zepto) ORDER BY mrp DESC LIMIT 10;

-- 8. Top 20 products ranked by discount
SELECT name, category, discount_percent, RANK() OVER (ORDER BY discount_percent DESC) AS discount_rank FROM zepto LIMIT 20;

-- 9. Stock status of products
SELECT name, available_quantity, CASE WHEN out_of_stock = TRUE THEN 'Out of Stock' WHEN available_quantity <= 5 THEN 'Low Stock' WHEN available_quantity <= 20 THEN 'Medium Stock' ELSE 'Healthy Stock' END AS stock_status FROM zepto;

-- 10. Products with low stock
SELECT name, category, available_quantity FROM zepto WHERE available_quantity > 0 AND available_quantity <= 5 ORDER BY available_quantity ASC;
