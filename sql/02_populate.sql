-- AltOnline AB | Group 16 | 1DL301 HT2026 | Milestone 3
-- Task 4 | Appendix A | Final sample data
-- Run once on empty tables only; do not rerun on the populated university schema.

-- Execute once on empty tables. Fictional demonstration identities and unusable demo hashes.
-- Execute the INSERT statements in one transaction.
-- Run COMMIT separately after verifying that all INSERT statements completed successfully.
-- Prices in order_line intentionally preserve historical values different from current catalog.
START TRANSACTION;

-- INSERT DEPARTMENT
-- LEVEL 0: ROOT DEPARTMENT
INSERT INTO department
(department_id, title, short_description, description, parent_department_id)
VALUES
(1001, 'AltOnline Home',
    'Welcome to AltOnline',
    'Welcome to AltOnline, your online destination for discovering a wide selection of quality products. Browse our departments to explore electronics, furniture, and other products for your everyday needs. We aim to provide a convenient shopping experience with carefully selected products, competitive prices, and reliable service. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
    NULL
);

-- LEVEL 1: TOP-LEVEL DEPARTMENTS
INSERT INTO department
(department_id, title, short_description, description, parent_department_id)
VALUES
(1002, 'Electronics',
    'Electronic devices and accessories',
    'Explore our electronics department and discover a wide range of devices for work, communication, and entertainment. From computers and tablets to televisions, projectors, and useful accessories, our collection offers products for different needs and preferences. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer nec odio. Praesent libero. Sed cursus ante dapibus diam.',
    1001
),
(1003, 'Furniture',
    'Furniture for every room in your home',
    'Discover furniture designed to make your home comfortable, practical, and welcoming. Our furniture department includes products for living rooms, bedrooms, and kitchens. Whether you are furnishing a new home or improving your existing space, explore different furniture styles and solutions. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
    1001
);

-- LEVEL 2: CHILD DEPARTMENTS
INSERT INTO department
(department_id, title, short_description, description, parent_department_id)
VALUES
-- Electronics
(1004, 'Computers and tablets',
    'Computers, laptops, and tablets',
    'Find computers and tablets for studying, working, and entertainment. This department includes desktop computers, laptops, tablets, and accessories designed to support everyday digital activities. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris.',
    1002
),
(1005, 'TV and video',
    'Televisions and video equipment',
    'Explore televisions and video equipment for your home entertainment needs. Discover different display technologies, screen sizes, and projection solutions. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore.',
    1002
),

-- Furniture
(1006, 'Living Room',
    'Furniture for living rooms',
    'Create a comfortable and welcoming living room with furniture suitable for relaxing and spending time with family and friends. Explore sofas, tables, and other living room furniture. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Excepteur sint occaecat cupidatat non proident.',
    1003
),
(1007, 'Bedroom',
    'Furniture for bedrooms',
    'Make your bedroom comfortable and organized with furniture designed for rest and storage. Explore beds, wardrobes, and other bedroom essentials. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed ut perspiciatis unde omnis iste natus error sit voluptatem.',
    1003
),
(1008, 'Kitchen',
    'Furniture and equipment for kitchens',
    'Explore furniture and equipment that make your kitchen practical and organized. Discover dining tables, kitchen chairs, and useful kitchen solutions. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nemo enim ipsam voluptatem quia voluptas sit aspernatur.',
    1003
);

-- LEVEL 3: CHILDREN OF COMPUTERS AND TABLETS
INSERT INTO department
(department_id, title, short_description, description, parent_department_id)
VALUES
(1009, 'Desktops',
    'Desktop computers for different needs',
    'Discover desktop computers suitable for everyday use, office work, and more demanding applications. Compare different configurations and find a computer that meets your requirements. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1004
),
(1010, 'Laptops',
    'Portable computers for work and study',
    'Explore laptops designed for portability and performance. Find devices suitable for studying, professional work, and entertainment. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1004
),
(1011, 'Tablets',
    'Portable tablets for everyday use',
    'Browse tablets for reading, browsing, entertainment, and productivity. Discover portable devices for home, school, and travel. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1004
),
(1012, 'Accessories',
    'Accessories for computers and tablets',
    'Find useful accessories that complement your computers and tablets. This department includes accessories for desktops, laptops, and tablets. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1004
);

