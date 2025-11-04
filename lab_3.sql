--  Lab Experiment 03: Implementation of different types of SQL functions.

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- STUDENT NAME: karthik prasad
-- USN: 1RUA24SCS0047
-- SECTION: A
-- -----------------------------------------------------------------------------------------------------------------------------------------
SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;

-- Paste the Output below by execution of above command


-- -----------------------------------------------------------------------------------------------------------------------------------------
-- PreCoded Relational Schema and Instance.
-- -----------------------------------------------------------------------------------------------------------------------------------------
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10, 2),
    BirthDate DATE,
    HireDate DATE
);

INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-10', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Print the Information of the Employee and Order Table. [ Hint: SELECT * FROM TABLENAME ]
-- | EmployeeID | FirstName | LastName | Salary   | BirthDate  | HireDate   |
-- | ---------- | --------- | -------- | -------- | ---------- | ---------- |
-- | 1          | John      | Doe      | 55000.30 | 1985-06-15 | 2010-01-20 |
-- | 2          | Jane      | Smith    | 65000.50 | 1990-08-22 | 2012-07-10 |
-- | 3          | Alice     | Johnson  | 72000.10 | 1982-11-30 | 2015-05-25 |
-- | 4          | Bob       | Brown    | 48000.90 | 1978-03-12 | 2018-09-15 |

-- | OrderID | OrderDate  | TotalAmount | EmployeeID |
-- | ------- | ---------- | ----------- | ---------- |
-- | 1       | 2024-07-15 | 250.00      | 1          |
-- | 2       | 2024-08-10 | 175.50      | 2          |
-- | 3       | 2024-09-01 | 300.00      | 3          |
-- | 4       | 2024-09-10 | 450.75      | 1          |
-- | 5       | 2024-08-25 | 123.40      | 4          |


-- Write the SQL Query below this line.




-- Output: 



-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Number Functions Section
-- ------------------------------------------------------------
/* a. Round Salaries: Round employee salaries to nearest integer */


-- Output: 
-- | EmployeeID | FirstName | LastName | RoundedSalary |
-- | ---------- | --------- | -------- | ------------- |
-- | 1          | John      | Doe      | 55000         |
-- | 2          | Jane      | Smith    | 65001         |
-- | 3          | Alice     | Johnson  | 72000         |
-- | 4          | Bob       | Brown    | 48001         |


/* b. Absolute Values: Show absolute values of salaries */

-- Output: 
-- | EmployeeID | Salary   | AbsSalary |
-- | ---------- | -------- | --------- |
-- | 1          | 55000.30 | 55000.30  |
-- | 2          | 65000.50 | 65000.50  |
-- | 3          | 72000.10 | 72000.10  |
-- | 4          | 48000.90 | 48000.90  |


/* c. Ceiling Values: Get ceiling values of order amounts */

-- Output: 
-- | OrderID | TotalAmount | CeilingAmount |
-- | ------- | ----------- | ------------- |
-- | 1       | 250.00      | 250           |
-- | 2       | 175.50      | 176           |
-- | 3       | 300.00      | 300           |
-- | 4       | 450.75      | 451           |
-- | 5       | 123.40      | 124           |


-- ------------------------------------------------------------
-- Aggregate Functions Section
-- ------------------------------------------------------------
/* a. Count of Employees: Find total number of employees */

-- Output: 
-- | TotalEmployees |
-- | -------------- |
-- | 4              |


/* b. Sum of Salaries: Calculate total salary expense */

-- Output: 
-- | TotalSalaryExpense |
-- | ------------------ |
-- | 240001.80          |


/* c. Average Order Amount: Find average order value */

-- Output: 
-- | AverageOrderAmount |
-- | ------------------ |
-- | 259.53             |


/* d. Max/Min Salary: Find highest and lowest salaries */

-- Output: 
-- | HighestSalary | LowestSalary |
-- | ------------- | ------------ |
-- | 72000.10      | 48000.90     |


-- ------------------------------------------------------------
-- Character Functions Section
-- ------------------------------------------------------------
/* a. Case Conversion: Show names in uppercase and lowercase */

-- Output: 
-- | FirstName | FirstName\_Upper | FirstName\_Lower | LastName | LastName\_Upper | LastName\_Lower |
-- | --------- | ---------------- | ---------------- | -------- | --------------- | --------------- |
-- | John      | JOHN             | john             | Doe      | DOE             | doe             |
-- | Jane      | JANE             | jane             | Smith    | SMITH           | smith           |
-- | Alice     | ALICE            | alice            | Johnson  | JOHNSON         | johnson         |
-- | Bob       | BOB              | bob              | Brown    | BROWN           | brown           |


/* b. Concatenate Names: Create full names */

-- Output: 
-- | FullName      |
-- | ------------- |
-- | John Doe      |
-- | Jane Smith    |
-- | Alice Johnson |
-- | Bob Brown     |


/* c. Extract Substring: Get first 3 characters of first names */

-- Output: 
-- | FirstName | FirstName\_Substring |
-- | --------- | -------------------- |
-- | John      | Joh                  |
-- | Jane      | Jan                  |
-- | Alice     | Ali                  |
-- | Bob       | Bob                  |


-- ------------------------------------------------------------
-- Conversion Functions Section
-- ------------------------------------------------------------
/* Convert String to Date: Convert text to DATE type */

-- Output: 
-- | ConvertedDate |
-- | ------------- |
-- | 2025-12-25    |


-- ------------------------------------------------------------
-- Date Functions Section
-- ------------------------------------------------------------
/* a. Current Date/Time: Get current timestamp */

-- Output: 
-- | CurrentTimestamp    |
-- | ------------------- |
-- | 2025-09-29 12:00:00 |


/* b. Extract Year: Get year from order dates */

-- Output: 
-- | OrderID | OrderDate  | OrderYear |
-- | ------- | ---------- | --------- |
-- | 1       | 2024-07-15 | 2024      |
-- | 2       | 2024-08-10 | 2024      |
-- | 3       | 2024-09-01 | 2024      |
-- | 4       | 2024-09-10 | 2024      |
-- | 5       | 2024-08-25 | 2024      |


/* c. Add Months: Add 3 months to order dates */

-- Output: 
-- | OrderID | OrderDate  | DatePlus3Months |
-- | ------- | ---------- | --------------- |
-- | 1       | 2024-07-15 | 2024-10-15      |
-- | 2       | 2024-08-10 | 2024-11-10      |
-- | 3       | 2024-09-01 | 2024-12-01      |
-- | 4       | 2024-09-10 | 2024-12-10      |
-- | 5       | 2024-08-25 | 2024-11-25      |


/* d. Days Since Order: Calculate days between order date and now */
-- Output: 
-- | OrderID | OrderDate  | DaysSinceOrder |
-- | ------- | ---------- | -------------- |
-- | 1       | 2024-07-15 | 441            |
-- | 2       | 2024-08-10 | 416            |
-- | 3       | 2024-09-01 | 395            |
-- | 4       | 2024-09-10 | 386            |
-- | 5       | 2024-08-25 | 422            |
