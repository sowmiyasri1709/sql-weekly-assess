CREATE DATABASE CollegeDB;
USE CollegeDB;
CREATE TABLE Departments (
dept_id INT,
dept_name VARCHAR(50),
hod_name VARCHAR(50),
location VARCHAR(50)
);
INSERT INTO Departments VALUES
(101,'Computer Science','Arun Kumar','Block A'),(102,'Information Technology','Priya','Block B'),(103,'Electronics','Karthik','Block C'),
(104,'Mechanical','Ramesh','Block D'),(105,'Commerce','Divya','Block E');
CREATE TABLE Students (
student_id INT,
student_name VARCHAR(50),
age INT,
gender VARCHAR(10),
city VARCHAR(50),
dept_id INT,
marks INT,
admission_date DATE
);
Insert into students values
(1,'Arun', 21,'Male','Chennai', 101, 92,'2025-06-10'),(2,'Priya', 22,'Female','Bangalore',102,85,'2025-06-12'),(3,'Kavin', 20,'Male','Chennai',101, 76,'2025-06-15'),
(4,'Divya', 21,'Female','Madurai', 103, 89,'2025-06-18'),(5,'Rahul', 23,'Male','Coimbatore', 104, 65,'2025-06-20'),
(6,'Sneha', 20,'Female','Chennai', 102, 95,'2025-06-22'),(7,'Vijay', 22,'Male','Salem', 105, 55,'2025-06-25'),(8,'Meena', 21,'female','bangalore',103, 82,'2025-06-28'), 
(9,'Ajay', 23,'Male','Madurai',101, 45,'2025-07-01'),(10,'Nisha',20,'Female','Chennai', 105, 88,'2025-07-05');
select* from students;
select student_name,city,marks from students;
select distinct city from students;
select * from students where marks>80;
select * from students where marks between 60 and 90;
select * from students where city in ('chennai', 'banglore');
select * from students where student_name like 'A%';
select * from students where student_name like '%i%';
select * from students order by marks desc;
select avg(marks) as avg_marks,max(marks) as max_marks,min(marks) as min_marks from students;
select city,count(*) as total_students from students group by city;
select dept_id,count(*) as total_student from students group by dept_id having count(*)>1;
select upper(student_name) as student_name from students;
select s.student_name,d.dept_name from students s inner join departments d on s.dept_id = d.dept_id;
select d.dept_name,s.student_name from departments d left join students s on d.dept_id = s.dept_id;
select student_name as student_name,marks as total_marks from students;




CREATE DATABASE ShoppingDB;
USE ShoppingDB;
CREATE TABLE Customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(50),
email VARCHAR(100),
city VARCHAR(50),
phone VARCHAR(15),
registration_date DATE);
INSERT INTO Customers VALUES
(1,'Arun Kumar','arun@gmail.com','Chennai','9876543210','2025-01-10'),(2,'Priya Sharma','priya@gmail.com','Bangalore','9876543211','2025-02-15'),
(3,'Rahul Raj','rahul@gmail.com','Chennai','9876543212','2025-03-20'),
(4,'Sneha Devi','sneha@gmail.com','Madurai','9876543213','2025-04-05'),(5,'Karthik S','karthik@gmail.com','coimbatore','9876543214','2025-05-12'),
(6,'Meena R','meena@gmail.com','chennai','9876543215','2025-06-18'),(7,'Vijay Kumar','vijay@gmail.com','salem','9876543216','2025-07-22'),
(8,'Divya S','divya@gmail.com','Bangalore','9876543217','2025-08-10');

CREATE TABLE Products (
product_id INT PRIMARY KEY,
product_name VARCHAR(50),
category varchar(50),
price decimal(10,2),
stock int);
INSERT INTO Products VALUES
(101,'Laptop','Electronics',55000, 10),(102,'Mouse','Accessories', 500, 50),(103,'keyboard','Accessories',1200, 30),(104,'Mobile','Electronics', 25000, 15),
(105,'Headphones','Electronics', 2000, 25),(106,'Chair','Furniture', 4500, 12),(107,'Table','Furniture',7000, 8),(108,'USB Cable','Accessories',300, 100);
drop table products;
CREATE TABLE Orders (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
order_status VARCHAR(30),
total_amount DECIMAL(10,2));
INSERT INTO Orders VALUES
(1001, 1,'2025-09-01','Delivered',55500),
(1002, 2,'2025-09-03','Pending', 1200),
(1003, 3,'2025-09-05','Delivered', 25000),
(1004, 1,'2025-09-10','Shipped', 2000),
(1005, 4,'2025-09-12','Cancelled', 4500),
(1006, 5,'2025-09-15','Delivered', 7000),
(1007, 6,'2025-09-18','Pending', 300),
(1008, 2,'2025-09-20','Delivered', 55000);
CREATE TABLE Order_Items (
item_id INT PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT,
unit_price DECIMAL(10,2));
INSERT INTO Order_Items VALUES
(1, 1001, 101, 1, 55000),
(2, 1001, 102, 1, 500),
(3, 1002, 103, 1, 1200),
(4, 1003, 104, 1, 25000),
(5, 1004, 105, 1, 2000),
(6, 1005, 106, 1, 4500),
(7, 1006, 107, 1, 7000),
(8, 1007, 108, 1, 300),
(9, 1008, 101, 1, 55000);











