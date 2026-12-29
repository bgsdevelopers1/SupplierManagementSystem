-- Cloudflare D1 (SQLite) Schema & Seed Data for Supplier Management System

CREATE TABLE IF NOT EXISTS admin (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL,
  password TEXT NOT NULL
);

INSERT OR IGNORE INTO admin (id, username, password) VALUES
(1, 'admin', 'admin123');

CREATE TABLE IF NOT EXISTS area (
  area_id INTEGER PRIMARY KEY AUTOINCREMENT,
  area_name TEXT NOT NULL,
  area_code TEXT NOT NULL
);

INSERT OR IGNORE INTO area (area_id, area_name, area_code) VALUES
(1, 'Sarkhej', 'SRKJ'),
(2, 'Vastrapur', 'VSTR'),
(3, 'Maninagar', 'MNGR'),
(4, 'New Ranip', 'NRANIP'),
(5, 'Vejalpur', 'VJLP');

CREATE TABLE IF NOT EXISTS categories (
  cat_id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_name TEXT NOT NULL,
  cat_details TEXT
);

INSERT OR IGNORE INTO categories (cat_id, cat_name, cat_details) VALUES
(1, 'Fast Food', ''),
(2, 'Bread Buns', ''),
(3, 'Counter Cakes', ''),
(4, 'Deserts', ''),
(5, 'Pastry Rs - 55', ''),
(6, 'Pastry Rs - 60', ''),
(7, 'Pastry Rs - 65', ''),
(8, 'Pastry Rs - 70', ''),
(9, 'Add On Items', ''),
(10, 'Cakes', ''),
(11, 'Cheese Cake', '');

CREATE TABLE IF NOT EXISTS distributor (
  dist_id INTEGER PRIMARY KEY AUTOINCREMENT,
  dist_name TEXT NOT NULL,
  dist_email TEXT,
  dist_phone TEXT NOT NULL,
  dist_address TEXT
);

INSERT OR IGNORE INTO distributor (dist_id, dist_name, dist_email, dist_phone, dist_address) VALUES
(1, 'Nishant Shah', 'nishant45@gmail.com', '8980769792', 'Alpha Mall, Vastrapur, Ahmedabad'),
(2, 'Rahul Pandey', 'rahul431@gmail.com', '9099432197', 'Gota, S.G. Highway, Ahmedabad'),
(3, 'Pawan Panchal', 'pawan.rocks@gmail.com', '7878025437', 'Modhera Stadium, Ahmedabad'),
(4, 'Pushpak Patel', 'pushpak@gmail.com', '9012376544', 'Navrangpura, Ahmedabad'),
(5, 'Haniket Patel', 'hanipatel@gmail.com', '8980745372', 'CTM, Ahmedabad');

CREATE TABLE IF NOT EXISTS manufacturer (
  man_id INTEGER PRIMARY KEY AUTOINCREMENT,
  man_name TEXT NOT NULL,
  man_email TEXT,
  man_phone TEXT NOT NULL,
  username TEXT NOT NULL,
  password TEXT NOT NULL
);

INSERT OR IGNORE INTO manufacturer (man_id, man_name, man_email, man_phone, username, password) VALUES
(1, 'Suresh Kumar', 'suresh@gmail.com', '9890234510', 'suresh', 'suresh123'),
(2, 'Ankit Pandya', 'ankitp@gmail.com', '8980956231', 'ankit', 'ankit123'),
(3, 'Paawan Shah', 'paawanshah@gmail.com', '9934672300', 'paawan', 'paawan123'),
(4, 'Jainish Shah', 'jainishshah@gmail.com', '9807634905', 'jainish', 'jainish123'),
(5, 'Krupal Joshi', 'krupal12@yahoo.co.in', '7634507610', 'krupal', 'krupal123'),
(6, 'janobe sourcecode', 'janobe@gmail.com', '9876565421', 'janobe', 'janobe');

CREATE TABLE IF NOT EXISTS retailer (
  retailer_id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL,
  password TEXT NOT NULL,
  address TEXT NOT NULL,
  area_id INTEGER NOT NULL REFERENCES area(area_id),
  phone TEXT NOT NULL,
  email TEXT
);

