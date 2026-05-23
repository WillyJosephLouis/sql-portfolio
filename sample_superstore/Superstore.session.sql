-- Ventes totales par catégorie
SELECT Category, ROUND(SUM(Sales), 2) AS total_sales
FROM orders
GROUP BY Category
ORDER BY total_sales DESC;

-- Top 5 villes les plus profitables
SELECT City, ROUND(SUM(Profit), 2) AS total_profit
FROM orders
GROUP BY City
ORDER BY total_profit DESC
LIMIT 5;

-- Top 3 sous-catégories avec le plus de remises
SELECT `Sub-Category`, ROUND(AVG(Discount), 2) AS best_discount
FROM orders
GROUP BY `Sub-Category`
ORDER BY best_discount DESC
LIMIT 3;

