-- =================================================================================
-- INFO: Enterprise User Management System - Database Initialization and CRUD Operations
-- AUTHOR: Hakan (Senior SDET)
-- DATABASE: PostgreSQL
-- =================================================================================

-- 1. CREATE (Tablo İnşası)
-- LOG: Initializing 'users' table with strict constraints (UNIQUE, NOT NULL)
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role VARCHAR(20) NOT NULL,
    account_status VARCHAR(20) NOT NULL,
    last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. INSERT (Veri Enjeksiyonu)
-- LOG: Seeding initial mock data for QA environment
INSERT INTO users (username, email, role, account_status)
VALUES 
('htuz_admin', 'hakan.tuz@enterprise.com', 'ADMIN', 'ACTIVE'),
('jdoe_tester', 'jdoe@enterprise.com', 'QA_ENGINEER', 'ACTIVE'),
('asmith_dev', 'asmith@enterprise.com', 'DEVELOPER', 'SUSPENDED'),
('mwayne_user', 'mwayne@enterprise.com', 'END_USER', 'ACTIVE');

-- 3. READ (İstihbarat - Doğrulama)
-- LOG: Fetching all records to verify successful insertion
SELECT * FROM users;

-- 4. UPDATE (Terfi/Güncelleme)
-- LOG: Promoting QA_ENGINEER to SENIOR_QA based on user_id 2
UPDATE users 
SET role = 'SENIOR_QA' 
WHERE user_id = 2;

-- 5. DELETE (Suikast/Temizlik)
-- LOG: Terminating suspended developer account (user_id 3) for security compliance
DELETE FROM users 
WHERE user_id = 3;

-- 6. FINAL VERIFICATION (Son Kontrol)
-- LOG: Final audit of the 'users' table state
SELECT * FROM users;