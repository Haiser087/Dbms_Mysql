# Company Database - Employee Management System

## Overview
This SQL script creates and manages a company employee database with department and employee information. It includes sample data for testing and demonstrates common database operations like table creation, data insertion, modification, and deletion.

## Features
- **Database Setup**: Creates `company_db` with proper schema
- **Tables**: 
  - `department`: Stores department information
  - `employee`: Stores employee details with foreign key relationships
- **Sample Data**: Includes 4 departments and 14 employees
- **Operations**: Demonstrates DDL (Data Definition Language) and DML (Data Manipulation Language) operations

## Database Schema

### DEPARTMENT Table
| Column | Type | Constraint |
|--------|------|-----------|
| deptno | INT(2) | PRIMARY KEY |
| dname | VARCHAR(15) | NOT NULL |

### EMPLOYEE Table
| Column | Type | Constraint |
|--------|------|-----------|
| empno | INT(4) | PRIMARY KEY |
| ename | VARCHAR(20) | NOT NULL |
| job | VARCHAR(20) | - |
| mgr | INT(4) | - |
| hiredate | DATE | - |
| sal | DECIMAL(10,0) | - |
| comm | DECIMAL(7,0) | - |
| deptno | INT(2) | FOREIGN KEY |

## Usage

### Prerequisites
- MySQL or compatible SQL database
- SQL client or command-line interface

### Execution
```bash
mysql < Program1.sql
```

Or in your SQL client:
```sql
source Program1.sql;
```

## Operations Performed

1. **Create Database**: Initializes `company_db`
2. **Create Tables**: Sets up department and employee tables with appropriate constraints
3. **Insert Data**: Populates tables with sample data
4. **Verification**: Displays initial data
5. **Create Master Table**: Creates `employee_master` as a copy of `employee`
6. **Delete Records**: Removes employees from department 10
7. **Update Salaries**: Increases salaries by 10% for department 20
8. **Modify Columns**: Alters salary column precision from DECIMAL(10,0) to DECIMAL(10,2)
9. **Clean Up**: Drops the temporary `employee_master` table
10. **Final Verification**: Displays final data state

## Departments
- 10: RESEARCH
- 20: ACCOUNTING
- 30: SALES
- 40: OPERATIONS

## Notes
- All table creation follows proper SQL conventions
- Foreign key relationships ensure referential integrity
- The script demonstrates key database management operations
- Sample data is realistic and representative of typical business scenarios

## Author
DBMS Project