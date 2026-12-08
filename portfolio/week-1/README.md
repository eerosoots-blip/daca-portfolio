# Week 1: SQL Basics — Exploring UrbanStyle's data

**Role:** C — Product Data Explorer  
**Database:** UrbanStyle (Supabase)  
**Table explored:** `public.products`

## What I did

- Investigated the `products` table and its fields.
- Identified **362 products** across **five categories**.
- Explored product distribution across categories using `GROUP BY`.
- Identified a retail-price range of **€13.53–€434.08**.
- Checked for missing (NULL) values in product names, categories and retail prices; none were found.
- Contributed to the team's shared Data Landscape.
- The UrbanStyle products table contains 362 products across five categories, with category counts ranging from 67 to 82. Retail prices range from €13.53 to €434.08. Footwear dominates the ten highest-priced products, while accessories dominate the ten lowest-priced products. No NULL values were found in the product_name, category or retail_price fields.

## Key takeaways

- Practised using `COUNT`, `COUNT(DISTINCT ...)`, `MIN`, `MAX`, `GROUP BY`, `ORDER BY` and `LIMIT`.
- Used SQL to examine dataset size, category distribution, price range and selected data-quality indicators.
- Connected query results to basic business observations about product assortment and pricing.

## Files

### SQL script

- [`week1_products_exploration.sql`](individual/week1_products_exploration.sql) — five commented SQL queries used for the product data exploration.

### Query execution evidence

- [Query 1 — Overall inventory profile](individual/DACA_UrbanStyle_week_1_query_1.png)
- [Query 2 — Product distribution by category](individual/DACA_UrbanStyle_week_1_query_2.png)
- [Query 3 — Ten highest-priced products](individual/DACA_UrbanStyle_week_1_query_3.png)
- [Query 4 — Ten lowest-priced products](individual/DACA_UrbanStyle_week_1_query_4.png)
- [Query 5 — Missing-value checks](individual/DACA_UrbanStyle_week_1_query_5.png)
## Team contribution

- [Team Data Landscape](https://docs.google.com/document/d/15AzwNYoRQ77qJn8EY4rr5gtFzzx0ii_aT8Yk_xdjEcA/edit?tab=t.0#heading=h.psfm)
