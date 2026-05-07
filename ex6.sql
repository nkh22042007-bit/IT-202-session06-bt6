CREATE DATABASE TetVoucherSystem;
USE TetVoucherSystem;

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100)
);

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(100),
    star_rating INT
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    total_price DECIMAL(18, 2),
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

INSERT INTO Users VALUES (1, 'Nguyễn Văn A'), (2, 'Trần Thị B');
INSERT INTO Hotels VALUES (101, 'KS Daewoo', 5), (102, 'KS Mường Thanh', 4), (103, 'KS Sheraton', 5);

INSERT INTO Bookings VALUES 
(1, 1, 101, 30000000, 'COMPLETED'), (2, 1, 103, 25000000, 'COMPLETED'), 
(3, 1, 102, 10000000, 'COMPLETED'),                                
(4, 2, 101, 60000000, 'COMPLETED'),                              
(5, 2, 101, -5000000, 'COMPLETED');                              

SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM 
    Users u
JOIN 
    Bookings b ON u.user_id = b.user_id
JOIN 
    Hotels h ON b.hotel_id = h.hotel_id
WHERE 
    b.status = 'COMPLETED' 
    AND b.total_price > 0
GROUP BY 
    u.user_id, 
    u.user_name, 
    h.star_rating
HAVING 
    SUM(b.total_price) > 50000000
ORDER BY 
    h.star_rating DESC, 
    total_spent DESC;