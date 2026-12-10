USE SocioSphere;

CREATE TABLE IF NOT EXISTS Expense (
    expense_id VARCHAR(20) PRIMARY KEY,
    society_id VARCHAR(20) NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    category VARCHAR(50) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    paid_to VARCHAR(100),
    payment_method VARCHAR(30),
    payment_status VARCHAR(20) DEFAULT 'Pending',
    receipt_URL VARCHAR(255),
    recorded_by VARCHAR(30) NOT NULL,
    expense_date DATE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Expense_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    expense_id VARCHAR(20) NOT NULL,
    old_status VARCHAR(20),
    new_status VARCHAR(20) NOT NULL,
    changed_by VARCHAR(30),
    note VARCHAR(255),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (expense_id) REFERENCES Expense(expense_id)
);

CREATE TABLE IF NOT EXISTS Lost_Found (
    item_id VARCHAR(20) PRIMARY KEY,
    society_id VARCHAR(20) NOT NULL,
    report_type VARCHAR(10) NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    description TEXT,
    category VARCHAR(50) NOT NULL,
    reported_by VARCHAR(30) NOT NULL,
    contact_number VARCHAR(15),
    location VARCHAR(150) NOT NULL,
    image_URL VARCHAR(255),
    item_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Open',
    claimed_by VARCHAR(30),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Lost_Found_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id VARCHAR(20) NOT NULL,
    old_status VARCHAR(20),
    new_status VARCHAR(20) NOT NULL,
    changed_by VARCHAR(30),
    note VARCHAR(255),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (item_id) REFERENCES Lost_Found(item_id)
);
/*
INSERT INTO Expense
(expense_id, society_id, title, description, category, amount,
paid_to, payment_method, payment_status, recorded_by, expense_date)
VALUES
('EXP-101', 'GC-101', 'Lift Repair', 'Repairing the lift in Block A',
'Maintenance', 5000, 'ABC Services', 'UPI', 'Paid', 'gc-admin-1', '2026-12-01'),

('EXP-102', 'GC-101', 'Security Cameras', 'Purchase of CCTV cameras',
'Security', 12000, 'SecureTech', 'Bank Transfer', 'Approved', 'gc-admin-1', '2026-12-03'),

('EXP-103', 'GC-101', 'Garden Maintenance', 'Gardening and plant maintenance',
'Maintenance', 2000, 'Green Gardens', 'Cash', 'Pending', 'gc-admin-1', '2026-12-05');
---------------------------------------------------------------------------------------------
INSERT INTO Expense_Log
(expense_id, old_status, new_status, changed_by, note)
VALUES
('EXP-101', 'Pending', 'Approved', 'gc-admin-1', 'Expense approved'),

('EXP-101', 'Approved', 'Paid', 'gc-admin-1', 'Payment completed'),

('EXP-102', 'Pending', 'Approved', 'gc-admin-1', 'Expense approved');
---------------------------------------------------------------------------------------------
INSERT INTO Lost_Found
(item_id, society_id, report_type, item_name, description,
category, reported_by, contact_number, location, item_date, status, claimed_by)
VALUES

('LF-101', 'GC-101', 'Lost', 'Black Wallet',
'Black leather wallet containing ID cards',
'Accessories', 'gc-res-1', '9876543210',
'Block A Parking', '2026-12-02', 'Open', NULL),

('LF-102', 'GC-101', 'Found', 'Car Keys',
'Keys found near the society park',
'Accessories', 'gc-res-2', '9876543211',
'Society Park', '2026-12-03', 'Returned', 'gc-res-3'),

('LF-103', 'GC-101', 'Lost', 'Bluetooth Earbuds',
'White wireless earbuds in a charging case',
'Electronics', 'gc-res-1', '9876543210',
'Community Hall', '2026-12-04', 'Open', NULL);
----------------------------------------------------------------------------------------------
INSERT INTO Lost_Found_Log
(item_id, old_status, new_status, changed_by, note)
VALUES

('LF-102', NULL, 'Open', 'gc-res-2', 'Found keys reported'),

('LF-102', 'Open', 'Claimed', 'gc-admin-1', 'Claim verified'),

('LF-102', 'Claimed', 'Returned', 'gc-admin-1', 'Keys returned to owner');
*/