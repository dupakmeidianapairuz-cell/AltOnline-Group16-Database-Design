-- AltOnline AB | Group 16 | 1DL301 HT2026 | Milestone 3
-- Task 6 | Sections 8.1-8.2 | BEFORE plans
-- Run only before creating the two final indexes, on the same populated sample.

-- Already-indexed university schema: use the saved BEFORE evidence; do not drop indexes.

SHOW INDEX FROM product;

-- BEFORE index A (Q3)
EXPLAIN FORMAT=TRADITIONAL
SELECT p.product_id, p.title, p.short_description,
       ROUND(p.base_price_ex_vat * (1-p.discount_percent/100.0) * (1+p.vat_percent/100.0),2)
           AS current_retail_price_sek
FROM product AS p
WHERE p.is_featured = 1
ORDER BY p.product_id;

-- BEFORE index B (Q6)
EXPLAIN FORMAT=TRADITIONAL
SELECT p.product_id, p.title, p.base_price_ex_vat, p.discount_percent,
       ROUND(p.base_price_ex_vat * (1+p.vat_percent/100.0),2) AS price_before_discount_sek,
       ROUND(p.base_price_ex_vat * (1-p.discount_percent/100.0) * (1+p.vat_percent/100.0),2)
           AS current_retail_price_sek
FROM product AS p
WHERE p.discount_percent > 0
ORDER BY p.discount_percent DESC, p.product_id ASC;
