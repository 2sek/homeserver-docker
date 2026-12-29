-- ============================================================
-- Service: Grimmory Tools
-- Database: grimmory
-- User: grimmory
-- ============================================================

CREATE DATABASE IF NOT EXISTS grimmory
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'grimmory'@'%'
    IDENTIFIED BY '${DB_PASSWORD}';

GRANT ALL PRIVILEGES ON grimmory.* TO 'grimmory'@'%';