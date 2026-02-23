9.1 Database Creation
DROP DATABASE IF EXISTS Hotel_Reservation;
CREATE DATABASE Hotel_Reservation;
USE Hotel_Reservation;

9.2 TABLE CREATION
-- Customer Table
CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    address TEXT
);

-- Room Table
CREATE TABLE Room (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    status ENUM('Available', 'Booked') DEFAULT 'Available'
);

-- Reservation Table
CREATE TABLE Reservation (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_room
        FOREIGN KEY (room_id) REFERENCES Room(room_id)
        ON DELETE CASCADE
);





-- Payment Table
CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_mode ENUM('Cash', 'Online') NOT NULL,
    payment_date DATE NOT NULL,
    CONSTRAINT fk_reservation
        FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id)
        ON DELETE CASCADE
);

9.3 INSERT SAMPLE DATA 
-- Customers
INSERT INTO Customer (name, phone, email, address) VALUES
('Amit Sharma', '9876543210', 'amit@gmail.com', 'Mumbai, India'),
('Priya Verma', '9123456780', 'priya@gmail.com', 'Delhi, India'),
('Rahul Mehta', '9988776655', 'rahul@gmail.com', 'Pune, India'),
('Sneha Iyer', '9090909090', 'sneha@gmail.com', 'Chennai, India'),
('Arjun Patel', '9001122334', 'arjun@gmail.com', 'Ahmedabad, India');

-- Rooms
INSERT INTO Room (room_type, price, status) VALUES
('Single', 1500.00, 'Available'),
('Double', 2500.00, 'Booked'),
('Suite', 5000.00, 'Available'),
('Deluxe', 3500.00, 'Available'),
('Single', 1600.00, 'Booked');

-- Reservations
INSERT INTO Reservation (customer_id, room_id, check_in, check_out) VALUES
(1, 2, '2026-03-01', '2026-03-03'),
(2, 1, '2026-03-05', '2026-03-07'),
(3, 3, '2026-03-10', '2026-03-12'),
(4, 4, '2026-03-15', '2026-03-18'),
(5, 5, '2026-03-20', '2026-03-22');





-- Payments
INSERT INTO Payment (reservation_id, amount, payment_mode, payment_date) VALUES
(1, 5000.00, 'Online', '2026-02-28'),
(2, 3000.00, 'Cash', '2026-03-04'),
(3, 10000.00, 'Online', '2026-03-09'),
(4, 10500.00, 'Cash', '2026-03-14'),
(5, 3200.00, 'Online', '2026-03-19');

9.4 SAMPLE QUERIES
-- Join Query: Customer Reservations
SELECT 
    c.name AS customer_name,
    r.room_type,
    res.check_in,
    res.check_out
FROM Customer c
JOIN Reservation res ON c.customer_id = res.customer_id
JOIN Room r ON res.room_id = r.room_id;

-- Group By Query: Count Rooms by Type
SELECT 
    room_type,
    COUNT(*) AS total_rooms
FROM Room
GROUP BY room_type;
