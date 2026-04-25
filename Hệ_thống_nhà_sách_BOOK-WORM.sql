CREATE DATABASE BookWorm;
USE BookWorm;

-- Bảng author
CREATE TABLE authors (
   id INT PRIMARY KEY AUTO_INCREMENT,
   full_name VARCHAR(100) NOT NULL,
   birth_year YEAR,
   nationality VARCHAR(50)
);

-- Bảng book
CREATE TABLE books (
   id INT PRIMARY KEY AUTO_INCREMENT,
   book_name VARCHAR(100) NOT NULL,
   category VARCHAR(100),
   author_id INT,
   price DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (price >= 0),
   publish_year YEAR,
   
   FOREIGN KEY(author_id) REFERENCES authors(id)
);

-- Bảng customer
CREATE TABLE customers (
   id INT PRIMARY KEY AUTO_INCREMENT,
   full_name VARCHAR(100) NOT NULL,
   email VARCHAR(100) NOT NULL UNIQUE,
   phone VARCHAR(15) NOT NULL UNIQUE,
   registration_date DATE DEFAULT(CURRENT_DATE)
);