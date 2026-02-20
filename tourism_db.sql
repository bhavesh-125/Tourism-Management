CREATE DATABASE tourism_db;
USE tourism_db;


CREATE TABLE users (
  user_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50),
  email VARCHAR(50),
  age INT,
  country VARCHAR(50)
);

CREATE TABLE preferences (
  pref_id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  budget DECIMAL(10,2),
  climate VARCHAR(20),
  interest VARCHAR(50),
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE destinations (
  destination_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50),
  location VARCHAR(50),
  type VARCHAR(30),
  climate VARCHAR(20),
  avg_cost DECIMAL(10,2),
  best_season VARCHAR(20),
  rating FLOAT
);

CREATE TABLE visits (
  visit_id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  destination_id INT,
  visit_date DATE,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (destination_id) REFERENCES destinations(destination_id)
);

CREATE TABLE reviews (
  review_id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  destination_id INT,
  rating FLOAT,
  comment VARCHAR(255),
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (destination_id) REFERENCES destinations(destination_id)
);

INSERT INTO users (name, email, age, country)
VALUES 
('Amit', 'amit@gmail.com', 25, 'India'),
('Priya', 'priya@yahoo.com', 29, 'India'),
('Ravi', 'ravi@gmail.com', 32, 'India'),
('Sara', 'sara@hotmail.com', 27, 'UK'),
('John', 'john@gmail.com', 30, 'USA'),
('Anita', 'anita@gmail.com', 26, 'India'),
('Raj', 'raj@gmail.com', 28, 'India'),
('Liam', 'liam@gmail.com', 35, 'Canada');

INSERT INTO preferences (user_id, budget, climate, interest)
VALUES 
(1, 25000, 'Cold', 'Adventure'),
(2, 15000, 'Hot', 'Cultural'),
(3, 30000, 'Cold', 'Nature'),
(4, 20000, 'Warm', 'Relaxation'),
(5, 35000, 'Hot', 'Beach'),
(6, 22000, 'Cold', 'Adventure'),
(7, 18000, 'Hot', 'Cultural'),
(8, 40000, 'Cold', 'Luxury');


INSERT INTO destinations (name, location, type, climate, avg_cost, best_season, rating)
VALUES
('Manali', 'Himachal Pradesh', 'Hill', 'Cold', 20000, 'Winter', 4.6),
('Goa', 'Goa', 'Beach', 'Hot', 18000, 'Summer', 4.7),
('Jaipur', 'Rajasthan', 'Cultural', 'Hot', 15000, 'Winter', 4.3),
('Ooty', 'Tamil Nadu', 'Hill', 'Cold', 17000, 'Monsoon', 4.5),
('Shimla', 'Himachal Pradesh', 'Hill', 'Cold', 22000, 'Winter', 4.5),
('Mysore', 'Karnataka', 'Cultural', 'Warm', 16000, 'Winter', 4.2),
('Darjeeling', 'West Bengal', 'Hill', 'Cold', 21000, 'Spring', 4.4),
('Andaman', 'Andaman Islands', 'Beach', 'Hot', 25000, 'Summer', 4.6),
('Varanasi', 'Uttar Pradesh', 'Cultural', 'Hot', 14000, 'Winter', 4.1);

INSERT INTO visits (user_id, destination_id, visit_date)
VALUES
(1, 1, '2023-12-10'),
(2, 3, '2024-02-15'),
(3, 7, '2024-06-01'),
(4, 5, '2023-11-20'),
(5, 2, '2024-05-25'),
(6, 4, '2023-08-05'),
(7, 8, '2024-01-30'),
(8, 9, '2024-07-18');

INSERT INTO reviews (user_id, destination_id, rating, comment)
VALUES
(1, 1, 4.8, 'Amazing snow and scenic beauty!'),
(2, 3, 4.2, 'Rich culture and great architecture.'),
(3, 7, 4.5, 'Peaceful hill station.'),
(4, 5, 4.6, 'Loved the view and climate.'),
(5, 2, 4.9, 'Best beach vacation ever!'),
(6, 4, 4.3, 'Nice and calm weather.'),
(7, 8, 4.7, 'Crystal clear water, must visit!'),
(8, 9, 4.1, 'Very spiritual experience.');

