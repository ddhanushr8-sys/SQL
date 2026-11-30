CREATE DATABASE Banking_Fraud_Detection;
USE Banking_Fraud_Detection;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    age INT,
    phone VARCHAR(15),
    city VARCHAR(50)
);
CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(30),
    balance DECIMAL(12,2),
    account_status VARCHAR(20),

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);
CREATE TABLE Locations (
    location_id INT PRIMARY KEY,
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    location_id INT,
    transaction_date DATETIME,
    amount DECIMAL(12,2),
    transaction_type VARCHAR(30),
    payment_status VARCHAR(20),
    channel VARCHAR(30),

    FOREIGN KEY (account_id)
    REFERENCES Accounts(account_id),

    FOREIGN KEY (location_id)
    REFERENCES Locations(location_id)
);
CREATE TABLE Fraud_Alerts (
    alert_id INT PRIMARY KEY AUTO_INCREMENT,
    transaction_id INT,
    alert_reason VARCHAR(255),
    risk_level VARCHAR(20),
    alert_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (transaction_id)
    REFERENCES Transactions(transaction_id)
);
INSERT INTO Customers
(customer_id, customer_name, age, phone, city)
VALUES
(101, 'Arun Kumar', 25, '9000000001', 'Chennai'),
(102, 'Priya Sharma', 30, '9000000002', 'Bangalore'),
(103, 'Rahul Kumar', 35, '9000000003', 'Mumbai'),
(104, 'Sneha Raj', 28, '9000000004', 'Chennai'),
(105, 'Vikram Singh', 40, '9000000005', 'Delhi');
INSERT INTO Accounts
(account_id, customer_id, account_type, balance, account_status)
VALUES
(1001, 101, 'Savings', 50000, 'Active'),
(1002, 102, 'Savings', 80000, 'Active'),
(1003, 103, 'Current', 150000, 'Active'),
(1004, 104, 'Savings', 30000, 'Active'),
(1005, 105, 'Current', 200000, 'Active');
INSERT INTO Locations
(location_id, city, state, country)
VALUES
(1, 'Chennai', 'Tamil Nadu', 'India'),
(2, 'Bangalore', 'Karnataka', 'India'),
(3, 'Mumbai', 'Maharashtra', 'India'),
(4, 'Delhi', 'Delhi', 'India');
INSERT INTO Transactions
(transaction_id, account_id, location_id,
 transaction_date, amount, transaction_type,
 payment_status, channel)
VALUES
(1, 1001, 1, '2026-01-10 09:00:00', 2000, 'UPI', 'Success', 'Mobile'),
(2, 1001, 1, '2026-01-10 09:05:00', 3000, 'UPI', 'Success', 'Mobile'),
(3, 1001, 1, '2026-01-10 09:10:00', 150000, 'Transfer', 'Success', 'Internet'),
(4, 1002, 2, '2026-01-11 10:00:00', 5000, 'UPI', 'Success', 'Mobile'),
(5, 1002, 2, '2026-01-11 10:10:00', 4500, 'UPI', 'Success', 'Mobile'),
(6, 1002, 2, '2026-01-11 10:15:00', 90000, 'Transfer', 'Success', 'Internet'),
(7, 1003, 3, '2026-01-12 11:00:00', 10000, 'Card', 'Success', 'POS'),
(8, 1003, 3, '2026-01-12 11:30:00', 12000, 'Card', 'Success', 'POS'),
(9, 1003, 3, '2026-01-12 12:00:00', 15000, 'UPI', 'Success', 'Mobile'),
(10, 1004, 1, '2026-01-13 09:00:00', 2000, 'UPI', 'Success', 'Mobile'),
(11, 1004, 1, '2026-01-13 09:02:00', 2500, 'UPI', 'Failed', 'Mobile'),
(12, 1004, 1, '2026-01-13 09:04:00', 2500, 'UPI', 'Failed', 'Mobile'),
(13, 1005, 4, '2026-01-14 14:00:00', 20000, 'Card', 'Success', 'POS'),
(14, 1005, 4, '2026-01-14 14:30:00', 25000, 'Transfer', 'Success', 'Internet'),
(15, 1005, 4, '2026-01-14 15:00:00', 180000, 'Transfer', 'Success', 'Internet');

