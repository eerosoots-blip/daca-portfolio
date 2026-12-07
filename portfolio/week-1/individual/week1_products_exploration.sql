-- DACA | Week 1: SQL Basics
-- Role C: Product Data Explorer
-- Dataset: UrbanStyle | Supabase table: public.products
--
-- These queries explore product coverage, category distribution, pricing,
-- and basic data quality. Run them in the course Supabase project and
-- retain the actual result screenshots for the portfolio.

-- Query 1: Overall inventory profile
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT category) AS number_of_categories,
    MIN(retail_price) AS lowest_retail_price,
    MAX(retail_price) AS highest_retail_price
FROM products;

-- Query 2: Product distribution by category
SELECT
    category,
    COUNT(*) AS product_count
FROM products
GROUP BY category
ORDER BY product_count DESC, category;

-- Query 3: Ten highest-priced products
SELECT
    product_id,
    product_name,
    category,
    retail_price
FROM products
ORDER BY retail_price DESC
LIMIT 10;

-- Query 4: Ten lowest-priced products
SELECT
    product_id,
    product_name,
    category,
    retail_price
FROM products
ORDER BY retail_price ASC
LIMIT 10;

-- Query 5: Check for missing values in key product fields
SELECT
    COUNT(*) - COUNT(product_name) AS missing_product_names,
    COUNT(*) - COUNT(category) AS missing_categories,
    COUNT(*) - COUNT(retail_price) AS missing_retail_prices
FROM products;
