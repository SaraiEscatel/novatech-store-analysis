-- ============================================================================
-- PROJECT: Business Analysis & Customer Segmentation — NovaTech Store
-- AUTHOR: Angeles Sarai Escatel Lopez
-- DESCRIPTION: SQL queries to analyze revenue by category, identify VIP 
--              customers, detect inactive accounts, and segment sales tickets.
-- ============================================================================

-- 1. Actual revenue by category (completed sales only, highest to lowest)
SELECT
    products.category,
    SUM(sales.quantity * products.unit_price) AS total_revenue
FROM products
INNER JOIN sales
    ON products.product_id = sales.product_id
WHERE  sales.status = 'Completed'
GROUP BY products.category
ORDER BY total_revenue DESC;

-- 2. VIP customers (total spending over $20,000 on completed purchases)
SELECT 
    customers.name,
    SUM(sales.quantity * products.unit_price) AS total_spent
FROM customers
INNER JOIN sales
    ON customers.customer_id = sales.customer_id
INNER JOIN products
    ON sales.product_id = products.product_id
WHERE sales.status = 'Completed'
GROUP BY customers.name
HAVING total_spent > 20000;

-- 3. Inactive customers / No completed purchases
-- Note: Filtering status = 'Completed' inside the ON clause prevents dropping 
--       customers with canceled orders (like Sofía Méndez).
SELECT 
    customers.name,
    customers.city
FROM customers
LEFT JOIN sales
    ON customers.customer_id = sales.customer_id
    AND sales.status = 'Completed'
WHERE sales.sale_id IS NULL;

-- 4. Sales ticket segmentation (High Ticket vs. Standard Ticket)
SELECT 
    sales.sale_id,
    customers.name,
    (sales.quantity * products.unit_price) AS total_amount,
  CASE
      WHEN (sales.quantity * products.unit_price) >= 15000 THEN 'High Ticket'
      ELSE 'Standard Ticket'
  END AS ticket_type
FROM customers
INNER JOIN sales
    ON customers.customer_id = sales.customer_id
INNER JOIN products
    ON sales.product_id = products.product_id
WHERE sales.status = 'Completed';