INSERT INTO Customers (customer_id, customer_name, age, phone, city) VALUES
(106, 'Karthik Raj', 26, '9000000106', 'Chennai'),
(107, 'Meena Devi', 32, '9000000107', 'Coimbatore'),
(108, 'Sanjay Kumar', 29, '9000000108', 'Hyderabad'),
(109, 'Divya S', 27, '9000000109', 'Bangalore'),
(110, 'Manoj Patel', 38, '9000000110', 'Ahmedabad'),
(111, 'Ananya Rao', 24, '9000000111', 'Mysore'),
(112, 'Rohit Das', 34, '9000000112', 'Kolkata'),
(113, 'Keerthana M', 31, '9000000113', 'Chennai'),
(114, 'Naveen Kumar', 28, '9000000114', 'Pune'),
(115, 'Aishwarya R', 25, '9000000115', 'Madurai'),
(116, 'Pranav Shah', 42, '9000000116', 'Mumbai'),
(117, 'Swathi N', 30, '9000000117', 'Hyderabad'),
(118, 'Arjun Menon', 36, '9000000118', 'Kochi'),
(119, 'Pooja Verma', 33, '9000000119', 'Delhi'),
(120, 'Vishal Reddy', 27, '9000000120', 'Vijayawada'),
(121, 'Harini K', 23, '9000000121', 'Chennai'),
(122, 'Deepak Singh', 45, '9000000122', 'Jaipur'),
(123, 'Nithya S', 29, '9000000123', 'Bangalore'),
(124, 'Suresh Babu', 39, '9000000124', 'Coimbatore'),
(125, 'Lavanya P', 26, '9000000125', 'Pune');

INSERT INTO Accounts (account_id, customer_id, account_type, balance, account_status) VALUES
(1006, 106, 'Current', 230289.70, 'Active'),
(1007, 107, 'Savings', 26303.57, 'Active'),
(1008, 108, 'Savings', 109309.73, 'Active'),
(1009, 109, 'Current', 92105.97, 'Active'),
(1010, 110, 'Savings', 262508.44, 'Active'),
(1011, 111, 'Savings', 242664.23, 'Active'),
(1012, 112, 'Current', 314203.62, 'Active'),
(1013, 113, 'Savings', 46863.69, 'Inactive'),
(1014, 114, 'Savings', 158078.04, 'Active'),
(1015, 115, 'Current', 27892.68, 'Active'),
(1016, 116, 'Savings', 90587.81, 'Active'),
(1017, 117, 'Savings', 185777.96, 'Active'),
(1018, 118, 'Current', 26809.94, 'Active'),
(1019, 119, 'Savings', 84014.10, 'Active'),
(1020, 120, 'Savings', 233761.63, 'Active'),
(1021, 121, 'Current', 198920.57, 'Active'),
(1022, 122, 'Savings', 91186.29, 'Inactive'),
(1023, 123, 'Savings', 213636.21, 'Active'),
(1024, 124, 'Current', 286730.91, 'Active'),
(1025, 125, 'Savings', 20157.59, 'Active');

INSERT INTO Locations (location_id, city, state, country) VALUES
(5, 'Coimbatore', 'Tamil Nadu', 'India'),
(6, 'Hyderabad', 'Telangana', 'India'),
(7, 'Pune', 'Maharashtra', 'India'),
(8, 'Kolkata', 'West Bengal', 'India'),
(9, 'Kochi', 'Kerala', 'India'),
(10, 'Ahmedabad', 'Gujarat', 'India'),
(11, 'Jaipur', 'Rajasthan', 'India'),
(12, 'Madurai', 'Tamil Nadu', 'India');

