-- Electricity Billing System - Database Schema
-- Run this once before using the application:
--   mysql -u root -p < schema.sql

CREATE DATABASE IF NOT EXISTS electricity_billing;
USE electricity_billing;

CREATE TABLE IF NOT EXISTS electricity_bills (
    bill_id        INT AUTO_INCREMENT PRIMARY KEY,
    consumer_name  VARCHAR(100)   NOT NULL,
    bill_month     VARCHAR(20)    NOT NULL,   -- e.g. 'January'
    month_number   INT            NOT NULL,   -- 1-12, used for correct chronological ordering
    bill_year      INT            NOT NULL,
    units_consumed INT            NOT NULL,
    bill_amount    DECIMAL(10,2)  NOT NULL,
    created_at     TIMESTAMP      DEFAULT CURRENT_TIMESTAMP
);

-- Optional dedicated application user (recommended instead of using root).
-- Update the password in WEB-INF/jspf/dbconn.jspf if you change it here.
CREATE USER IF NOT EXISTS 'billapp'@'localhost' IDENTIFIED BY 'billapp123';
GRANT ALL PRIVILEGES ON electricity_billing.* TO 'billapp'@'localhost';
FLUSH PRIVILEGES;
