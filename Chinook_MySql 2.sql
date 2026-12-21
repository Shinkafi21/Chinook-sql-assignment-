-- Task 1: Clean Email
SELECT
    CustomerId,
    FirstName,
    LastName,
    Email AS `Original Email`,
    TRIM(Email) AS `Cleaned Email`
FROM customer;

-- Task 2: Format Full Name
SELECT
    CustomerId,
    FirstName,
    LastName,
    CONCAT(
        UPPER(SUBSTRING(FirstName, 1, 1)),
        LOWER(SUBSTRING(FirstName, 2)),
        ' ',
        UPPER(SUBSTRING(LastName, 1, 1)),
        LOWER(SUBSTRING(LastName, 2))
    ) AS `Full Name`
FROM customer;

-- Task 3: CityCode
SELECT
    CustomerId,
    FirstName,
    LastName,
    City,
    LOWER(SUBSTRING(City, 1, 3)) AS CityCode
FROM customer;

-- Task 4: Invoice Date YYYY-MM-DD
SELECT
    InvoiceId,
    CustomerId,
    InvoiceDate,
    DATE_FORMAT(InvoiceDate, '%Y-%m-%d') AS `Formatted Date`
FROM invoice;

-- Task 5: CustomerID_Hash
SELECT
    CustomerId,
    FirstName,
    LastName,
    CONCAT(
        LOWER(SUBSTRING(FirstName, 1, 2)),
        LOWER(SUBSTRING(LastName, 1, 2))
    ) AS CustomerID_Hash
FROM customer;

-- Task 7: InvoiceId as CHAR
SELECT
    CAST(InvoiceId AS CHAR) AS InvoiceId,
    CustomerId,
    Total
FROM invoice;

-- Task 8: EmailDomain
SELECT
    FirstName,
    LastName,
    Email,
    SUBSTRING(Email, LOCATE('@', Email) + 1) AS EmailDomain
FROM customer;

-- Task 9: FirstName Length
SELECT
    CustomerId,
    FirstName,
    LastName,
    LENGTH(FirstName) AS FirstNameLength
FROM customer;

-- Task 10: Employee Titles Lowercase
SELECT
    EmployeeId,
    LastName,
    Title,
    LOWER(Title) AS Title_Lowercase
FROM employee;