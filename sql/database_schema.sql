-- Timeout Cafe Management System Database Schema
-- Created: 2024
-- Version: 1.0

-- Create Database
CREATE DATABASE IF NOT EXISTS timeout_cafe CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE timeout_cafe;

-- ===================================
-- TABLE: customers
-- ===================================
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(255),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_customer_phone (phone),
    INDEX idx_customer_email (email)
);

-- ===================================
-- TABLE: employees
-- ===================================
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    role ENUM('Manager', 'Barista', 'Chef', 'Server') NOT NULL,
    shift_start TIME,
    shift_end TIME,
    salary DECIMAL(10,2),
    phone VARCHAR(20),
    status ENUM('active', 'inactive') DEFAULT 'active',
    hire_date DATE DEFAULT (CURRENT_DATE),
    INDEX idx_employee_role (role),
    INDEX idx_employee_status (status)
);

-- ===================================
-- TABLE: menu_items
-- ===================================
CREATE TABLE menu_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    type ENUM('Coffee', 'Food', 'Beverages', 'Snacks') NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT,
    image_url TEXT,
    available BOOLEAN DEFAULT TRUE,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_menu_type (type),
    INDEX idx_menu_available (available),
    INDEX idx_menu_price (price)
);

-- ===================================
-- TABLE: orders
-- ===================================
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) DEFAULT 0,
    status ENUM('pending', 'preparing', 'ready', 'completed', 'cancelled') DEFAULT 'pending',
    payment_method ENUM('cash', 'card', 'upi') DEFAULT 'cash',
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE SET NULL,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE SET NULL,
    INDEX idx_order_date (order_date),
    INDEX idx_order_status (status),
    INDEX idx_order_payment (payment_method)
);

-- ===================================
-- TABLE: order_details
-- ===================================
CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    menu_item_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (menu_item_id) REFERENCES menu_items(id) ON DELETE CASCADE,
    INDEX idx_order_details_order (order_id),
    INDEX idx_order_details_item (menu_item_id)
);

-- ===================================
-- TABLE: inventory
-- ===================================
CREATE TABLE inventory (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    current_quantity INT DEFAULT 0,
    unit VARCHAR(50) NOT NULL,
    reorder_level INT DEFAULT 10,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_inventory_quantity (current_quantity),
    INDEX idx_inventory_reorder (reorder_level)
);

-- ===================================
-- SAMPLE DATA INSERTION
-- ===================================

-- Insert Sample Employees
INSERT INTO employees (name, role, shift_start, shift_end, salary, phone) VALUES 
    ('Ravi Manager', 'Manager', '07:00', '21:00', 35000, '9988776655'),
    ('Sunita Barista', 'Barista', '07:00', '15:00', 18000, '9988776656'),
    ('Vikram Chef', 'Chef', '09:00', '21:00', 25000, '9988776657'),
    ('Meera Server', 'Server', '11:00', '19:00', 15000, '9988776658');

