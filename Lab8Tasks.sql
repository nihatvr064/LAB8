--CREATE DATABASE Lab8;
--USE Lab8;
--CREATE TABLE Students (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    FullName NVARCHAR(100) NOT NULL,
--    Birthday DATE NOT NULL
--);
--INSERT INTO Students (FullName, Birthday)
--VALUES
--('Nihat Rustemli', '2007-04-04'),
--('Nicat Tanriverdiyev', '2005-10-03'),
--('Ferid Memmedli', '2004-11-10'),	
--('Elbrus Quliyev', '2003-02-20'),
--('Ibrahim Sirinov', '2005-08-15'),
--('Babek Aliyev', '2002-06-12'),
--('Kamran Abbasov', '2006-01-25'),
--('Sabina Mammadova', '2004-09-18'),
--('Gunel Bayramova', '2003-12-05'),
--('Rashad Hasanov', '2001-07-30');

--SELECT * FROM Students;

--SELECT * 
--FROM Students
--WHERE FullName LIKE '%b%' OR FullName LIKE '%B%';

--SELECT *
--FROM Students
--WHERE Birthday < '2005-01-01';

--SELECT *
--FROM Students
--WHERE DATEDIFF(YEAR, Birthday, GETDATE()) > 20;

--ALTER TABLE Students
--ADD Email NVARCHAR(100);

--UPDATE Students
--SET Email = LOWER(REPLACE(FullName, ' ', '')) + '@mail.com';

--UPDATE Students
--SET Email = 'updatedstudent@mail.com'
--WHERE Id = 3;

--DELETE FROM Students
--WHERE Id = 7;

--CREATE TABLE Courses (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    Name NVARCHAR(100) NOT NULL
--);

--INSERT INTO Courses (Name) VALUES
--('Computer Science'),
--('Information Technology'),
--('Software Engineering');

--ALTER TABLE Students
--ADD CourseId INT;

--ALTER TABLE Students
--ADD CONSTRAINT FK_Students_Course
--FOREIGN KEY (CourseId)
--REFERENCES Courses(Id);

--UPDATE Students SET CourseId = 1 WHERE Id IN (1,2,3);
--UPDATE Students SET CourseId = 2 WHERE Id IN (4,5,6);
--UPDATE Students SET CourseId = 3 WHERE Id IN (8,9,10);

--SELECT 
--    s.FullName AS StudentName,
--    c.Name AS CourseName
--FROM Students s
--JOIN Courses c
--ON s.CourseId = c.Id;






-----------TASK 9-----------



--CREATE TABLE Shop (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    Name NVARCHAR(100),
--    Location NVARCHAR(100)
--);

--CREATE TABLE Category (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    Name NVARCHAR(100)
--);

--CREATE TABLE Product (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    Name NVARCHAR(100),
--    Count INT,
--    ShopId INT,
--    CategoryId INT,
--    FOREIGN KEY (ShopId) REFERENCES Shop(Id),
--    FOREIGN KEY (CategoryId) REFERENCES Category(Id)
--);

--INSERT INTO Shop (Name, Location) VALUES
--('Bravo', 'Baku'),
--('Araz', 'Baku'),
--('Rahat', 'Ganja'),
--('Neptun', 'Sumgayit');

--INSERT INTO Category (Name) VALUES
--('Drinks'),
--('Food'),
--('Cleaning');

--INSERT INTO Product (Name, Count, ShopId, CategoryId) VALUES
--('Cola', 25, 1, 1),
--('Fanta', 8, 1, 1),
--('Bread', 40, 2, 2),
--('Milk', 15, 2, 2),
--('Cheese', 5, 3, 2),
--('Soap', 30, 3, 3),
--('Detergent', 12, 4, 3),
--('Water', 50, 4, 1);

--SELECT * FROM Shop;

--SELECT * FROM Shop WHERE Location = 'Baku';

--SELECT * FROM Product WHERE Count > 10;

--SELECT * FROM Product ORDER BY Count DESC;






--------TASK 10-------

--CREATE TABLE Hospital (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    Name NVARCHAR(100),
--    Address NVARCHAR(200)
--);

--CREATE TABLE Speciality (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    Name NVARCHAR(100)
--);

--CREATE TABLE Doctor (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    Name NVARCHAR(100),
--    SpecialityId INT NULL,
--    HospitalId INT,
--    FOREIGN KEY (SpecialityId) REFERENCES Speciality(Id),
--    FOREIGN KEY (HospitalId) REFERENCES Hospital(Id)
--);

--INSERT INTO Hospital (Name, Address) VALUES
--('Central Hospital', 'Baku, Nizami str.'),
--('Medilux Clinic', 'Baku, Yasamal'),
--('Ganja State Hospital', 'Ganja city');

--INSERT INTO Speciality (Name) VALUES
--('Cardiologist'),
--('Neurologist'),
--('Pediatrician');

--INSERT INTO Doctor (Name, SpecialityId, HospitalId) VALUES
--('Dr. Aliyev', 1, 1),
--('Dr. Mammadov', 2, 1),
--('Dr. Hasanov', 3, 2),
--('Dr. Quliyev', NULL, 2),
--('Dr. Rustamli', 1, 3),
--('Dr. Karimov', NULL, 3);

--SELECT
--    d.Name AS DoctorName,
--    h.Name AS HospitalName,
--    s.Name AS SpecialityName
--FROM Doctor d
--JOIN Hospital h ON d.HospitalId = h.Id
--LEFT JOIN Speciality s ON d.SpecialityId = s.Id;

--SELECT *
--FROM Doctor
--WHERE SpecialityId IS NULL;

--SELECT
--    h.Name AS HospitalName,
--    COUNT(d.Id) AS DoctorCount
--FROM Hospital h
--LEFT JOIN Doctor d ON h.Id = d.HospitalId
--GROUP BY h.Name;





--------TASK 11---------



--CREATE TABLE Branch (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    Name NVARCHAR(100),
--    Location NVARCHAR(100)
--);

--CREATE TABLE CarCategory (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    Name NVARCHAR(100)
--);

--CREATE TABLE Car (
--    Id INT IDENTITY(1,1) PRIMARY KEY,
--    PlateNumber NVARCHAR(20),
--    CategoryId INT,
--    BranchId INT,
--    FOREIGN KEY (CategoryId) REFERENCES CarCategory(Id),
--    FOREIGN KEY (BranchId) REFERENCES Branch(Id)
--);

--INSERT INTO Branch (Name, Location) VALUES
--('Baku Center', 'Baku'),
--('Ganja Branch', 'Ganja'),
--('Sumgayit Branch', 'Sumgayit');

--INSERT INTO CarCategory (Name) VALUES
--('Sedan'),
--('SUV'),
--('Hatchback');

--INSERT INTO Car (PlateNumber, CategoryId, BranchId) VALUES
--('10-AA-101', 1, 1),
--('10-BB-202', 2, 1),
--('20-CC-303', 1, 2),
--('20-DD-404', 3, 2);

--SELECT
--    c.PlateNumber,
--    b.Name AS BranchName,
--    cc.Name AS CategoryName
--FROM Car c
--JOIN Branch b ON c.BranchId = b.Id
--JOIN CarCategory cc ON c.CategoryId = cc.Id;

--SELECT
--    cc.Name AS CategoryName,
--    COUNT(c.Id) AS CarCount
--FROM CarCategory cc
--LEFT JOIN Car c ON cc.Id = c.CategoryId
--GROUP BY cc.Name;

--SELECT
--    b.*
--FROM Branch b
--LEFT JOIN Car c ON b.Id = c.BranchId
--WHERE c.Id IS NULL;