INSERT OR IGNORE INTO retailer (retailer_id, username, password, address, area_id, phone, email) VALUES
(1, 'altaf', 'altaf123', 'A4 Ali Abad Appt, Kajal Park Soci, Sarkhej Road, Ahmedabad', 1, '9978454323', 'altafneva@gmail.com'),
(2, 'nayan', 'nayan123', 'Opp. Shivalik Complex, Vastrapur, Ahmedabad', 2, '9898906523', 'nayan@gmail.com'),
(3, 'nishit', 'nishit123', 'B/H Kakariya Lake, Maninagar, Ahmedabad', 3, '8980941941', 'nishit@gmail.com'),
(4, 'dharmil', 'dharmil123', 'Near Vejalpur Police Station, Vejalpur, Ahmedabad', 5, '7865340091', 'dharmil123@gmail.com'),
(5, 'rajesh', 'rajesh123', 'C4-Pushpak Complex, New Ranip, Ahmedabad', 4, '7898902365', 'rajesh123@gmail.com');

CREATE TABLE IF NOT EXISTS unit (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  unit_name TEXT NOT NULL,
  unit_details TEXT
);

INSERT OR IGNORE INTO unit (id, unit_name, unit_details) VALUES
(1, 'KG', 'Kilo Gram'),
(2, 'PCS', 'Pieces'),
(3, 'LTR', 'Litre');

CREATE TABLE IF NOT EXISTS products (
  pro_id INTEGER PRIMARY KEY AUTOINCREMENT,
  pro_name TEXT NOT NULL,
  pro_desc TEXT,
  pro_price REAL NOT NULL,
  unit INTEGER NOT NULL REFERENCES unit(id) ON UPDATE CASCADE,
  pro_cat INTEGER NOT NULL REFERENCES categories(cat_id) ON UPDATE CASCADE,
  quantity INTEGER DEFAULT NULL
);

INSERT OR IGNORE INTO products (pro_id, pro_name, pro_desc, pro_price, unit, pro_cat, quantity) VALUES
(1, 'Butter Puff', '', 16.670, 2, 1, NULL),
(2, 'Corn Puff', '', 16.670, 2, 1, NULL),
(3, 'Garlic Cheese Roll', '', 39.570, 2, 1, NULL),
(4, 'Butter Stuffed Bun', '', 42.000, 2, 1, NULL),
(5, 'Paneer Tikka S. Bun', '', 52.500, 2, 1, NULL),
(6, 'Burger Bun 4 PCS', '', 42.000, 2, 2, NULL),
(7, 'Hot Dog Bun 4 PCS', '', 46.000, 2, 2, NULL),
(8, 'Garlic Lauf', '', 47.230, 2, 2, NULL),
(9, 'Dabeli Bun 12 PCS', '', 48.500, 2, 2, NULL),
(10, 'Pizza Base 4 PCS', '', 35.650, 2, 2, NULL),
(11, 'Pizza Sauce', '', 120.000, 1, 9, 60),
(12, 'Sweet Onion Sauce', '', 112.000, 1, 9, 74),
(13, 'Strawberry Cake 1 KG', '', 381.670, 1, 3, NULL),
(14, 'Choco Chips Cake 1 KG', '', 480.000, 1, 3, NULL),
(15, 'Belgium Cake 1 KG', '', 395.670, 1, 3, NULL),
(16, 'soup 34', 'asd', 23.000, 2, 5, 0);

CREATE TABLE IF NOT EXISTS orders (
  order_id INTEGER PRIMARY KEY AUTOINCREMENT,
  date TEXT NOT NULL,
  retailer_id INTEGER NOT NULL REFERENCES retailer(retailer_id) ON UPDATE CASCADE,
  approved INTEGER NOT NULL DEFAULT 0,
  status INTEGER NOT NULL DEFAULT 0,
  total_amount REAL NOT NULL
);

INSERT OR IGNORE INTO orders (order_id, date, retailer_id, approved, status, total_amount) VALUES
(1, '2015-04-28', 2, 1, 1, 4780.150),
(2, '2015-04-28', 4, 1, 1, 5119.500),
(3, '2015-04-28', 1, 1, 1, 8891.680),
(4, '2015-04-28', 5, 1, 1, 7888.960),
(5, '2015-04-28', 5, 1, 0, 8919.880),
(6, '2020-12-07', 1, 0, 0, 50.010);

