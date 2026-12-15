# Week 2 — SQL Data Cleaning

## Individual Contribution: Role D — Cross-Validation and Quality Control

### Objective

My responsibility was to perform cross-validation across the `sales`, `customers` and `products` tables in the UrbanStyle database.

The objective was to check referential integrity, identify orphan records, and investigate customers and products without associated sales.

### What I did

Using SQL in Supabase, I performed four validation checks:

1. **Orphan customer references:** Checked whether sales records referenced customer IDs that did not exist in the customers table.
2. **Orphan product references:** Checked whether sales records referenced product IDs that did not exist in the products table.
3. **Dormant customers:** Identified customers who had no corresponding sales records.
4. **Unsold products:** Identified products that had never appeared in the sales table.

I used `COUNT(*)` and `NOT IN` subqueries to perform the checks.

### Key findings

| Validation check | Result |
|---|---:|
| Sales referencing non-existent customers | 0 |
| Sales referencing non-existent products | 0 |
| Customers with no recorded purchases | 592 |
| Products with no recorded sales | 12 |

### Interpretation

The cross-validation checks identified no orphan customer or product references in the sales table. This indicates that the customer and product references in the examined sales records were consistent with the corresponding tables.

The investigation also identified 592 customers without recorded purchases and 12 products without recorded sales.

These findings are not necessarily data-quality errors. They may reflect inactive customers, discontinued products or products that have not yet generated sales. Further business investigation would be required to establish their significance.

### Advanced extension — Price consistency

As an additional investigation, I used an SQL `JOIN` to compare sales transaction prices (`unit_price`) with the corresponding product retail prices (`retail_price`).

The JOIN matched 15,234 sales records to product records.

A further query identified transactions where the recorded sales price differed from the current retail price. These differences may reflect discounts, promotions or other pricing arrangements and would require further investigation before being classified as errors.

### Key takeaways

- Cross-validation helps establish consistency between related database tables.
- Orphan references can indicate referential integrity problems.
- Subqueries using `NOT IN` can identify records without corresponding entries in another table.
- Missing sales activity does not automatically indicate incorrect data.
- JOIN operations allow data from related tables to be compared and investigated.

### Files

- `individual/week2_cross_validation.sql` — SQL script containing the four required validation checks and the optional price-consistency investigation.

### Team contribution

This individual task formed part of the Week 2 UrbanStyle marketing data cleaning group project.

The results contributed to the wider team effort to assess and improve the quality and consistency of the UrbanStyle database.

### Team contribution

This individual task formed part of the Week 2 UrbanStyle marketing data cleaning group project.

The results contributed to the wider team effort to assess and improve the quality and consistency of the UrbanStyle database.

The collaborative findings, validation results and business recommendations are documented in the [Week 2 Team Summary Report (PDF)](https://github.com/martin-chizhov/urbanstyle-marketing-data/blob/main/portfolio/week-2/Team%20summary%20report.pdf).

The individual SQL script and supporting analysis are maintained in this personal portfolio.
