DROP DATABASE IF EXISTS book_worm;
CREATE DATABASE book_worm;
USE book_worm;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,0) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,

    FOREIGN KEY (author_id)
        REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Haruki Murakami', 1949, 'Nhật Bản'),
('J.K. Rowling', 1965, 'Anh'),
('Paulo Coelho', 1947, 'Brazil'),
('Dan Brown', 1964, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mắt biếc', 'Tiểu thuyết', 1, 80000, 1990),
('Rừng Na Uy', 'Tiểu thuyết', 2, 120000, 1987),
('Harry Potter', 'Fantasy', 3, 200000, 1997),
('Nhà giả kim', 'Triết lý', 4, 90000, 1988),
('Mật mã Da Vinci', 'Trinh thám', 5, 150000, 2003);

INSERT INTO customers (full_name, email, phone) VALUES
('Nguyễn Văn A', 'a@gmail.com', '0123456789'),
('Trần Thị B', 'b@gmail.com', '0123456790'),
('Lê Văn C', 'c@gmail.com', '0123456791'),
('Phạm Thị D', 'd@gmail.com', '0123456792'),
('Hoàng Văn E', 'e@gmail.com', '0123456793');

SELECT * FROM authors;
SELECT * FROM books;
SELECT * FROM customers;