INSERT INTO Transactions
(transaction_id, account_id, location_id, transaction_date, amount, transaction_type, payment_status, channel)
VALUES
(16, 1011, 2, '2026-02-22 12:09:00', 54743.87, 'Card', 'Success', 'POS'),
(17, 1007, 5, '2026-03-07 09:59:00', 30393.93, 'ATM', 'Success', 'ATM'),
(18, 1008, 6, '2026-02-15 20:18:00', 18263.41, 'UPI', 'Success', 'Mobile'),
(19, 1017, 6, '2026-03-15 12:44:00', 48464.60, 'UPI', 'Failed', 'Mobile'),
(20, 1023, 2, '2026-02-21 21:49:00', 57064.06, 'UPI', 'Success', 'Mobile'),
(21, 1012, 8, '2026-02-26 18:29:00', 189641.66, 'Card', 'Success', 'POS'),
(22, 1024, 5, '2026-02-15 10:32:00', 119197.84, 'ATM', 'Success', 'ATM'),
(23, 1025, 7, '2026-02-25 17:29:00', 74639.70, 'Transfer', 'Success', 'Internet'),
(24, 1016, 3, '2026-02-28 10:29:00', 62922.49, 'UPI', 'Success', 'Mobile'),
(25, 1022, 11, '2026-02-10 13:48:00', 171873.35, 'Card', 'Success', 'POS'),
(26, 1006, 1, '2026-02-24 21:51:00', 110278.41, 'Transfer', 'Success', 'Internet'),
(27, 1008, 9, '2026-02-09 10:42:00', 22247.19, 'ATM', 'Success', 'ATM'),
(28, 1015, 12, '2026-03-15 18:23:00', 14693.45, 'ATM', 'Success', 'ATM'),
(29, 1024, 5, '2026-02-05 19:40:00', 53173.57, 'UPI', 'Success', 'Mobile'),
(30, 1021, 1, '2026-02-09 19:59:00', 111631.70, 'ATM', 'Success', 'ATM'),
(31, 1017, 6, '2026-03-02 21:46:00', 27661.77, 'UPI', 'Success', 'Mobile'),
(32, 1012, 8, '2026-02-09 14:11:00', 2186.00, 'Transfer', 'Success', 'Internet'),
(33, 1007, 5, '2026-03-07 21:00:00', 1538.91, 'UPI', 'Success', 'Mobile'),
(34, 1011, 2, '2026-02-25 12:59:00', 166692.20, 'ATM', 'Success', 'ATM'),
(35, 1010, 10, '2026-02-14 08:37:00', 23772.80, 'UPI', 'Success', 'Mobile'),
(36, 1007, 2, '2026-02-12 09:38:00', 3379.26, 'UPI', 'Success', 'Mobile'),
(37, 1025, 7, '2026-03-15 17:36:00', 48127.73, 'Transfer', 'Success', 'Internet'),
(38, 1020, 6, '2026-02-05 08:29:00', 4416.67, 'UPI', 'Success', 'Mobile'),
(39, 1013, 1, '2026-02-11 15:53:00', 64091.74, 'Transfer', 'Failed', 'Internet'),
(40, 1009, 3, '2026-02-17 09:56:00', 46584.63, 'UPI', 'Success', 'Mobile'),
(41, 1022, 11, '2026-02-04 09:40:00', 17006.03, 'ATM', 'Success', 'ATM'),
(42, 1020, 6, '2026-02-28 16:00:00', 43197.99, 'UPI', 'Success', 'Mobile'),
(43, 1024, 5, '2026-02-28 10:02:00', 29495.30, 'Transfer', 'Success', 'Internet'),
(44, 1013, 1, '2026-02-23 20:35:00', 32995.62, 'ATM', 'Failed', 'ATM'),
(45, 1019, 4, '2026-02-22 20:59:00', 204660.01, 'ATM', 'Success', 'ATM'),
(46, 1013, 1, '2026-03-02 13:19:00', 53054.41, 'Card', 'Success', 'POS'),
(47, 1017, 6, '2026-02-26 18:53:00', 44821.23, 'Transfer', 'Success', 'Internet'),
(48, 1007, 5, '2026-02-28 13:46:00', 56185.75, 'Transfer', 'Success', 'Internet'),
(49, 1007, 5, '2026-02-01 16:59:00', 3592.55, 'Card', 'Success', 'POS'),
(50, 1015, 12, '2026-03-15 14:20:00', 13179.68, 'ATM', 'Success', 'ATM'),
(51, 1025, 7, '2026-02-26 16:53:00', 178564.67, 'UPI', 'Success', 'Mobile'),
(52, 1020, 6, '2026-02-14 16:30:00', 25924.05, 'Card', 'Success', 'POS'),
(53, 1015, 12, '2026-02-13 10:01:00', 24504.40, 'UPI', 'Success', 'Mobile'),
(54, 1018, 9, '2026-02-16 10:41:00', 183509.41, 'UPI', 'Success', 'Mobile'),
(55, 1007, 5, '2026-02-08 15:08:00', 206971.11, 'ATM', 'Success', 'ATM'),
(56, 1023, 2, '2026-02-11 19:55:00', 191897.64, 'ATM', 'Success', 'ATM'),
(57, 1013, 1, '2026-02-05 19:18:00', 118099.68, 'Card', 'Success', 'POS'),
(58, 1010, 10, '2026-02-05 14:26:00', 3860.91, 'Transfer', 'Success', 'Internet'),
(59, 1024, 5, '2026-02-01 13:19:00', 207737.36, 'ATM', 'Success', 'ATM'),
(60, 1013, 1, '2026-03-04 08:24:00', 5862.41, 'Transfer', 'Success', 'Internet'),
(61, 1018, 9, '2026-03-15 08:05:00', 139282.32, 'ATM', 'Success', 'ATM'),
(62, 1016, 3, '2026-02-25 12:48:00', 76196.33, 'ATM', 'Success', 'ATM'),
(63, 1013, 1, '2026-03-14 08:48:00', 1795.05, 'UPI', 'Success', 'Mobile'),
(64, 1024, 8, '2026-03-17 12:49:00', 34020.84, 'Transfer', 'Success', 'Internet'),
(65, 1015, 12, '2026-02-02 12:36:00', 13354.90, 'ATM', 'Success', 'ATM'),
(66, 1009, 2, '2026-02-20 21:43:00', 58560.79, 'UPI', 'Failed', 'Mobile'),
(67, 1006, 6, '2026-03-04 09:27:00', 75358.74, 'Transfer', 'Success', 'Internet'),
(68, 1025, 7, '2026-03-07 20:30:00', 6649.44, 'ATM', 'Success', 'ATM'),
(69, 1014, 4, '2026-03-02 17:39:00', 45001.19, 'ATM', 'Success', 'ATM'),
(70, 1016, 3, '2026-03-11 19:56:00', 186408.96, 'Transfer', 'Success', 'Internet'),
(71, 1023, 2, '2026-03-17 15:41:00', 47187.80, 'ATM', 'Success', 'ATM'),
(72, 1024, 5, '2026-03-08 16:22:00', 2813.63, 'ATM', 'Success', 'ATM'),
(73, 1012, 8, '2026-03-07 20:44:00', 74852.18, 'Card', 'Success', 'POS'),
(74, 1009, 5, '2026-02-15 13:11:00', 37503.36, 'Transfer', 'Success', 'Internet'),
(75, 1010, 10, '2026-03-04 09:55:00', 53738.83, 'UPI', 'Failed', 'Mobile'),
(76, 1021, 1, '2026-02-05 14:31:00', 43205.87, 'UPI', 'Failed', 'Mobile'),
(77, 1008, 2, '2026-03-08 20:26:00', 170623.02, 'Card', 'Success', 'POS'),
(78, 1015, 12, '2026-02-04 17:47:00', 5097.74, 'UPI', 'Success', 'Mobile'),
(79, 1011, 2, '2026-03-01 19:38:00', 502.96, 'ATM', 'Success', 'ATM'),
(80, 1013, 2, '2026-03-13 17:42:00', 14069.86, 'Card', 'Success', 'POS'),
(81, 1008, 6, '2026-02-20 17:47:00', 213121.15, 'Transfer', 'Success', 'Internet'),
(82, 1020, 6, '2026-02-03 14:47:00', 2190.35, 'Transfer', 'Failed', 'Internet'),
(83, 1014, 7, '2026-02-12 15:33:00', 1656.54, 'ATM', 'Success', 'ATM'),
(84, 1021, 1, '2026-02-22 13:42:00', 2805.98, 'UPI', 'Success', 'Mobile'),
(85, 1020, 6, '2026-02-17 13:07:00', 6643.19, 'ATM', 'Success', 'ATM'),
(86, 1012, 8, '2026-03-12 20:31:00', 152573.93, 'ATM', 'Success', 'ATM'),
(87, 1009, 2, '2026-03-13 17:51:00', 2658.31, 'Card', 'Success', 'POS'),
(88, 1020, 11, '2026-02-10 15:59:00', 156666.37, 'Transfer', 'Success', 'Internet'),
(89, 1023, 2, '2026-02-13 17:32:00', 57821.83, 'Card', 'Success', 'POS'),
(90, 1006, 1, '2026-02-20 21:37:00', 191544.72, 'ATM', 'Success', 'ATM'),
(91, 1020, 6, '2026-02-13 19:15:00', 156757.15, 'ATM', 'Success', 'ATM'),
(92, 1018, 2, '2026-03-14 10:31:00', 204902.84, 'UPI', 'Success', 'Mobile'),
(93, 1009, 2, '2026-03-02 08:46:00', 39115.55, 'Card', 'Success', 'POS'),
(94, 1016, 3, '2026-02-26 18:05:00', 3195.07, 'Transfer', 'Success', 'Internet'),
(95, 1025, 7, '2026-03-13 18:58:00', 6037.44, 'Transfer', 'Success', 'Internet'),
(96, 1020, 6, '2026-02-20 08:02:00', 18120.71, 'Transfer', 'Success', 'Internet'),
(97, 1011, 2, '2026-03-12 21:24:00', 60363.25, 'Card', 'Success', 'POS'),
(98, 1006, 8, '2026-02-19 18:34:00', 176672.64, 'Card', 'Success', 'POS'),
(99, 1014, 7, '2026-02-20 11:24:00', 66614.66, 'ATM', 'Success', 'ATM'),
(100, 1006, 11, '2026-02-26 12:00:00', 30486.65, 'UPI', 'Failed', 'Mobile'),
(101, 1025, 7, '2026-02-15 18:12:00', 137071.95, 'Transfer', 'Success', 'Internet'),
(102, 1007, 5, '2026-02-09 09:58:00', 42268.79, 'Transfer', 'Success', 'Internet'),
(103, 1022, 11, '2026-02-18 21:10:00', 196507.90, 'Transfer', 'Success', 'Internet'),
(104, 1008, 6, '2026-02-15 21:43:00', 164388.68, 'ATM', 'Success', 'ATM'),
(105, 1017, 6, '2026-03-16 12:37:00', 36376.36, 'ATM', 'Success', 'ATM'),
(106, 1025, 7, '2026-02-05 18:52:00', 104465.46, 'ATM', 'Success', 'ATM'),
(107, 1009, 2, '2026-03-07 10:24:00', 28064.78, 'ATM', 'Success', 'ATM'),
(108, 1019, 4, '2026-03-04 17:26:00', 59458.27, 'Transfer', 'Success', 'Internet'),
(109, 1009, 6, '2026-03-07 18:22:00', 2388.08, 'UPI', 'Success', 'Mobile'),
(110, 1012, 8, '2026-03-11 08:03:00', 29248.41, 'Transfer', 'Success', 'Internet'),
(111, 1024, 5, '2026-02-15 13:49:00', 42957.84, 'Card', 'Failed', 'POS'),
(112, 1011, 2, '2026-02-02 10:00:00', 115211.03, 'Transfer', 'Success', 'Internet'),
(113, 1022, 11, '2026-02-05 15:28:00', 47185.24, 'Transfer', 'Success', 'Internet'),
(114, 1020, 6, '2026-02-02 08:30:00', 5567.26, 'ATM', 'Success', 'ATM'),
(115, 1016, 3, '2026-02-05 10:17:00', 7958.37, 'Transfer', 'Success', 'Internet'),
(116, 1009, 11, '2026-03-08 19:55:00', 154419.87, 'Card', 'Success', 'POS'),
(117, 1009, 2, '2026-02-21 18:16:00', 110243.72, 'Transfer', 'Success', 'Internet'),
(118, 1009, 2, '2026-02-24 20:08:00', 149297.04, 'UPI', 'Failed', 'Mobile'),
(119, 1007, 10, '2026-02-20 13:06:00', 40952.01, 'Card', 'Success', 'POS'),
(120, 1009, 2, '2026-03-09 11:51:00', 7802.74, 'ATM', 'Success', 'ATM'),
(121, 1025, 6, '2026-03-17 12:01:00', 16342.59, 'Card', 'Success', 'POS'),
(122, 1024, 5, '2026-02-05 10:47:00', 58090.79, 'UPI', 'Success', 'Mobile'),
(123, 1015, 12, '2026-03-09 17:05:00', 132652.34, 'UPI', 'Success', 'Mobile'),
(124, 1021, 1, '2026-02-27 12:13:00', 72316.74, 'UPI', 'Success', 'Mobile'),
(125, 1007, 5, '2026-03-11 08:00:00', 7576.26, 'Card', 'Success', 'POS'),
(126, 1006, 1, '2026-02-28 10:08:00', 5703.45, 'ATM', 'Success', 'ATM'),
(127, 1018, 1, '2026-02-28 08:29:00', 4712.13, 'UPI', 'Success', 'Mobile'),
(128, 1018, 9, '2026-02-21 10:51:00', 933.01, 'ATM', 'Success', 'ATM'),
(129, 1018, 12, '2026-02-22 11:21:00', 63047.36, 'Card', 'Success', 'POS'),
(130, 1017, 6, '2026-03-14 21:09:00', 1384.94, 'Card', 'Success', 'POS'),
(131, 1011, 11, '2026-03-04 15:48:00', 52776.45, 'ATM', 'Failed', 'ATM'),
(132, 1010, 10, '2026-03-03 15:40:00', 4833.50, 'Transfer', 'Success', 'Internet'),
(133, 1007, 5, '2026-02-19 09:41:00', 4854.12, 'UPI', 'Failed', 'Mobile'),
(134, 1020, 10, '2026-03-14 11:20:00', 40692.60, 'ATM', 'Success', 'ATM'),
(135, 1008, 6, '2026-02-12 08:15:00', 210152.41, 'ATM', 'Success', 'ATM'),
(136, 1019, 4, '2026-03-16 17:03:00', 23065.01, 'Transfer', 'Success', 'Internet'),
(137, 1016, 3, '2026-03-15 10:58:00', 7749.65, 'Transfer', 'Success', 'Internet'),
(138, 1015, 12, '2026-03-14 20:21:00', 62966.87, 'Card', 'Success', 'POS'),
(139, 1011, 6, '2026-03-04 11:14:00', 848.03, 'Card', 'Success', 'POS'),
(140, 1016, 10, '2026-02-09 17:24:00', 208318.72, 'Card', 'Success', 'POS'),
(141, 1007, 5, '2026-03-16 19:15:00', 59691.04, 'ATM', 'Failed', 'ATM'),
(142, 1021, 4, '2026-02-24 18:36:00', 29009.35, 'ATM', 'Success', 'ATM'),
(143, 1012, 8, '2026-02-09 21:16:00', 7024.41, 'UPI', 'Success', 'Mobile'),
(144, 1015, 12, '2026-02-11 12:28:00', 960.78, 'Card', 'Success', 'POS'),
(145, 1019, 4, '2026-03-05 13:15:00', 86195.42, 'ATM', 'Success', 'ATM'),
(146, 1010, 10, '2026-02-19 21:30:00', 8141.78, 'Card', 'Success', 'POS'),
(147, 1023, 10, '2026-03-06 14:07:00', 195267.89, 'Transfer', 'Success', 'Internet'),
(148, 1008, 6, '2026-03-04 17:34:00', 51019.96, 'UPI', 'Success', 'Mobile'),
(149, 1013, 1, '2026-02-12 18:42:00', 7803.57, 'UPI', 'Success', 'Mobile'),
(150, 1018, 1, '2026-03-13 14:23:00', 3017.48, 'Transfer', 'Success', 'Internet'),
(151, 1024, 5, '2026-02-22 10:02:00', 182161.91, 'Transfer', 'Success', 'Internet'),
(152, 1011, 2, '2026-02-05 19:49:00', 45970.84, 'ATM', 'Success', 'ATM'),
(153, 1022, 11, '2026-03-07 15:16:00', 37629.22, 'UPI', 'Success', 'Mobile'),
(154, 1009, 2, '2026-02-28 14:47:00', 73063.77, 'ATM', 'Success', 'ATM'),
(155, 1008, 6, '2026-02-06 14:38:00', 135476.79, 'Card', 'Success', 'POS'),
(156, 1025, 7, '2026-02-11 19:28:00', 54390.76, 'Transfer', 'Success', 'Internet'),
(157, 1007, 5, '2026-03-13 14:23:00', 1356.54, 'Card', 'Success', 'POS'),
(158, 1013, 1, '2026-02-24 13:24:00', 1439.15, 'UPI', 'Failed', 'Mobile'),
(159, 1024, 5, '2026-02-24 14:20:00', 7694.03, 'Transfer', 'Success', 'Internet'),
(160, 1014, 7, '2026-03-01 11:39:00', 120718.76, 'Transfer', 'Success', 'Internet'),
(161, 1008, 6, '2026-02-21 18:22:00', 32065.96, 'UPI', 'Success', 'Mobile'),
(162, 1017, 6, '2026-02-08 11:50:00', 8709.67, 'Card', 'Success', 'POS'),
(163, 1025, 2, '2026-02-20 14:45:00', 66619.53, 'ATM', 'Success', 'ATM'),
(164, 1008, 6, '2026-03-16 16:22:00', 5208.40, 'Card', 'Success', 'POS'),
(165, 1009, 2, '2026-02-20 10:10:00', 84220.93, 'Transfer', 'Success', 'Internet'),
(166, 1012, 8, '2026-03-08 12:08:00', 21569.47, 'Transfer', 'Failed', 'Internet'),
(167, 1011, 2, '2026-03-11 13:53:00', 33610.77, 'UPI', 'Success', 'Mobile'),
(168, 1024, 5, '2026-03-13 08:31:00', 3992.82, 'Transfer', 'Success', 'Internet'),
(169, 1007, 5, '2026-02-27 15:29:00', 74509.96, 'Card', 'Success', 'POS'),
(170, 1018, 9, '2026-02-24 16:35:00', 2123.47, 'UPI', 'Success', 'Mobile'),
(171, 1015, 6, '2026-03-12 14:15:00', 119121.09, 'Card', 'Success', 'POS'),
(172, 1021, 8, '2026-02-02 09:25:00', 159387.30, 'ATM', 'Success', 'ATM'),
(173, 1015, 12, '2026-02-07 14:08:00', 17880.31, 'Transfer', 'Success', 'Internet'),
(174, 1017, 6, '2026-02-05 14:32:00', 2417.84, 'ATM', 'Success', 'ATM'),
(175, 1018, 9, '2026-02-22 16:23:00', 37214.02, 'Card', 'Success', 'POS'),
(176, 1021, 1, '2026-02-10 17:57:00', 56612.50, 'Card', 'Success', 'POS'),
(177, 1024, 5, '2026-03-05 16:31:00', 72059.35, 'Transfer', 'Success', 'Internet'),
(178, 1006, 1, '2026-02-17 18:50:00', 174368.30, 'Card', 'Success', 'POS'),
(179, 1010, 4, '2026-02-03 17:44:00', 182860.03, 'UPI', 'Success', 'Mobile'),
(180, 1022, 11, '2026-03-03 21:54:00', 157404.52, 'UPI', 'Success', 'Mobile'),
(181, 1016, 8, '2026-03-07 13:34:00', 13191.13, 'Transfer', 'Success', 'Internet'),
(182, 1015, 12, '2026-02-14 19:45:00', 86396.70, 'ATM', 'Success', 'ATM'),
(183, 1009, 2, '2026-03-07 14:57:00', 7648.22, 'ATM', 'Success', 'ATM'),
(184, 1017, 11, '2026-02-17 19:30:00', 6666.63, 'Card', 'Success', 'POS'),
(185, 1025, 7, '2026-02-16 11:03:00', 19159.14, 'Card', 'Success', 'POS'),
(186, 1006, 3, '2026-02-27 18:59:00', 5291.67, 'ATM', 'Success', 'ATM'),
(187, 1008, 6, '2026-02-15 16:47:00', 104360.78, 'UPI', 'Success', 'Mobile'),
(188, 1021, 1, '2026-02-19 08:00:00', 154521.89, 'Transfer', 'Failed', 'Internet'),
(189, 1010, 8, '2026-02-18 11:51:00', 49149.57, 'UPI', 'Success', 'Mobile'),
(190, 1015, 12, '2026-02-13 10:39:00', 10341.92, 'ATM', 'Success', 'ATM'),
(191, 1021, 1, '2026-02-16 08:16:00', 3712.20, 'ATM', 'Success', 'ATM'),
(192, 1014, 7, '2026-03-17 11:03:00', 62638.63, 'UPI', 'Success', 'Mobile'),
(193, 1009, 2, '2026-02-19 13:39:00', 60023.83, 'Card', 'Success', 'POS'),
(194, 1019, 4, '2026-03-03 20:34:00', 78305.39, 'Card', 'Success', 'POS'),
(195, 1008, 2, '2026-02-04 21:35:00', 12442.50, 'Card', 'Failed', 'POS'),
(196, 1024, 5, '2026-03-05 15:51:00', 66015.12, 'UPI', 'Success', 'Mobile'),
(197, 1006, 1, '2026-02-01 19:13:00', 3533.65, 'UPI', 'Success', 'Mobile'),
(198, 1021, 1, '2026-02-27 10:49:00', 210053.81, 'Card', 'Success', 'POS'),
(199, 1018, 9, '2026-03-15 21:34:00', 34806.86, 'Card', 'Success', 'POS'),
(200, 1006, 1, '2026-02-20 15:43:00', 14200.93, 'ATM', 'Success', 'ATM'),
(201, 1009, 2, '2026-03-15 14:39:00', 1847.13, 'UPI', 'Success', 'Mobile'),
(202, 1013, 1, '2026-02-26 15:14:00', 47878.88, 'Card', 'Success', 'POS'),
(203, 1024, 5, '2026-03-16 21:20:00', 63668.81, 'Card', 'Success', 'POS'),
(204, 1007, 5, '2026-03-10 19:58:00', 177197.93, 'Card', 'Success', 'POS'),
(205, 1022, 11, '2026-02-27 14:09:00', 22524.06, 'Transfer', 'Success', 'Internet'),
(206, 1020, 9, '2026-02-27 14:35:00', 70568.82, 'Card', 'Success', 'POS'),
(207, 1008, 6, '2026-02-13 08:17:00', 31587.75, 'ATM', 'Failed', 'ATM'),
(208, 1021, 1, '2026-02-22 12:58:00', 219948.64, 'UPI', 'Success', 'Mobile'),
(209, 1013, 1, '2026-02-14 14:58:00', 60643.78, 'Card', 'Success', 'POS'),
(210, 1014, 7, '2026-03-04 15:06:00', 18009.03, 'ATM', 'Success', 'ATM'),
(211, 1010, 10, '2026-03-08 17:37:00', 200003.53, 'ATM', 'Success', 'ATM'),
(212, 1023, 2, '2026-03-16 13:16:00', 116795.02, 'ATM', 'Success', 'ATM'),
(213, 1011, 9, '2026-03-14 08:33:00', 26041.82, 'UPI', 'Success', 'Mobile'),
(214, 1008, 6, '2026-02-01 11:32:00', 209530.17, 'ATM', 'Success', 'ATM'),
(215, 1006, 1, '2026-03-08 14:00:00', 160265.92, 'UPI', 'Success', 'Mobile'),
(216, 1006, 1, '2026-03-20 10:00:00', 150000.00, 'Transfer', 'Success', 'Internet'),
(217, 1007, 2, '2026-03-20 11:00:00', 120000.00, 'Transfer', 'Success', 'Internet'),
(218, 1008, 6, '2026-03-21 09:00:00', 1500.00, 'UPI', 'Failed', 'Mobile'),
(219, 1008, 6, '2026-03-21 09:01:00', 1500.00, 'UPI', 'Failed', 'Mobile'),
(220, 1008, 6, '2026-03-21 09:02:00', 1500.00, 'UPI', 'Failed', 'Mobile'),
(221, 1009, 1, '2026-03-22 12:00:00', 2500.00, 'UPI', 'Success', 'Mobile'),
(222, 1009, 1, '2026-03-22 12:02:00', 2800.00, 'UPI', 'Success', 'Mobile'),
(223, 1009, 1, '2026-03-22 12:04:00', 3100.00, 'UPI', 'Success', 'Mobile');

