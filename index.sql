-- CREATE DATABASE lesson3;
-- \c lesson3;

-- CREATE TABLE Customers (
--     id SERIAL PRIMARY KEY,
--     name VARCHAR(100) NOT NULL,
--     phone VARCHAR(20)
-- );

-- CREATE TABLE Products (
--     id SERIAL PRIMARY KEY,
--     name VARCHAR(100) NOT NULL,
--     price DECIMAL(10, 2) NOT NULL
-- );

-- CREATE TABLE Orders (
--     id SERIAL PRIMARY KEY,
--     customer_id INT REFERENCES Customers(id) ON DELETE CASCADE,
--     product_id INT REFERENCES Products(id) ON DELETE CASCADE,
--     quantity INT NOT NULL
-- );

-- INSERT INTO Customers (name, phone) VALUES
-- ('Ali', '998901112233'),
-- ('Vali', '998903334455'),
-- ('Gulnoza', '998905556677'),
-- ('Dilshod', '998907778899'),
-- ('Aziza', '998909990011');

-- INSERT INTO Products (name, price) VALUES
-- ('Telefon', 250.00),
-- ('Noutbuk', 900.00),
-- ('Planshet', 400.00),
-- ('Quloqchin', 50.00),
-- ('Sichqoncha', 25.00);

-- INSERT INTO Orders (customer_id, product_id, quantity) VALUES
-- (1, 1, 2),
-- (2, 3, 1),
-- (3, 2, 1),
-- (4, 5, 3),
-- (5, 4, 1);

-- SELECT 
--     c.name AS customer_name,
--     c.phone,
--     p.name AS product_name,
--     o.quantity
-- FROM Orders o
-- JOIN Customers c ON o.customer_id = c.id
-- JOIN Products p ON o.product_id = p.id;

-- SELECT 
--     o.id AS order_id,
--     c.name AS customer_name,
--     p.name AS product_name
-- FROM Orders o
-- JOIN Customers c ON o.customer_id = c.id
-- JOIN Products p ON o.product_id = p.id;

-- SELECT 
--     p.name AS product_name,
--     o.id AS order_id
-- FROM Products p
-- LEFT JOIN Orders o ON o.product_id = p.id;

-- SELECT 
--     c.name AS customer_name,
--     p.name AS product_name,
--     o.quantity
-- FROM Customers c
-- FULL JOIN Orders o ON c.id = o.customer_id
-- FULL JOIN Products p ON o.product_id = p.id;






-- 2-vazifa
-- CREATE TABLE Students (
--     id SERIAL PRIMARY KEY,
--     name VARCHAR(100) NOT NULL
-- );

-- CREATE TABLE Courses (
--     id SERIAL PRIMARY KEY,
--     name VARCHAR(100) NOT NULL
-- );

-- CREATE TABLE Enrollments (
--     student_id INT REFERENCES Students(id) ON DELETE CASCADE,
--     course_id INT REFERENCES Courses(id) ON DELETE CASCADE,
--     PRIMARY KEY (student_id, course_id)
-- );

-- INSERT INTO Students (name) VALUES
-- ('Muhammadali'),
-- ('Vali'),
-- ('Farrux'),
-- ('Dilshod'),
-- ('Aziza');

-- INSERT INTO Courses (name) VALUES
-- ('Matematika'),
-- ('Fizika'),
-- ('Ingliz tili'),
-- ('Dasturlash'),
-- ('Tarix');

-- INSERT INTO Enrollments (student_id, course_id) VALUES
-- (1, 1),
-- (1, 4),
-- (2, 2),
-- (3, 1),
-- (3, 3),
-- (4, 4),
-- (5, 5);

-- SELECT 
--     s.name AS student_name,
--     c.name AS course_name
-- FROM Students s
-- JOIN Enrollments e ON s.id = e.student_id
-- JOIN Courses c ON e.course_id = c.id;

-- SELECT 
--     s.name AS student_name,
--     c.name AS course_name
-- FROM Students s
-- FULL JOIN Enrollments e ON s.id = e.student_id
-- FULL JOIN Courses c ON e.course_id = c.id
-- WHERE e.student_id IS NULL OR e.course_id IS NULL;
