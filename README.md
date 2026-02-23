# 🏨 Hotel Reservation Database

A MySQL-based relational database system for managing hotel reservations, customers, rooms, and payments.

---

## 📁 Database Schema

The database `Hotel_Reservation` consists of four tables:

### 1. `Customer`
Stores guest information.

| Column | Type | Description |
|---|---|---|
| `customer_id` | INT (PK, AUTO_INCREMENT) | Unique customer identifier |
| `name` | VARCHAR(100) | Customer full name |
| `phone` | VARCHAR(15) | Contact number |
| `email` | VARCHAR(100) UNIQUE | Email address |
| `address` | TEXT | Residential address |

### 2. `Room`
Stores room details and availability.

| Column | Type | Description |
|---|---|---|
| `room_id` | INT (PK, AUTO_INCREMENT) | Unique room identifier |
| `room_type` | VARCHAR(50) | Type of room (Single, Double, Suite, Deluxe) |
| `price` | DECIMAL(10,2) | Price per night |
| `status` | ENUM | `Available` or `Booked` |

### 3. `Reservation`
Links customers to rooms with check-in/check-out dates.

| Column | Type | Description |
|---|---|---|
| `reservation_id` | INT (PK, AUTO_INCREMENT) | Unique reservation identifier |
| `customer_id` | INT (FK) | References `Customer(customer_id)` |
| `room_id` | INT (FK) | References `Room(room_id)` |
| `check_in` | DATE | Check-in date |
| `check_out` | DATE | Check-out date |

### 4. `Payment`
Records payments linked to reservations.

| Column | Type | Description |
|---|---|---|
| `payment_id` | INT (PK, AUTO_INCREMENT) | Unique payment identifier |
| `reservation_id` | INT (FK) | References `Reservation(reservation_id)` |
| `amount` | DECIMAL(10,2) | Payment amount |
| `payment_mode` | ENUM | `Cash` or `Online` |
| `payment_date` | DATE | Date of payment |

---

## 🔗 Entity Relationships

```
Customer (1) ──< Reservation >── Room (1)
                     (1)
                      |
                  Payment (1)
```

- One **Customer** can have many **Reservations**
- One **Room** can have many **Reservations**
- One **Reservation** has one **Payment**
- All foreign keys use `ON DELETE CASCADE`

---

## 🗃️ Sample Data

### Customers
| ID | Name | Phone | Email | Address |
|---|---|---|---|---|
| 1 | Amit Sharma | 9876543210 | amit@gmail.com | Mumbai, India |
| 2 | Priya Verma | 9123456780 | priya@gmail.com | Delhi, India |
| 3 | Rahul Mehta | 9988776655 | rahul@gmail.com | Pune, India |
| 4 | Sneha Iyer | 9090909090 | sneha@gmail.com | Chennai, India |
| 5 | Arjun Patel | 9001122334 | arjun@gmail.com | Ahmedabad, India |

### Rooms
| ID | Type | Price/Night | Status |
|---|---|---|---|
| 1 | Single | ₹1,500 | Available |
| 2 | Double | ₹2,500 | Booked |
| 3 | Suite | ₹5,000 | Available |
| 4 | Deluxe | ₹3,500 | Available |
| 5 | Single | ₹1,600 | Booked |

### Reservations
| ID | Customer | Room | Check-In | Check-Out |
|---|---|---|---|---|
| 1 | Amit Sharma | Double | 2026-03-01 | 2026-03-03 |
| 2 | Priya Verma | Single | 2026-03-05 | 2026-03-07 |
| 3 | Rahul Mehta | Suite | 2026-03-10 | 2026-03-12 |
| 4 | Sneha Iyer | Deluxe | 2026-03-15 | 2026-03-18 |
| 5 | Arjun Patel | Single | 2026-03-20 | 2026-03-22 |

### Payments
| ID | Reservation | Amount | Mode | Date |
|---|---|---|---|---|
| 1 | 1 | ₹5,000 | Online | 2026-02-28 |
| 2 | 2 | ₹3,000 | Cash | 2026-03-04 |
| 3 | 3 | ₹10,000 | Online | 2026-03-09 |
| 4 | 4 | ₹10,500 | Cash | 2026-03-14 |
| 5 | 5 | ₹3,200 | Online | 2026-03-19 |

---

## 🔍 Sample Queries

### 1. Get all customer reservations with room details
```sql
SELECT
  c.name AS customer_name,
  r.room_type,
  res.check_in,
  res.check_out
FROM Customer c
JOIN Reservation res ON c.customer_id = res.customer_id
JOIN Room r ON res.room_id = r.room_id;
```

### 2. Count rooms by type
```sql
SELECT
  room_type,
  COUNT(*) AS total_rooms
FROM Room
GROUP BY room_type;
```

---

## 🚀 Setup Instructions

1. Open your MySQL client or workbench.
2. Run the following to create and select the database:
   ```sql
   CREATE DATABASE Hotel_Reservation;
   USE Hotel_Reservation;
   ```
3. Execute the `CREATE TABLE` statements in this order:
   - `Customer`
   - `Room`
   - `Reservation`
   - `Payment`
4. Insert the sample data using the `INSERT INTO` statements.
5. Run the sample queries to verify the setup.

---

## 🛠️ Tech Stack

- **Database:** MySQL
- **Language:** SQL

---

## 📌 Notes

- All tables use `AUTO_INCREMENT` primary keys.
- `ON DELETE CASCADE` ensures referential integrity — deleting a customer or room will automatically remove associated reservations and payments.
- The `status` field in `Room` should be updated programmatically when a reservation is made or cancelled.