SELECT * FROM Customers;
SELECT * FROM Accounts;
SELECT * FROM Locations;
SELECT * FROM Transactions;
SELECT COUNT(*) AS Total_Customers
FROM Customers;
SELECT COUNT(*) AS Total_Transactions
FROM Transactions;
USE Banking_Fraud_Detection;
SELECT DATABASE();
SELECT SUM(amount) AS Total_Transaction_Value
FROM Transactions
WHERE payment_status = 'Success';
SELECT MAX(amount) AS Highest_Transaction
FROM Transactions;
SELECT MIN(amount) AS Lowest_Transaction
FROM Transactions;
SELECT
    payment_status,
    COUNT(*) AS Total
FROM Transactions
GROUP BY payment_status;
SELECT *
FROM Transactions
WHERE amount > 50000;
SELECT *
FROM Customers
WHERE customer_name IS NULL
   OR phone IS NULL
   OR city IS NULL;
SELECT
    customer_id,
    COUNT(*) AS Duplicate_Count
FROM Customers
GROUP BY customer_id
HAVING COUNT(*) > 1;
SELECT *
FROM Transactions
WHERE amount <= 0;
SELECT t.*
FROM Transactions t
LEFT JOIN Accounts a
ON t.account_id = a.account_id
WHERE a.account_id IS NULL;
SELECT
    transaction_id,
    account_id,
    amount,
    transaction_date,
    payment_status
