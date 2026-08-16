-- Create database if not exists
CREATE DATABASE IF NOT EXISTS expense_system_development CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE expense_system_development;

-- Create categories table
CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create expenses table
CREATE TABLE IF NOT EXISTS expenses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  description VARCHAR(255) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  date DATE NOT NULL,
  category_id INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT,
  INDEX idx_category_id (category_id),
  INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed categories
INSERT INTO categories (name) VALUES
  ('Food'),
  ('Transport'),
  ('Supplies'),
  ('Entertainment'),
  ('Utilities'),
  ('Shopping'),
  ('Bills'),
  ('Healthcare'),
  ('Education'),
  ('Travel'),
  ('Personal'),
  ('Other')
ON DUPLICATE KEY UPDATE name=name;

-- Seed expenses
INSERT INTO expenses (description, amount, date, category_id) VALUES
('Team Lunch at Italian Restaurant', 1500.50, CURDATE() - INTERVAL 14 DAY, 1),
('Grab to Client Meeting', 350.00, CURDATE() - INTERVAL 12 DAY, 2),
('Office Supplies - Pens and Paper', 450.75, CURDATE() - INTERVAL 10 DAY, 3),
('Team Building Dinner', 2800.00, CURDATE() - INTERVAL 9 DAY, 1),
('Taxi to Airport', 800.00, CURDATE() - INTERVAL 8 DAY, 2),
('Coffee and Snacks for Meeting', 250.25, CURDATE() - INTERVAL 7 DAY, 1),
('Printer Ink Cartridges', 680.00, CURDATE() - INTERVAL 6 DAY, 3),
('Uber for Site Visit', 420.50, CURDATE() - INTERVAL 5 DAY, 2),
('Client Lunch Meeting', 1850.00, CURDATE() - INTERVAL 4 DAY, 1),
('Office Cleaning Supplies', 320.00, CURDATE() - INTERVAL 3 DAY, 3),
('Team Movie Night', 1200.00, CURDATE() - INTERVAL 2 DAY, 4),
('Internet Bill', 2500.00, CURDATE() - INTERVAL 2 DAY, 5),
('Breakfast Meeting with Client', 580.00, CURDATE() - INTERVAL 1 DAY, 1),
('Bus Tickets for Conference', 150.00, CURDATE() - INTERVAL 1 DAY, 2),
('Electricity Bill', 3200.00, CURDATE(), 5);

-- Create test database and grant privileges to the app user
CREATE DATABASE IF NOT EXISTS expense_system_test CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
GRANT ALL PRIVILEGES ON expense_system_test.* TO 'expense_user'@'%';