-- Insert Sample Menu Items
INSERT INTO menu_items (name, type, price, description, image_url) VALUES 
    ('Cappuccino', 'Coffee', 80, 'Rich espresso with steamed milk foam', 'https://images.unsplash.com/photo-1572442388796-11668a67e53d?w=400&h=300&fit=crop'),
    ('Latte', 'Coffee', 90, 'Smooth espresso with steamed milk', 'https://images.unsplash.com/photo-1561882468-9110e03e0f78?w=400&h=300&fit=crop'),
    ('Black Coffee', 'Coffee', 60, 'Pure coffee without milk', 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=400&h=300&fit=crop'),
    ('Americano', 'Coffee', 70, 'Espresso diluted with hot water', 'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=400&h=300&fit=crop'),
    ('Mocha', 'Coffee', 110, 'Espresso with chocolate and steamed milk', 'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=400&h=300&fit=crop'),
    ('Espresso', 'Coffee', 50, 'Strong concentrated coffee', 'https://images.unsplash.com/photo-1510707577719-ae7c14805e3a?w=400&h=300&fit=crop'),
    
    ('Veg Burger', 'Food', 120, 'Grilled veggie patty with fresh vegetables', 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=400&h=300&fit=crop'),
    ('Chicken Burger', 'Food', 170, 'Juicy chicken patty with lettuce and tomato', 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&h=300&fit=crop'),
    ('Pasta Alfredo', 'Food', 120, 'Creamy white sauce pasta', 'https://images.unsplash.com/photo-1621996346565-e3dbc353d2e5?w=400&h=300&fit=crop'),
    ('Pizza Margherita', 'Food', 180, 'Classic pizza with tomato, mozzarella, and basil', 'https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?w=400&h=300&fit=crop'),
    ('Grilled Sandwich', 'Food', 80, 'Toasted sandwich with vegetables and cheese', 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=400&h=300&fit=crop'),
    ('Caesar Salad', 'Food', 90, 'Fresh lettuce with caesar dressing and croutons', 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=400&h=300&fit=crop'),
    
    ('Fresh Lime Soda', 'Beverages', 45, 'Refreshing lime with soda', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=400&h=300&fit=crop'),
    ('Mango Shake', 'Beverages', 70, 'Thick mango milkshake', 'https://images.unsplash.com/photo-1553909489-cd47e0ef937f?w=400&h=300&fit=crop'),
    ('Fresh Orange Juice', 'Beverages', 60, 'Freshly squeezed orange juice', 'https://images.unsplash.com/photo-1621506289937-a8e4df240d0b?w=400&h=300&fit=crop'),
    ('Iced Tea', 'Beverages', 40, 'Chilled tea with lemon', 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=400&h=300&fit=crop'),
    ('Chocolate Milkshake', 'Beverages', 80, 'Rich chocolate milkshake', 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=400&h=300&fit=crop'),
    ('Coconut Water', 'Beverages', 35, 'Natural coconut water', 'https://images.unsplash.com/photo-1447175008436-054170c2e979?w=400&h=300&fit=crop'),
    
    ('Samosa', 'Snacks', 25, 'Crispy fried pastry with spiced filling', 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=400&h=300&fit=crop'),
    ('French Fries', 'Snacks', 60, 'Golden crispy potato fries', 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400&h=300&fit=crop'),
    ('Garlic Bread', 'Snacks', 65, 'Toasted bread with garlic butter', 'https://images.unsplash.com/photo-1619096252214-ef06c45683e3?w=400&h=300&fit=crop'),
    ('Onion Rings', 'Snacks', 55, 'Crispy battered onion rings', 'https://images.unsplash.com/photo-1639024471283-03518883512d?w=400&h=300&fit=crop'),
    ('Nachos', 'Snacks', 85, 'Tortilla chips with cheese and salsa', 'https://images.unsplash.com/photo-1513456852971-30c0b8199d4d?w=400&h=300&fit=crop'),
    ('Spring Rolls', 'Snacks', 70, 'Crispy vegetable spring rolls', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=400&h=300&fit=crop');

-- Insert Sample Inventory Items
INSERT INTO inventory (name, current_quantity, unit, reorder_level) VALUES 
    ('Coffee Beans', 50, 'kg', 10),
    ('Milk', 25, 'liters', 5),
    ('Bread', 20, 'loaves', 8),
    ('Cheese', 12, 'kg', 3),
    ('Tomatoes', 25, 'kg', 5),
    ('Potatoes', 40, 'kg', 10),
    ('Chicken', 15, 'kg', 5),
    ('Garlic', 3, 'kg', 1),
    ('Onions', 30, 'kg', 8),
    ('Lettuce', 10, 'kg', 3),
    ('Pasta', 20, 'packets', 5),
    ('Pizza Base', 15, 'pieces', 5),
    ('Mozzarella', 8, 'kg', 2),
    ('Orange', 20, 'kg', 5),
    ('Mango', 15, 'kg', 3),
    ('Lime', 10, 'kg', 2),
    ('Tea Leaves', 5, 'kg', 1),
    ('Chocolate Syrup', 8, 'bottles', 2),
    ('Coconut', 12, 'pieces', 3),
    ('Oil', 10, 'liters', 2);

-- ===================================
-- USEFUL VIEWS
-- ===================================

-- View for Order Summary with Customer and Employee Details
CREATE VIEW order_summary AS
SELECT 
    o.id as order_id,
    o.order_date,
    o.total_amount,
    o.status,
    o.payment_method,
    COALESCE(c.name, 'Walk-in Customer') as customer_name,
    c.phone as customer_phone,
    COALESCE(e.name, 'Unknown') as employee_name,
    e.role as employee_role
FROM orders o 
LEFT JOIN customers c ON o.customer_id = c.id 
LEFT JOIN employees e ON o.employee_id = e.id;

-- View for Low Stock Items
CREATE VIEW low_stock_items AS
SELECT 
    name,
    current_quantity,
    unit,
    reorder_level,
    (reorder_level - current_quantity) as shortage
FROM inventory 
WHERE current_quantity <= reorder_level;

-- View for Daily Sales Summary
CREATE VIEW daily_sales AS
SELECT 
    DATE(order_date) as sale_date,
    COUNT(*) as total_orders,
    SUM(total_amount) as total_revenue,
    AVG(total_amount) as average_order_value
FROM orders 
WHERE status = 'completed'
GROUP BY DATE(order_date)
ORDER BY sale_date DESC;

-- ===================================
-- STORED PROCEDURES
-- ===================================

DELIMITER //

-- Procedure to get sales report for a date range
CREATE PROCEDURE GetSalesReport(
    IN start_date DATE,
    IN end_date DATE
)
BEGIN
    SELECT 
        DATE(o.order_date) as date,
        COUNT(*) as orders,
        SUM(o.total_amount) as revenue,
        AVG(o.total_amount) as avg_order_value,
        e.name as top_employee
    FROM orders o
    LEFT JOIN employees e ON o.employee_id = e.id
    WHERE DATE(o.order_date) BETWEEN start_date AND end_date
    AND o.status = 'completed'
    GROUP BY DATE(o.order_date), e.id
    ORDER BY DATE(o.order_date) DESC;
END //

-- Procedure to update inventory after order
CREATE PROCEDURE UpdateInventoryAfterOrder(
    IN order_id INT
)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE item_name VARCHAR(255);
    DECLARE item_quantity INT;
    
    DECLARE cur CURSOR FOR 
        SELECT mi.name, od.quantity
        FROM order_details od
        JOIN menu_items mi ON od.menu_item_id = mi.id
        WHERE od.order_id = order_id;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN cur;
    
    read_loop: LOOP
        FETCH cur INTO item_name, item_quantity;
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        -- Update inventory based on menu item usage
        -- This is a simplified example - in reality you'd have ingredient mappings
        UPDATE inventory 
        SET current_quantity = current_quantity - item_quantity 
        WHERE name LIKE CONCAT('%', item_name, '%') 
        AND current_quantity >= item_quantity;
        
    END LOOP;
    
    CLOSE cur;
END //

DELIMITER ;

-- ===================================
-- INDEXES FOR PERFORMANCE
-- ===================================

-- Additional indexes for better query performance
CREATE INDEX idx_orders_date_status ON orders(order_date, status);
CREATE INDEX idx_order_details_composite ON order_details(order_id, menu_item_id);
CREATE INDEX idx_customers_name ON customers(name);
CREATE INDEX idx_employees_name_role ON employees(name, role);
CREATE INDEX idx_menu_items_name_type ON menu_items(name, type);

-- ===================================
-- TRIGGERS
-- ===================================

DELIMITER //

-- Trigger to update order total when order details are inserted
CREATE TRIGGER update_order_total_after_insert
AFTER INSERT ON order_details
FOR EACH ROW
BEGIN
    UPDATE orders 
    SET total_amount = (
        SELECT SUM(quantity * price) 
        FROM order_details 
        WHERE order_id = NEW.order_id
    )
    WHERE id = NEW.order_id;
END //

-- Trigger to update order total when order details are updated
CREATE TRIGGER update_order_total_after_update
AFTER UPDATE ON order_details
FOR EACH ROW
BEGIN
    UPDATE orders 
    SET total_amount = (
        SELECT SUM(quantity * price) 
        FROM order_details 
        WHERE order_id = NEW.order_id
    )
    WHERE id = NEW.order_id;
END //

-- Trigger to update order total when order details are deleted
CREATE TRIGGER update_order_total_after_delete
AFTER DELETE ON order_details
FOR EACH ROW
BEGIN
    UPDATE orders 
    SET total_amount = (
        SELECT COALESCE(SUM(quantity * price), 0) 
        FROM order_details 
        WHERE order_id = OLD.order_id
    )
    WHERE id = OLD.order_id;
END //

DELIMITER ;

-- ===================================
-- SAMPLE QUERIES FOR TESTING
-- ===================================

-- Get today's orders
-- SELECT * FROM order_summary WHERE DATE(order_date) = CURDATE();

-- Get low stock items
-- SELECT * FROM low_stock_items;

-- Get daily sales for last 7 days
-- SELECT * FROM daily_sales LIMIT 7;

-- Get top selling items
-- SELECT mi.name, SUM(od.quantity) as total_sold
-- FROM order_details od
-- JOIN menu_items mi ON od.menu_item_id = mi.id
-- JOIN orders o ON od.order_id = o.id
-- WHERE o.status = 'completed'
-- GROUP BY mi.id, mi.name
-- ORDER BY total_sold DESC
-- LIMIT 10;

-- Get employee performance
-- SELECT e.name, e.role, COUNT(o.id) as orders_handled, SUM(o.total_amount) as revenue_generated
-- FROM employees e
-- LEFT JOIN orders o ON e.id = o.employee_id AND o.status = 'completed'
-- WHERE e.status = 'active'
-- GROUP BY e.id, e.name, e.role
-- ORDER BY orders_handled DESC;