FROM Transactions
WHERE amount > 50000
AND payment_status = 'Success';
SELECT
    account_id,
    COUNT(*) AS Failed_Transactions
FROM Transactions
WHERE payment_status = 'Failed'
GROUP BY account_id
HAVING COUNT(*) >= 2;
SELECT DISTINCT
    t1.account_id,
    t1.transaction_date AS Start_Time,
    t3.transaction_date AS End_Time
FROM Transactions t1
JOIN Transactions t2
    ON t1.account_id = t2.account_id
JOIN Transactions t3
    ON t1.account_id = t3.account_id
WHERE t1.payment_status = 'Success'
  AND t2.payment_status = 'Success'
  AND t3.payment_status = 'Success'
  AND t1.transaction_date < t2.transaction_date
  AND t2.transaction_date < t3.transaction_date
  AND TIMESTAMPDIFF(
      MINUTE,
      t1.transaction_date,
      t3.transaction_date
  ) <= 5;
SELECT
    account_id,
    AVG(amount) AS Average_Amount,
    MAX(amount) AS Maximum_Amount
FROM Transactions
WHERE payment_status = 'Success'
GROUP BY account_id;
SELECT
    transaction_id,
    account_id,
    amount,
    CASE
        WHEN amount >= 100000 THEN 'High Risk'
        WHEN amount >= 50000 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS Risk_Level
