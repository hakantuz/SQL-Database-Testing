-- =================================================================================
-- INFO: Enterprise User Management System - Advanced SQL Operations & Relational Data
-- AUTHOR: Kahin (Senior SDET)
-- DATABASE: PostgreSQL
-- =================================================================================

-- --- FAZ 1: TEMEL CRUD OPERASYONLARI ---

-- 1. CREATE: Ana tablonun inşası
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role VARCHAR(20) NOT NULL,
    account_status VARCHAR(20) NOT NULL,
    last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. INSERT: Örnek personelin eklenmesi
INSERT INTO users (username, email, role, account_status)
VALUES 
('htuz_admin', 'hakan.tuz@enterprise.com', 'ADMIN', 'ACTIVE'),
('jdoe_tester', 'jdoe@enterprise.com', 'QA_ENGINEER', 'ACTIVE'),
('asmith_dev', 'asmith@enterprise.com', 'DEVELOPER', 'SUSPENDED'),
('mwayne_user', 'mwayne@enterprise.com', 'END_USER', 'ACTIVE');

-- 3. UPDATE & DELETE: Terfi ve Suikast (Güvenlik Protokolü)
UPDATE users SET role = 'SENIOR_QA' WHERE user_id = 2;
DELETE FROM users WHERE user_id = 3;


-- --- FAZ 2: TAKTİKSEL FİLTRELEME (ADVANCED QUERIES) ---

-- 4. REINFORCEMENTS: Filtreleme testi için yeni personel alımı
INSERT INTO users (username, email, role, account_status)
VALUES 
('aturing_dev', 'aturing@contractor.com', 'DEVELOPER', 'ACTIVE'),
('sconnor_sec', 'sconnor@enterprise.com', 'SECURITY', 'ACTIVE');

-- 5. FILTERING: Radar ve Çoklu Kilit (LIKE, IN, ORDER BY)
-- Sadece şirket içi mailler (Radar)
SELECT * FROM users WHERE email LIKE '%@enterprise.com';
-- Sadece yüksek yetkililer (Çoklu Kilit)
SELECT * FROM users WHERE role IN ('ADMIN', 'SENIOR_QA');
-- Tüm personeli isme göre nizami sıralama
SELECT * FROM users ORDER BY username ASC;


-- --- FAZ 3: AĞIR TOPÇU (RELATIONAL JOIN OPERATIONS) ---

-- 6. CREATE SECONDARY TABLE: Finans ve Departman kasası
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    user_id INT, 
    department_name VARCHAR(50),
    salary INT
);

-- 7. INJECT FINANCIAL DATA: Maaş verilerinin girilmesi
INSERT INTO departments (user_id, department_name, salary)
VALUES 
(1, 'Executive Board', 150000),   
(2, 'Quality Assurance', 95000),  
(4, 'Operations', 60000),         
(5, 'Engineering', 110000),       
(6, 'Cyber Security', 120000);    

-- 8. THE HEAVY ARTILLERY (INNER JOIN): Kıtaların Birleştirilmesi
-- LOG: Merging 'users' and 'departments' securely via user_id
SELECT 
    users.username, 
    users.role, 
    departments.department_name, 
    departments.salary
FROM users
INNER JOIN departments 
    ON users.user_id = departments.user_id;