-- LEVEL 3: CHILDREN OF TV AND VIDEO
INSERT INTO department
(department_id, title, short_description, description, parent_department_id)
VALUES
(1013, 'TVs',
    'Televisions for home entertainment',
    'Explore televisions with different screen sizes and display technologies. Find a television suitable for movies, sports, gaming, and everyday viewing. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1005
),
(1014, 'Projectors',
    'Projectors for large-screen viewing',
    'Discover projectors for home entertainment, presentations, and other viewing experiences. Explore different solutions for displaying content on larger screens. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1005
);

-- LEVEL 3: CHILDREN OF LIVING ROOM
INSERT INTO department
(department_id, title, short_description, description, parent_department_id)
VALUES
(1015, 'Sofas',
    'Sofas and seating furniture',
    'Explore sofas designed to provide comfort and style in your living room. Find different sizes and designs for your home. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1006
),
(1016, 'Coffee Tables',
    'Tables for living room spaces',
    'Discover coffee tables that combine functionality and design. Find furniture suitable for different living room layouts. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1006
);

-- LEVEL 3: CHILDREN OF BEDROOM
INSERT INTO department
(department_id, title, short_description, description, parent_department_id)
VALUES
(1017, 'Beds',
    'Beds for comfortable sleeping',
    'Browse beds designed for comfort and everyday use. Explore different styles and sizes for your bedroom. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1007
),
(1018, 'Wardrobes',
    'Storage furniture for bedrooms',
    'Find wardrobes and storage solutions to keep your bedroom organized. Explore furniture with different sizes and storage capacities. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1007
);

-- LEVEL 3: CHILDREN OF KITCHEN
INSERT INTO department
(department_id, title, short_description, description, parent_department_id)
VALUES
(1019, 'Dining Tables',
    'Tables for dining areas',
    'Discover dining tables suitable for everyday meals and gatherings. Explore different sizes and styles for your kitchen or dining area. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1008
),
(1020, 'Kitchen Chairs',
    'Chairs for dining and kitchen areas',
    'Explore chairs designed for dining areas and kitchen spaces. Find comfortable seating options for your home. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1008
);

-- LEVEL 4: CHILDREN OF ACCESSORIES
INSERT INTO department
(department_id, title, short_description, description, parent_department_id)
VALUES
(1021, 'For Desktops',
    'Accessories for desktop computers',
    'Browse accessories designed for desktop computers, including useful equipment for improving productivity and everyday computer use. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1012
),
(1022, 'For Laptops',
    'Accessories for laptops',
    'Discover accessories that support laptop use at home, school, and work. Explore practical products for portability and convenience. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1012
),
(1023, 'For Tablets',
    'Accessories for tablets',
    'Find accessories designed to complement tablets, including products that improve protection, usability, and convenience. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    1012
);

-- Third immediate child of Electronics (added without renumbering existing rows).
INSERT INTO department (department_id, title, short_description, description, parent_department_id)
VALUES (1024, 'Audio', 'Audio equipment', 'Explore audio equipment and accessories.', 1002);

-- INSERT PRODUCT
INSERT INTO product
(product_id, title, short_description, description,
 base_price_ex_vat, vat_percent, discount_percent,
 stock_quantity, is_featured, department_id)
VALUES