CREATE TABLE IF NOT EXISTS order_items (
  order_items_id INTEGER PRIMARY KEY AUTOINCREMENT,
  order_id INTEGER NOT NULL REFERENCES orders(order_id) ON UPDATE CASCADE,
  pro_id INTEGER NOT NULL REFERENCES products(pro_id) ON UPDATE CASCADE,
  quantity INTEGER NOT NULL
);

INSERT OR IGNORE INTO order_items (order_items_id, order_id, pro_id, quantity) VALUES
(1, 1, 1, 20),
(2, 1, 2, 15),
(3, 1, 5, 10),
(4, 1, 8, 5),
(5, 1, 10, 8),
(6, 1, 11, 10),
(7, 1, 13, 2),
(8, 1, 15, 3),
(9, 2, 4, 20),
(10, 2, 5, 5),
(11, 2, 7, 10),
(12, 2, 9, 10),
(13, 2, 12, 6),
(14, 2, 14, 5),
(15, 3, 1, 2),
(16, 3, 2, 4),
(17, 3, 3, 3),
(18, 3, 4, 8),
(19, 3, 5, 10),
(20, 3, 6, 12),
(21, 3, 8, 4),
(22, 3, 11, 10),
(23, 3, 13, 3),
(24, 3, 14, 5),
(25, 3, 15, 6),
(26, 4, 2, 12),
(27, 4, 4, 30),
(28, 4, 8, 4),
(29, 4, 11, 20),
(30, 4, 14, 8),
(31, 5, 1, 1),
(32, 5, 2, 3),
(33, 5, 3, 5),
(34, 5, 4, 15),
(35, 5, 6, 30),
(36, 5, 8, 45),
(37, 5, 12, 20),
(38, 5, 14, 5),
(39, 6, 1, 1),
(40, 6, 2, 2);

CREATE TABLE IF NOT EXISTS invoice (
  invoice_id INTEGER PRIMARY KEY AUTOINCREMENT,
  order_id INTEGER NOT NULL REFERENCES orders(order_id) ON UPDATE CASCADE,
  retailer_id INTEGER NOT NULL REFERENCES retailer(retailer_id) ON UPDATE CASCADE,
  dist_id INTEGER NOT NULL REFERENCES distributor(dist_id) ON UPDATE CASCADE,
  date TEXT NOT NULL,
  total_amount REAL NOT NULL,
  comments TEXT
);

INSERT OR IGNORE INTO invoice (invoice_id, order_id, retailer_id, dist_id, date, total_amount, comments) VALUES
(1, 2, 4, 3, '2015-04-28', 5119.500, ''),
(2, 1, 2, 5, '2015-04-28', 4780.150, ''),
(3, 3, 1, 1, '2015-04-28', 8891.680, ''),
(4, 4, 5, 4, '2015-04-28', 7888.960, ''),
(5, 5, 5, 1, '2020-12-07', 8919.880, 'asd');

CREATE TABLE IF NOT EXISTS invoice_items (
  invoice_items_id INTEGER PRIMARY KEY AUTOINCREMENT,
  invoice_id INTEGER NOT NULL REFERENCES invoice(invoice_id) ON UPDATE CASCADE,
  product_id INTEGER NOT NULL REFERENCES products(pro_id) ON UPDATE CASCADE,
  quantity INTEGER NOT NULL
);

INSERT OR IGNORE INTO invoice_items (invoice_items_id, invoice_id, product_id, quantity) VALUES
(1, 1, 4, 20),
(2, 1, 5, 5),
(3, 1, 7, 10),
(4, 1, 9, 10),
(5, 1, 12, 6),
(6, 1, 14, 5),
(7, 2, 1, 20),
(8, 2, 2, 15),
(9, 2, 5, 10),
(10, 2, 8, 5),
(11, 2, 10, 8),
(12, 2, 11, 10),
(13, 2, 13, 2),
(14, 2, 15, 3),
(15, 3, 1, 2),
(16, 3, 2, 4),
(17, 3, 3, 3),
(18, 3, 4, 8),
(19, 3, 5, 10),
(20, 3, 6, 12),
(21, 3, 8, 4),
(22, 3, 11, 10),
(23, 3, 13, 3),
(24, 3, 14, 5),
(25, 3, 15, 6),
(26, 4, 2, 12),
(27, 4, 4, 30),
(28, 4, 8, 4),
(29, 4, 11, 20),
(30, 4, 14, 8);
