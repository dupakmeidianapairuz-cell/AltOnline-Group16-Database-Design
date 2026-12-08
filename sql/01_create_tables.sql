-- AltOnline AB | Group 16 | 1DL301 HT2026 | Milestone 3
-- Task 3 | Section 3.2 | Nine tables
-- Run once on an empty selected group schema only. Do not rerun on the populated server.

-- Run 00_select_database.sql first, in this connection.

CREATE TABLE department (
    department_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    title VARCHAR(120) NOT NULL,
    short_description VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    parent_department_id INT UNSIGNED NULL,
    PRIMARY KEY (department_id),
    CONSTRAINT fk_department_parent FOREIGN KEY (parent_department_id)
        REFERENCES department(department_id)
        ON UPDATE RESTRICT ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE product (
    product_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    title VARCHAR(160) NOT NULL,
    short_description VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    base_price_ex_vat DECIMAL(12,2) NOT NULL,
    vat_percent DECIMAL(5,2) NOT NULL,
    discount_percent DECIMAL(5,2) NOT NULL DEFAULT 0,
    stock_quantity INT UNSIGNED NOT NULL DEFAULT 0,
    is_featured BOOLEAN NOT NULL DEFAULT FALSE,
    department_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (product_id),
    CONSTRAINT fk_product_department FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT ck_product_base_price CHECK (base_price_ex_vat >= 0),
    CONSTRAINT ck_product_vat CHECK (vat_percent >= 0),
    CONSTRAINT ck_product_discount CHECK (discount_percent BETWEEN 0 AND 100),
    CONSTRAINT ck_product_stock CHECK (stock_quantity >= 0),
    CONSTRAINT ck_product_featured CHECK (is_featured IN (0,1))
) ENGINE=InnoDB;

CREATE TABLE keyword (
    keyword_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    keyword_text VARCHAR(100) NOT NULL,
    PRIMARY KEY (keyword_id),
    CONSTRAINT uq_keyword_text UNIQUE (keyword_text)
) ENGINE=InnoDB;

CREATE TABLE product_keyword (
    product_id INT UNSIGNED NOT NULL,
    keyword_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (product_id, keyword_id),
    CONSTRAINT fk_pk_product FOREIGN KEY (product_id)
        REFERENCES product(product_id)
        ON UPDATE RESTRICT ON DELETE CASCADE,
    CONSTRAINT fk_pk_keyword FOREIGN KEY (keyword_id)
        REFERENCES keyword(keyword_id)
        ON UPDATE RESTRICT ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE postal_area (
    country_code CHAR(2) NOT NULL,
    postal_code VARCHAR(12) NOT NULL,
    city VARCHAR(120) NOT NULL,
    PRIMARY KEY (country_code, postal_code),
    CONSTRAINT ck_postal_country_code CHECK (CHAR_LENGTH(country_code) = 2)
) ENGINE=InnoDB;

CREATE TABLE customer (
    customer_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    personal_number VARCHAR(16) NOT NULL,
    email VARCHAR(254) NOT NULL,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    phone VARCHAR(32) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_newsletter_consent BOOLEAN NOT NULL DEFAULT FALSE,
    reg_address_line VARCHAR(255) NOT NULL,
    reg_country_code CHAR(2) NOT NULL,
    reg_postal_code VARCHAR(12) NOT NULL,
    PRIMARY KEY (customer_id),
    CONSTRAINT uq_customer_personal_number UNIQUE (personal_number),
    CONSTRAINT uq_customer_email UNIQUE (email),
    CONSTRAINT fk_customer_postal FOREIGN KEY (reg_country_code, reg_postal_code)
        REFERENCES postal_area(country_code, postal_code)
        ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT ck_customer_newsletter CHECK (is_newsletter_consent IN (0, 1))
) ENGINE=InnoDB;

CREATE TABLE sales_order (
    order_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    payment_reference CHAR(64) NOT NULL,
    ordered_at DATETIME NOT NULL,
    status VARCHAR(16) NOT NULL DEFAULT 'new',
    last_changed_at DATETIME NOT NULL,
    tracking_number VARCHAR(100) NULL,
    shipping_name VARCHAR(170) NOT NULL,
    ship_address_line VARCHAR(255) NOT NULL,
    ship_country_code CHAR(2) NOT NULL,
    ship_postal_code VARCHAR(12) NOT NULL,
    customer_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (order_id),
    CONSTRAINT uq_sales_order_payment UNIQUE (payment_reference),
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id)
        ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT fk_order_postal FOREIGN KEY (ship_country_code, ship_postal_code)
        REFERENCES postal_area(country_code, postal_code)
        ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT ck_order_payment_length CHECK (CHAR_LENGTH(payment_reference) = 64),
    CONSTRAINT ck_order_status CHECK (status IN ('new', 'open', 'dispatched')),
    CONSTRAINT ck_order_change_time CHECK (last_changed_at >= ordered_at)
) ENGINE=InnoDB;

CREATE TABLE order_line (
    order_id INT UNSIGNED NOT NULL,
    line_no INT UNSIGNED NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    unit_base_price_ex_vat DECIMAL(12,2) NOT NULL,
    discount_percent_at_purchase DECIMAL(5,2) NOT NULL,
    vat_percent_at_purchase DECIMAL(5,2) NOT NULL,
    product_title_at_purchase VARCHAR(160) NOT NULL,
    product_id INT UNSIGNED NULL,
    PRIMARY KEY (order_id, line_no),
    CONSTRAINT fk_line_order FOREIGN KEY (order_id)
        REFERENCES sales_order(order_id)
        ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT fk_line_product FOREIGN KEY (product_id)
        REFERENCES product(product_id)
        ON UPDATE RESTRICT ON DELETE SET NULL,
    CONSTRAINT ck_line_number CHECK (line_no > 0),
    CONSTRAINT ck_line_quantity CHECK (quantity > 0),
    CONSTRAINT ck_line_price CHECK (unit_base_price_ex_vat >= 0),
    CONSTRAINT ck_line_discount CHECK (discount_percent_at_purchase BETWEEN 0 AND 100),
    CONSTRAINT ck_line_vat CHECK (vat_percent_at_purchase >= 0)
) ENGINE=InnoDB;

CREATE TABLE review (
    customer_id INT UNSIGNED NOT NULL,
    product_id INT UNSIGNED NOT NULL,
    stars TINYINT UNSIGNED NOT NULL,
    review_text TEXT NULL,
    reviewed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (customer_id, product_id),
    CONSTRAINT fk_review_customer FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id)
        ON UPDATE RESTRICT ON DELETE CASCADE,
    CONSTRAINT fk_review_product FOREIGN KEY (product_id)
        REFERENCES product(product_id)
        ON UPDATE RESTRICT ON DELETE CASCADE,
    CONSTRAINT ck_review_stars CHECK (stars BETWEEN 1 AND 5)
) ENGINE=InnoDB;

SHOW TABLES;
