# Module 4) Working with Database using SQL  
#Assignment 
#For this assignment, you will finish building the contact management database for MarketCo 
use assignment;

 CREATE TABLE Company (
    CompanyID INT PRIMARY KEY,
    CompanyName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10)
);
 
 
#1) Statement to create the Contact table  
CREATE TABLE Contact (
    ContactID INT PRIMARY KEY,
    CompanyID INT,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10),
    FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID)
);
 
#2) Statement to create the Employee table  
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY ,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Salary DECIMAL(10,2),
    HireDate DATE,
    JobTitle VARCHAR(25),
    Email VARCHAR(45),
    Phone VARCHAR(12)
);
 
#3) Statement to create the ContactEmployee table  
CREATE TABLE ContactEmployee (
    ContactEmployeeID INT ,
    ContactID INT,
    EmployeeID INT,
    ContactDate DATE,
    Descriptions VARCHAR(100),
    FOREIGN KEY (ContactID) REFERENCES Contact(ContactID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

INSERT INTO Company (CompanyID, CompanyName, Street, City, State, Zip) VALUES
(1, 'Toll Brothers', '250 Gibraltar Rd', 'Horsham', 'PA', '19044'),
(2, 'Urban Outfitters, Inc.', '5000 South Broad St', 'Philadelphia', 'PA', '19112'),
(3, 'ABC Corporation', '123 Main St', 'New York', 'NY', '10001'),
(4, 'Tech Solutions', '456 Market St', 'San Francisco', 'CA', '94105'),
(5, 'Healthcare United', '789 Oak Ave', 'Chicago', 'IL', '60607'),
(6, 'Global Logistics', '321 Pine St', 'Houston', 'TX', '77002'),
(7, 'Creative Designs', '654 Maple Dr', 'Los Angeles', 'CA', '90001'),
(8, 'Finance Group', '987 Wall St', 'New York', 'NY', '10005'),
(9, 'Retail Partners', '147 Commerce Blvd', 'Dallas', 'TX', '75201'),
(10, 'Energy Systems', '258 Industrial Pkwy', 'Denver', 'CO', '80202');

INSERT INTO Contact (ContactID, CompanyID, FirstName, LastName, Street, City, State, Zip) VALUES
(101, 1, 'Dianne', 'Connor', '123 Elm St', 'Horsham', 'PA', '19044'),
(102, 1, 'Michael', 'Smith', '456 Oak Dr', 'Philadelphia', 'PA', '19103'),
(103, 2, 'Sarah', 'Johnson', '789 Pine Ave', 'New York', 'NY', '10001'),
(104, 3, 'David', 'Williams', '321 Maple Ln', 'Chicago', 'IL', '60607'),
(105, 4, 'Lisa', 'Brown', '654 Cedar Rd', 'San Francisco', 'CA', '94105'),
(106, 5, 'Robert', 'Jones', '987 Birch St', 'Houston', 'TX', '77002'),
(107, 6, 'Emily', 'Davis', '147 Spruce Ct', 'Los Angeles', 'CA', '90001'),
(108, 7, 'James', 'Miller', '258 Fir Way', 'Dallas', 'TX', '75201'),
(109, 8, 'Jessica', 'Wilson', '369 Ash Blvd', 'Denver', 'CO', '80202'),
(110, 9, 'Daniel', 'Taylor', '741 Willow Ln', 'Seattle', 'WA', '98101');


INSERT INTO Employee (EmployeeID, FirstName, LastName, Salary, HireDate, JobTitle, Email, Phone) VALUES
(1001, 'Lesley', 'Bland', 65000.00, '2021-03-15', 'Sales Representative', 'lesley.bland@company.com', '215-555-1234'),
(1002, 'Jack', 'Lee', 72000.00, '2020-07-22', 'Account Manager', 'jack.lee@company.com', '215-555-5678'),
(1003, 'John', 'Doe', 58000.00, '2022-01-10', 'Junior Analyst', 'john.doe@company.com', '215-555-9012'),
(1004, 'Jane', 'Smith', 85000.00, '2019-11-05', 'Senior Developer', 'jane.smith@company.com', '215-555-3456'),
(1005, 'Robert', 'Johnson', 72000.00, '2020-09-18', 'Marketing Specialist', 'robert.johnson@company.com', '215-555-7890'),
(1006, 'Emily', 'Williams', 91000.00, '2018-04-12', 'Project Manager', 'emily.williams@company.com', '215-555-2345'),
(1007, 'Michael', 'Brown', 55000.00, '2023-02-28', 'Customer Support', 'michael.brown@company.com', '215-555-6789'),
(1008, 'Sarah', 'Davis', 68000.00, '2021-08-19', 'Data Analyst', 'sarah.davis@company.com', '215-555-0123'),
(1009, 'David', 'Miller', 78000.00, '2020-12-01', 'Sales Lead', 'david.miller@company.com', '215-555-4567'),
(1010, 'Lisa', 'Wilson', 62000.00, '2022-06-14', 'HR Coordinator', 'lisa.wilson@company.com', '215-555-8901');

INSERT INTO ContactEmployee (ContactEmployeeID, ContactID, EmployeeID, ContactDate, Descriptions) VALUES
(1, 101, 1002, '2024-01-20', 'Discussed new housing project for Toll Brothers'),
(2, 101, 1005, '2024-02-10', 'Follow-up call about contract details'),
(3, 102, 1002, '2024-01-25', 'Initial meeting with Toll Brothers contact'),
(4, 103, 1004, '2024-03-05', 'Urban Outfitters vendor review'),
(5, 104, 1006, '2024-02-15', 'ABC Corporation quarterly planning'),
(6, 105, 1008, '2024-01-30', 'Tech Solutions software demo'),
(7, 106, 1009, '2024-03-12', 'Healthcare United partnership discussion'),
(8, 107, 1001, '2024-02-20', 'Global Logistics shipping rates negotiation'),
(9, 108, 1003, '2024-01-10', 'Creative Designs project kickoff'),
(10, 109, 1007, '2024-03-01', 'Finance Group annual review');

#4) In the Employee table, the statement that changes Lesley Bland’s phone number to 215-555-8800  
SET SQL_SAFE_UPDATES = 0;
UPDATE Employee
SET Phone = '215-555-8800'
WHERE FirstName = 'Lesley' AND LastName = 'Bland';
 
#5) In the Company table, the statement that changes the name of “Urban Outfitters, Inc.” to “Urban Outfitters” . 
UPDATE Company
SET CompanyName = 'Urban Outfitters'
WHERE CompanyName = 'Urban Outfitters, Inc.';
  
#6)  In ContactEmployee table, the statement that removes Dianne Connor’s contact event with Jack Lee (one statement). 
SET SQL_SAFE_UPDATES = 0;
DELETE FROM ContactEmployee
WHERE ContactEmployeeID IN (
    SELECT ContactEmployeeID
    FROM (
        SELECT ce.ContactEmployeeID
        FROM ContactEmployee ce
        JOIN Contact c ON ce.ContactID = c.ContactID
        JOIN Employee e ON ce.EmployeeID = e.EmployeeID
        WHERE c.FirstName = 'Dianne' AND c.LastName = 'Connor'
          AND e.FirstName = 'Jack' AND e.LastName = 'Lee'
    ) AS derived
);
#7) Write the SQL SELECT query that displays the names of the employees that have contacted Toll Brothers (one statement). Run the SQL SELECT query in MySQL Workbench.
# Copy the results below as well. 
SELECT DISTINCT e.FirstName, e.LastName
FROM Employee e
JOIN ContactEmployee ce ON e.EmployeeID = ce.EmployeeID
JOIN Contact c ON ce.ContactID = c.ContactID
JOIN Company co ON c.CompanyID = co.CompanyID
WHERE co.CompanyName = 'Toll Brothers';
 
#8) What is the significance of “%” and “_” operators in the LIKE statement? 
#% – represents zero, one, or multiple characters.Example: WHERE name LIKE 'J%' matches any name starting with 'J'.
#_ – represents exactly one character.Example: WHERE name LIKE '_ohn' matches 'John', 'Rohn', etc.

 
 
#9) Explain normalization in the context of databases. 
   #Normalization is the process of structuring a relational database to reduce data redundancy and improve data integrity. It involves dividing large tables into smaller, 
   #related tables and defining relationships using foreign keys. The main goals are:
   #Eliminate duplicate data
   #Ensure data dependencies are logical
   #Simplify maintenance and queries
   #Common normal forms: 1NF, 2NF, 3NF, BCNF.


 
#10) What does a join in MySQL mean?  
   #A join combines rows from two or more tables based on a related column between them. It allows retrieval of data from multiple tables in a single query.
   #Joins are fundamental for working with normalized databases.


 
#11) 19.What do you understand about DDL, DCL, and DML in MySQL? 
   #DDL (Data Definition Language) – defines or modifies the database structure.Commands: CREATE, ALTER, DROP, TRUNCATE, RENAME.
   #DML (Data Manipulation Language) – manipulates data within tables.Commands: SELECT, INSERT, UPDATE, DELETE.
   #DCL (Data Control Language) – controls access permissions.ommands: GRANT, REVOKE.
   
   
#12) What is the role of the MySQL JOIN clause in a query, and what are some common types of joins?
    #The JOIN clause is used to combine rows from multiple tables based on a relationship. Common join types:

#---INNER JOIN – returns only rows where there is a match in both tables.---

#---LEFT JOIN (LEFT OUTER JOIN) – returns all rows from the left table, and matched rows from the right table; if no match, NULL is returned.---

#---RIGHT JOIN (RIGHT OUTER JOIN) – opposite of LEFT JOIN.---

#----CROSS JOIN – returns the Cartesian product of the two tables (every row from first combined with every row from second).---

#---SELF JOIN – joining a table with itself.---
