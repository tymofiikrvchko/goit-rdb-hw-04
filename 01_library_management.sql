DROP DATABASE IF EXISTS LibraryManagement;
CREATE DATABASE LibraryManagement;
USE LibraryManagement;

CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL
);

CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    publication_year YEAR NOT NULL,
    author_id INT NOT NULL,
    genre_id INT NOT NULL,
    CONSTRAINT fk_books_authors
        FOREIGN KEY (author_id)
        REFERENCES authors(author_id),
    CONSTRAINT fk_books_genres
        FOREIGN KEY (genre_id)
        REFERENCES genres(genre_id)
);

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL
);

CREATE TABLE borrowed_books (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    user_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    CONSTRAINT fk_borrowed_books_books
        FOREIGN KEY (book_id)
        REFERENCES books(book_id),
    CONSTRAINT fk_borrowed_books_users
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);

INSERT INTO authors (author_name) VALUES
('Ivan Franko'),
('Lesya Ukrainka');

INSERT INTO genres (genre_name) VALUES
('Novel'),
('Poetry');

INSERT INTO books (title, publication_year, author_id, genre_id) VALUES
('Zakhar Berkut', 1999, 1, 1),
('Lisova Pisnia', 2011, 2, 2);

INSERT INTO users (username, email) VALUES
('andrii', 'andrii@example.com'),
('olena', 'olena@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
(1, 1, '2026-05-01', '2026-05-10'),
(2, 2, '2026-05-02', NULL);

SELECT * FROM authors;
SELECT * FROM genres;
SELECT * FROM books;
SELECT * FROM users;
SELECT * FROM borrowed_books;
