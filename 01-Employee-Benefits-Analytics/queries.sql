-- =====================================================
-- PROJECT: Employee Benefits Eligibility & Enrollment
-- AUTHOR: Llana Turner
-- COURSE: SNHU IT-697 Experiential Learning
-- DATABASE: Business Operations Training Database
-- PURPOSE: Benefits auditing and operational analytics
-- =====================================================

-- SECTION 1: DATA EXPLORATION

-- Query 01: Total employee population
SELECT COUNT(*) AS total_employees
FROM employees;

-- Query 02: Preview employee records
SELECT *
FROM employees
LIMIT 10;

-- Query 03: Employee status distribution
SELECT employment_status,
       COUNT(*) AS employee_count
FROM employees
GROUP BY employment_status;

-- =====================================================
-- SECTION 2: ELIGIBILITY ANALYSIS
-- Pending completion
-- =====================================================


-- =====================================================
-- SECTION 3: ENROLLMENT ANALYSIS
-- Pending completion
-- =====================================================


-- =====================================================
-- SECTION 4: DATA QUALITY AND RECONCILIATION
-- Pending completion
-- =====================================================


-- =====================================================
-- SECTION 5: BENEFITS COST ANALYSIS
-- Pending completion
-- =====================================================