-- DESKTOPS (1009)
(2001, 'Desktop Gaming X1', 'High-performance gaming desktop',
 'A powerful desktop computer designed for gaming, multitasking, and demanding applications. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 15000.00, 25.00, 10.00, 12, TRUE, 1009),

(2002, 'Desktop Office Basic', 'Desktop computer for office work',
 'A reliable desktop computer suitable for everyday office tasks, browsing, and productivity. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 7500.00, 25.00, 0.00, 20, FALSE, 1009),

-- LAPTOPS (1010)
(2003, 'Laptop Pro 14', 'Portable laptop for work and study',
 'A lightweight laptop with a high-resolution display, powerful processor, and long battery life. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 12000.00, 25.00, 10.00, 15, TRUE, 1010),

(2004, 'Laptop Air 13', 'Slim laptop for everyday use',
 'A compact and portable laptop suitable for studying, working, and travelling. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 9500.00, 25.00, 5.00, 18, FALSE, 1010),

(2005, 'Laptop Student 15', 'Affordable laptop for students',
 'An affordable laptop designed for students and everyday computing needs. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 6500.00, 25.00, 15.00, 25, TRUE, 1010),

-- TABLETS (1011)
(2006, 'Tablet Air 10', 'Lightweight tablet for daily use',
 'A versatile tablet for reading, browsing, watching videos, and everyday productivity. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 5000.00, 25.00, 0.00, 30, FALSE, 1011),

-- TVs (1013)
(2007, 'Smart TV 55', '55-inch 4K smart television',
 'A 55-inch smart television with 4K resolution and access to popular streaming services. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 8000.00, 25.00, 15.00, 8, TRUE, 1013),

(2008, 'Smart TV 65', '65-inch 4K television',
 'A large 65-inch television designed for an immersive home entertainment experience. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 11000.00, 25.00, 10.00, 6, FALSE, 1013),

-- PROJECTORS (1014)
(2009, 'Projector Home Cinema', 'Projector for home entertainment',
 'A home cinema projector suitable for movies, presentations, and large-screen viewing. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 6000.00, 25.00, 20.00, 10, TRUE, 1014),

-- SOFAS (1015)
(2010, 'Sofa Comfort 3-Seater', 'Three-seat sofa for living rooms',
 'A comfortable three-seater sofa designed for modern living rooms and everyday relaxation. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 9000.00, 25.00, 10.00, 5, TRUE, 1015),

-- COFFEE TABLES (1016)
(2011, 'Coffee Table Oak', 'Modern oak coffee table',
 'A stylish coffee table made for living room spaces, combining practical use with a simple design. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 1800.00, 25.00, 0.00, 14, FALSE, 1016),

-- BEDS (1017)
(2012, 'Bed Frame Double', 'Double bed frame',
 'A durable double bed frame designed to provide support and comfort in the bedroom. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 4500.00, 25.00, 5.00, 7, FALSE, 1017),

-- WARDROBES (1018)
(2013, 'Wardrobe Classic', 'Three-door bedroom wardrobe',
 'A spacious wardrobe with practical storage space for clothes and bedroom accessories. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 5200.00, 25.00, 12.00, 4, TRUE, 1018),

-- DINING TABLES (1019)
(2014, 'Dining Table Nordic', 'Wooden dining table',
 'A wooden dining table suitable for family meals and gatherings. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 3800.00, 25.00, 0.00, 9, FALSE, 1019),

-- KITCHEN CHAIRS (1020)
(2015, 'Kitchen Chair Set', 'Set of four dining chairs',
 'A set of four comfortable chairs designed for kitchens and dining areas. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
 2200.00, 25.00, 10.00, 16, TRUE, 1020);

 -- INSERT POSTAL_AREA
 INSERT INTO postal_area
(country_code, postal_code, city)
VALUES
('SE', '75220', 'Uppsala'),
('SE', '75310', 'Uppsala'),
('SE', '75280', 'Uppsala'),
('SE', '75320', 'Uppsala');

-- INSERT CUSTOMER
INSERT INTO customer
(customer_id, personal_number, email, first_name, last_name, phone,
 password_hash, is_newsletter_consent, reg_address_line,
 reg_country_code, reg_postal_code)
VALUES
(4004, '199001011234', 'anna@example.se', 'Anna', 'Andersson',
 '+46700000001', '$2y$demo_hash_anna', TRUE,
 'Example Street 1', 'SE', '75220'),

(4005, '199202021234', 'erik@example.se', 'Erik', 'Svensson',
 '+46700000002', '$2y$demo_hash_erik', FALSE,
 'Sample Road 2', 'SE', '75310'),
 
(4001, '199503031234', 'sara@example.se', 'Sara', 'Johansson',
 '+46700000003', '$2y$demo_hash_sara', TRUE,
 'Main Street 15', 'SE', '75220'),

(4002, '199604041234', 'oliver@example.se', 'Oliver', 'Larsson',
 '+46700000004', '$2y$demo_hash_oliver', FALSE,
 'Park Road 22', 'SE', '75310'),

(4003, '199705051234', 'emma@example.se', 'Emma', 'Nilsson',
 '+46700000005', '$2y$demo_hash_emma', TRUE,
 'Garden Street 8', 'SE', '75220');

-- INSERT SALES_ORDER: copy the registered address at checkout.
INSERT INTO sales_order
(order_id, payment_reference, ordered_at, status, last_changed_at,
 tracking_number, shipping_name, ship_address_line,
 ship_country_code, ship_postal_code, customer_id)
SELECT 5001, '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef',
       '2026-11-22 12:00:00', 'new', '2026-11-22 12:00:00', NULL,
       CONCAT(first_name, ' ', last_name), reg_address_line,
       reg_country_code, reg_postal_code, customer_id
FROM customer WHERE customer_id = 4004;

INSERT INTO sales_order
(order_id, payment_reference, ordered_at, status, last_changed_at,
 tracking_number, shipping_name, ship_address_line,
 ship_country_code, ship_postal_code, customer_id)
SELECT 5002, '0163456789abcdef01868956789hytcdef0123456789abcdef012345679abcef',
       '2026-11-29 12:00:00', 'new', '2026-11-29 12:00:00', NULL,
       CONCAT(first_name, ' ', last_name), reg_address_line,
       reg_country_code, reg_postal_code, customer_id
FROM customer WHERE customer_id = 4005;

-- INSERT ORDER_LINE
INSERT INTO order_line
(order_id, line_no, quantity, unit_base_price_ex_vat,
 discount_percent_at_purchase, vat_percent_at_purchase,
 product_title_at_purchase, product_id)
VALUES
-- Order 5001: Anna Andersson
(5001, 1, 1, 8000.00, 0.00, 25.00, 'Laptop Air 13', 2004),
(5001, 2, 1, 12000.00, 0.00, 25.00, 'Smart TV 65', 2008),

-- Order 5002: Erik Svensson
(5002, 1, 1, 8000.00, 0.00, 25.00, 'Laptop Air 13', 2004);

INSERT INTO review
(customer_id, product_id, stars, review_text, reviewed_at)
VALUES
(4004, 2004, 5,
 'Excellent laptop. It is lightweight, fast, and has a great battery life. Very satisfied with the purchase.',
 '2026-11-24 10:00:00'),

(4005, 2004, 4,
 'Good laptop with a nice design and smooth performance. The battery life is good, although I expected a little more.',
 '2026-12-01 10:00:00');

 -- Keywords
INSERT INTO keyword
(keyword_id, keyword_text)
VALUES
(3001, 'Desktop'),
(3002, 'Laptop'),
(3003, 'Tablet'),
(3004, 'Computer Accessories'),
(3005, 'Smart TV'),
(3006, 'Projector'),
(3007, 'Sofa'),
(3008, 'Coffee Table'),
(3009, 'Bedroom Furniture'),
(3010, 'Dining Furniture');

-- Product-keyword relationships
INSERT INTO product_keyword (product_id, keyword_id)
VALUES
-- Desktop products
(2001, 3001),
(2002, 3001),

-- Laptop products
(2003, 3002),
(2004, 3002),
(2005, 3002),

-- Tablet product
(2006, 3003),

-- Smart TV products
(2007, 3005),
(2008, 3005),

-- Projector product
(2009, 3006),

-- Sofa product
(2010, 3007),

-- Coffee table product
(2011, 3008),

-- Bedroom furniture products
(2012, 3009),
(2013, 3009),

-- Dining furniture products
(2014, 3010),
(2015, 3010);

-- Run the following statement separately, only after all INSERT statements succeeded.
COMMIT;
