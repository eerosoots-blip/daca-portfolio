-- marketing team group work 10 dec 2026
-- TASK CARD D: Cross-Validation and Quality Control
-- Orphan sales — is there a customer_id that's not in the customers table?
SELECT COUNT(*) AS orphan_customer
FROM sales
WHERE customer_id IS NOT NULL
  AND customer_id NOT IN (SELECT customer_id FROM customers WHERE customer_id IS NOT NULL);

-- check orphan products
  SELECT COUNT(*) AS orphan_product
FROM sales
WHERE product_id IS NOT NULL
  AND product_id NOT IN (SELECT product_id FROM products WHERE product_id IS NOT NULL);

-- identify dormant customers

SELECT COUNT(*) AS dormant_customers
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM sales WHERE customer_id IS NOT NULL);

-- checking products that have never been sold
SELECT COUNT(*) AS unsold_products
FROM products
WHERE product_id NOT IN (SELECT product_id FROM sales WHERE product_id IS NOT NULL);

-- price consistency check
SELECT COUNT (*) AS price_check
FROM sales s
JOIN products p
    ON s.product_id = p.product_id

-- -- JOIN script to identify prices side by side
SELECT
    s.product_id,
    s.unit_price,
    p.retail_price
FROM sales s
JOIN products p
    ON s.product_id = p.product_id;

-- identify price discrepancies
SELECT
    s.product_id,
    s.unit_price,
    p.retail_price
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
WHERE s.unit_price <> p.retail_price;

-- adding calculation or retail price v unit price
SELECT
    s.product_id,
    s.unit_price,
    p.retail_price,
    (s.unit_price - p.retail_price) AS price_difference
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
WHERE s.unit_price <> p.retail_price;

-- establish scale of differences
SELECT
    COUNT(*) AS discrepancies,
    ROUND(AVG(s.unit_price - p.retail_price), 2) AS average_difference,
    ROUND(MIN(s.unit_price - p.retail_price), 2) AS largest_discount,
    ROUND(MAX(s.unit_price - p.retail_price), 2) AS largest_surcharge
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
WHERE s.unit_price <> p.retail_price;
