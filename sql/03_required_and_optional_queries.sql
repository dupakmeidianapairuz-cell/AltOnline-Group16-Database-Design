-- AltOnline AB | Group 16 | 1DL301 HT2026 | Milestone 3
-- Task 5 | Sections 7.1-7.7
-- Read-only SELECTs; SET statements define session parameters.

-- Q1 | Section 7.1 | Homepage welcome text
SELECT d.description AS welcome_text
FROM department AS d
WHERE d.parent_department_id IS NULL;

-- Q2 | Section 7.2 | Top-level departments
SELECT d.department_id, d.title, d.short_description
FROM department AS d
JOIN department AS home ON d.parent_department_id=home.department_id
WHERE home.parent_department_id IS NULL
ORDER BY d.title ASC;

-- Q3 | Section 7.3 | Featured products
SELECT p.product_id, p.title, p.short_description,
       ROUND(p.base_price_ex_vat * (1-p.discount_percent/100.0) * (1+p.vat_percent/100.0),2)
           AS current_retail_price_sek
FROM product AS p
WHERE p.is_featured = 1
ORDER BY p.product_id;

-- Q4 | Section 7.4 | Related products sharing a keyword
-- Execute SET and SELECT in the same connection.
SET @given_product_id = 2005;
SELECT DISTINCT p2.product_id, p2.title, p2.short_description,
       ROUND(p2.base_price_ex_vat * (1-p2.discount_percent/100.0) * (1+p2.vat_percent/100.0),2)
           AS current_retail_price_sek
FROM product_keyword AS pk1
JOIN product_keyword AS pk2 ON pk2.keyword_id=pk1.keyword_id
JOIN product AS p2 ON p2.product_id=pk2.product_id
WHERE pk1.product_id = @given_product_id
  AND p2.product_id <> @given_product_id
ORDER BY p2.product_id;

-- Q5 | Section 7.5 | Department products and average rating
-- Execute SET and SELECT in the same connection.
SET @given_department_id = 1010;
SELECT p.product_id, p.title, p.short_description,
       ROUND(p.base_price_ex_vat * (1-p.discount_percent/100.0) * (1+p.vat_percent/100.0),2)
           AS current_retail_price_sek,
       ROUND(AVG(r.stars),2) AS average_rating,
       COUNT(r.customer_id) AS review_count
FROM product AS p
LEFT JOIN review AS r ON r.product_id=p.product_id
WHERE p.department_id=@given_department_id
GROUP BY p.product_id, p.title, p.short_description,
         p.base_price_ex_vat, p.discount_percent, p.vat_percent
ORDER BY p.product_id;

-- Q6 | Section 7.6 | Discounted products, highest discount first
SELECT p.product_id, p.title, p.base_price_ex_vat, p.discount_percent,
       ROUND(p.base_price_ex_vat * (1+p.vat_percent/100.0),2) AS price_before_discount_sek,
       ROUND(p.base_price_ex_vat * (1-p.discount_percent/100.0) * (1+p.vat_percent/100.0),2)
           AS current_retail_price_sek
FROM product AS p
WHERE p.discount_percent > 0
ORDER BY p.discount_percent DESC, p.product_id ASC;

-- Q7 | Section 7.7 | Optional challenge: top 10 best-selling products in the last 30 days
-- All order statuses; current catalogue only. NOW() makes results date-dependent.
-- On 4 December 2026: 2004 (2 units), 2008 (1 unit).
SELECT
    p.product_id,
    p.title,
    SUM(ol.quantity) AS units_sold
FROM order_line AS ol
JOIN sales_order AS so
    ON so.order_id = ol.order_id
JOIN product AS p
    ON p.product_id = ol.product_id
WHERE so.ordered_at >= NOW() - INTERVAL 30 DAY
  AND so.ordered_at <= NOW()
GROUP BY p.product_id, p.title
ORDER BY units_sold DESC, p.product_id ASC
LIMIT 10;
