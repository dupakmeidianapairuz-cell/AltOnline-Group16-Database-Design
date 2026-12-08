-- AltOnline AB | Group 16 | 1DL301 HT2026 | Milestone 3
-- Sections 3.4, 4, 5, 6, 7.4 and 8.3 | Validation and evidence
-- Read-only checks on the final sample; no database changes.

-- Row-count audit (80 rows in nine tables in the final sample).
SELECT 'customer' AS table_name, COUNT(*) AS row_count FROM customer
UNION ALL SELECT 'department', COUNT(*) FROM department
UNION ALL SELECT 'keyword', COUNT(*) FROM keyword
UNION ALL SELECT 'order_line', COUNT(*) FROM order_line
UNION ALL SELECT 'postal_area', COUNT(*) FROM postal_area
UNION ALL SELECT 'product', COUNT(*) FROM product
UNION ALL SELECT 'product_keyword', COUNT(*) FROM product_keyword
UNION ALL SELECT 'review', COUNT(*) FROM review
UNION ALL SELECT 'sales_order', COUNT(*) FROM sales_order;

-- Section 5.1 | Root count (expected 1)
SELECT COUNT(*) AS root_count
FROM department
WHERE parent_department_id IS NULL;

-- Section 5.2 | Immediate children of each top-level department (3 each)
SELECT d.title,
       COUNT(c.department_id) AS child_count
FROM department AS d
JOIN department AS home
    ON d.parent_department_id = home.department_id
LEFT JOIN department AS c
    ON c.parent_department_id = d.department_id
WHERE home.parent_department_id IS NULL
GROUP BY d.department_id, d.title;

-- Section 5.3 | Departments reachable from root (24)
WITH RECURSIVE department_tree AS (
    SELECT department_id
    FROM department
    WHERE parent_department_id IS NULL

    UNION ALL

    SELECT d.department_id
    FROM department AS d
    JOIN department_tree AS dt
        ON d.parent_department_id = dt.department_id
)
SELECT COUNT(*) AS reachable_departments
FROM department_tree;

-- Section 5.4 | Leaf and non-leaf product counts (15 and 0)
SELECT COUNT(*) AS products_in_leaf_departments
FROM product AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM department AS d
    WHERE d.parent_department_id = p.department_id
);

SELECT COUNT(*) AS products_in_non_leaf_departments
FROM product AS p
WHERE EXISTS (
    SELECT 1
    FROM department AS d
    WHERE d.parent_department_id = p.department_id
);

-- Section 5.5 | Order lines per order (5001: 2; 5002: 1)
SELECT so.order_id,
       so.status,
       COUNT(ol.line_no) AS line_count
FROM sales_order AS so
LEFT JOIN order_line AS ol
    ON so.order_id = ol.order_id
GROUP BY so.order_id, so.status
ORDER BY so.order_id;

-- Expected: 2004, 2 reviewers, 4.50 average.
SELECT product_id,COUNT(DISTINCT customer_id) AS reviewer_count,ROUND(AVG(stars),2) AS average_rating
FROM review GROUP BY product_id HAVING COUNT(DISTINCT customer_id)>=2;
-- Expected historical order totals: 5001=25000.00, 5002=10000.00 SEK.
SELECT order_id, ROUND(SUM(quantity*unit_base_price_ex_vat*(1-discount_percent_at_purchase/100.0)*(1+vat_percent_at_purchase/100.0)),2) AS order_total_sek
FROM order_line GROUP BY order_id ORDER BY order_id;

-- Actual schema metadata. Count expected: 9 PK, 4 UNIQUE, 11 FK, 16 CHECK (40 total).
SELECT constraint_type, COUNT(*) AS constraint_count
FROM information_schema.table_constraints WHERE constraint_schema=DATABASE()
GROUP BY constraint_type ORDER BY constraint_type;
SELECT table_name,constraint_name,constraint_type
FROM information_schema.table_constraints WHERE constraint_schema=DATABASE()
ORDER BY table_name,constraint_type,constraint_name;
-- Expected: 13 column mappings for 11 foreign keys (two composite FKs).
SELECT table_name,constraint_name,column_name,referenced_table_name,referenced_column_name
FROM information_schema.key_column_usage WHERE table_schema=DATABASE() AND referenced_table_name IS NOT NULL
ORDER BY table_name,constraint_name,ordinal_position;
SELECT table_name,constraint_name,referenced_table_name,update_rule,delete_rule
FROM information_schema.referential_constraints WHERE constraint_schema=DATABASE()
ORDER BY table_name,constraint_name;
SHOW INDEX FROM product;
SHOW CREATE TABLE department;

-- Supporting SELECTs reconstructed from the displayed report result grids.
-- Section 4.2 | Product assignments (15 rows).
SELECT p.product_id, p.title AS product_name, d.department_id, d.title AS department
FROM product AS p
JOIN department AS d ON p.department_id = d.department_id
ORDER BY p.product_id;

-- Section 4.3 | Featured flags (8 true among 15 rows).
SELECT product_id, title AS product_name, is_featured
FROM product
ORDER BY product_id;

-- Section 4.4 | Customer and order tables (fictional sample).
SELECT customer_id, personal_number, email, first_name, last_name
FROM customer
ORDER BY customer_id;

SELECT * FROM sales_order
ORDER BY order_id;

SELECT * FROM order_line
ORDER BY order_id, line_no;

-- Section 4.5 | Reviews.
SELECT * FROM review
ORDER BY customer_id, product_id;

-- Section 7.4 | Product-keyword reference table (all 15 associations).
SELECT p.product_id, p.title AS product_name, k.keyword_id, k.keyword_text
FROM product AS p
JOIN product_keyword AS pk ON p.product_id = pk.product_id
JOIN keyword AS k ON pk.keyword_id = k.keyword_id
ORDER BY p.product_id, k.keyword_id;

-- These checks describe the current sample, not enforcement of every future business rule.
