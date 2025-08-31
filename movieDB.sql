CREATE DATABASE movieDB;
USE movieDB;

CREATE TABLE movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    year INT
);

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);

CREATE TABLE ratings (
    rating_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    movie_id INT,
    rating DECIMAL(2,1),
    rating_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

INSERT INTO movies (title, genre, year) VALUES
('Inception', 'Sci-Fi', 2010),
('Titanic', 'Romance', 1997),
('Avengers', 'Action', 2012),
('The Dark Knight', 'Action', 2008),
('Interstellar', 'Sci-Fi', 2014);

INSERT INTO users (name, age, city) VALUES
('Amit', 25, 'Delhi'),
('Sneha', 30, 'Mumbai'),
('Rahul', 22, 'Bangalore'),
('Priya', 28, 'Kolkata'),
('Karan', 27, 'Delhi');

INSERT INTO ratings (user_id, movie_id, rating, rating_date) VALUES
(1, 1, 4.5, '2025-08-01'),
(2, 2, 5.0, '2025-08-02'),
(3, 3, 4.0, '2025-08-03'),
(4, 4, 4.8, '2025-08-05'),
(5, 5, 4.7, '2025-08-07'),
(1, 2, 4.6, '2025-08-09'),
(2, 3, 4.2, '2025-08-10'),
(3, 4, 4.9, '2025-08-11'),
(4, 1, 4.3, '2025-08-13'),
(5, 5, 5.0, '2025-08-15');
