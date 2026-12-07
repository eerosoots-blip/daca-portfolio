# Week 1: SQL Basics — Exploring UrbanStyle's data

**Role:** C — Product Data Explorer  
**Database:** UrbanStyle (Supabase)  
**Table explored:** `public.products`

## What I did

- Inspected the `products` table and its fields.
- Counted **362 products** across **five categories**.
- Explored the distribution of products by category using `GROUP BY`.
- Investigated retail-price extremes: **€13.53** to **€434.08**.
- Checked for missing values in the category and retail-price fields; neither contained missing values.
- Contributed to the team's shared Data Landscape.

## Product distribution

| Category | Products |
|---|---:|
| meeste_riided | 82 |
| jalanõusid | 73 |
| laste_riided | 70 |
| naiste_riided | 70 |
| aksessuaarid | 67 |
| **Total** | **362** |

## Key takeaways

- Practised using `COUNT`, `COUNT(DISTINCT ...)`, `MIN`, `MAX`, `GROUP BY`, `ORDER BY` and `LIMIT`.
- Used SQL to examine the scope of a dataset, compare category sizes, inspect price ranges and check selected fields for missing values.
- Connected query results to basic business observations about product assortment and pricing.

## Files

- [`week1_products_exploration.sql`](individual/week1_products_exploration.sql) — five commented SQL queries used for the exploration.
- `individual/week1_results_screenshot.png` — execution evidence; **not yet uploaded**.

## Team contribution

- [Team Data Landscape](https://docs.google.com/document/d/15AzwNYoRQ77qJn8EY4rr5gtFzzx0ii_aT8Yk_xdjEcA/edit?tab=t.0#heading=h.psfm)

