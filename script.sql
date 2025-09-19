-- Create the database
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Create Authors table
CREATE TABLE Authors (
author_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(255) NOT NULL,
birth_date DATE,
nationality VARCHAR(100)
);

-- Create Categories (Genres) table
CREATE TABLE Categories (
category_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL UNIQUE,
description TEXT
);

-- Create Books table
CREATE TABLE Books (
book_id INT AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(255) NOT NULL,
author_id INT NOT NULL,
category_id INT,
publication_year YEAR,
is_available BOOLEAN DEFAULT TRUE,
FOREIGN KEY (author_id) REFERENCES Authors(author_id),
FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- Create Members table
CREATE TABLE Members (
member_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(255) NOT NULL,
email VARCHAR(255) UNIQUE,
phone_number VARCHAR(15),
join_date DATE DEFAULT CURRENT_DATE
);

-- Create Librarians table
CREATE TABLE Librarians (
librarian_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(255) NOT NULL,
email VARCHAR(255) UNIQUE,
phone_number VARCHAR(15),
hire_date DATE DEFAULT CURRENT_DATE
);

-- Create Borrowing (Loans) table
CREATE TABLE Borrowing (
loan_id INT AUTO_INCREMENT PRIMARY KEY,
member_id INT NOT NULL,
book_id INT NOT NULL,
borrow_date DATE NOT NULL DEFAULT CURRENT_DATE,
return_date DATE,
librarian_id INT,
FOREIGN KEY (member_id) REFERENCES Members(member_id),
FOREIGN KEY (book_id) REFERENCES Books(book_id),
FOREIGN KEY (librarian_id) REFERENCES Librarians(librarian_id)
);