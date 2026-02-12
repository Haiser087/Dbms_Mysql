/*
================================================================================
    Employee Data Retrieval Queries
    Author: DBMS
    Description: SQL queries to retrieve and filter employee data
    Uses: EMPLOYEE and DEPARTMENT tables from company_db
    Note: Execute Program1.sql first to create tables and populate data
================================================================================
*/

-- ============================================================================
-- 1. List all distinct jobs in Employee table
-- ============================================================================
-- Removes duplicate job names
SELECT DISTINCT job FROM employee;

-- ============================================================================
-- 2. List all information about employees in Department 30
-- ============================================================================
SELECT * FROM employee WHERE deptno = 30;

-- ============================================================================
-- 3. Find all department numbers greater than 20
-- ============================================================================
SELECT deptno FROM department WHERE deptno > 20;

-- ============================================================================
-- 4. Find all information about managers and clerks in department 30
-- ============================================================================
SELECT * FROM employee
WHERE deptno = 30 AND job IN ('MANAGER','CLERK');

-- ============================================================================
-- 5. List Employee number, name, and Department of all clerks
-- ============================================================================
SELECT empno, ename, deptno FROM employee
WHERE job = 'CLERK';

-- ============================================================================
-- 6. Find all managers NOT in department 30
-- ============================================================================
SELECT * FROM employee
WHERE job = 'MANAGER' AND deptno <> 30;

-- ============================================================================
-- 7. List all employees in department 10 who are not managers or clerks
-- ============================================================================
SELECT * FROM employee
WHERE deptno = 10 AND job NOT IN ('MANAGER','CLERK');

-- ============================================================================
-- 8. Find employees and jobs earning between 1200 and 1400
-- ============================================================================
SELECT ename, job, sal FROM employee
WHERE sal BETWEEN 1200 AND 1400;

-- ============================================================================
-- 9. List Name and Department Number of clerks, analysts, or salesmen
-- ============================================================================
SELECT ename, deptno FROM employee
WHERE job IN ('CLERK','ANALYST','SALESMAN');

-- ============================================================================
-- 10. List Name and Department Number of employees whose names begin with M
-- ============================================================================
SELECT ename, deptno FROM employee
WHERE ename LIKE 'M%';