FROM Transactions
WHERE payment_status = 'Success';
SELECT
    c.customer_name,
    a.account_id,
    t.transaction_id,
    t.amount
FROM Customers c
INNER JOIN Accounts a
    ON c.customer_id = a.customer_id
INNER JOIN Transactions t
    ON a.account_id = t.account_id;
SELECT
    c.customer_name,
    SUM(t.amount) AS Total_Amount
FROM Customers c
JOIN Accounts a
    ON c.customer_id = a.customer_id
JOIN Transactions t
    ON a.account_id = t.account_id
WHERE t.payment_status = 'Success'
GROUP BY c.customer_id, c.customer_name
ORDER BY Total_Amount DESC;
SELECT DISTINCT
    c.customer_name,
    a.account_id,
    t.amount
FROM Customers c
JOIN Accounts a
    ON c.customer_id = a.customer_id
JOIN Transactions t
    ON a.account_id = t.account_id
WHERE t.amount > 50000
AND t.payment_status = 'Success';
SELECT
    l.city,
    COUNT(t.transaction_id) AS Total_Transactions,
    SUM(t.amount) AS Total_Amount
FROM Locations l
JOIN Transactions t
    ON l.location_id = t.location_id
WHERE t.payment_status = 'Success'
GROUP BY l.city
ORDER BY Total_Amount DESC;
INSERT INTO Fraud_Alerts
(transaction_id, alert_reason, risk_level)
SELECT
    transaction_id,
    'Transaction above 50000',
    CASE
        WHEN amount >= 100000 THEN 'High'
        ELSE 'Medium'
    END
