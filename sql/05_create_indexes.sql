-- AltOnline AB | Group 16 | 1DL301 HT2026 | Milestone 3
-- Task 6 | Sections 8.1-8.3 | Final indexes
-- Execute once, after capturing BEFORE plans. Both indexes already exist on the deployed server.

CREATE INDEX idx_product_featured
ON product (is_featured, product_id);

CREATE INDEX idx_product_discount_cover
ON product (discount_percent DESC, product_id ASC,
            title, base_price_ex_vat, vat_percent);

ANALYZE TABLE product;
SHOW INDEX FROM product;