FROM Transactions
WHERE amount > 50000
AND payment_status = 'Success';
SELECT *
FROM Fraud_Alerts;
INSERT INTO Fraud_Alerts
(transaction_id, alert_reason, risk_level)
SELECT
    t.transaction_id,
    'Transaction above 50000',
    CASE
        WHEN t.amount >= 100000 THEN 'High'
        ELSE 'Medium'
    END
FROM Transactions t
WHERE t.amount > 50000
AND t.payment_status = 'Success'
AND NOT EXISTS (
    SELECT 1
    FROM Fraud_Alerts f
    WHERE f.transaction_id = t.transaction_id
      AND f.alert_reason = 'Transaction above 50000'
);
SELECT
    SUM(amount) AS Total_Transaction_Value
FROM Transactions
WHERE payment_status = 'Success';
SELECT COUNT(*) AS Successful_Transactions
FROM Transactions
WHERE payment_status = 'Success';
SELECT COUNT(*) AS Failed_Transactions
FROM Transactions
WHERE payment_status = 'Failed';
SELECT COUNT(*) AS High_Risk_Count
FROM Fraud_Alerts
WHERE risk_level = 'High';
SELECT
    risk_level,
    COUNT(*) AS Total_Alerts
FROM Fraud_Alerts
GROUP BY risk_level;
