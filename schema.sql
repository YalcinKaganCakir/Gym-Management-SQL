-- A standalone educational database. MySQL 8.0+
CREATE DATABASE IF NOT EXISTS gym_portfolio CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gym_portfolio;

CREATE TABLE IF NOT EXISTS members (
  member_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(180) NOT NULL UNIQUE,
  joined_on DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS trainers (
  trainer_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  specialty VARCHAR(80) NOT NULL
);

CREATE TABLE IF NOT EXISTS classes (
  class_id INT AUTO_INCREMENT PRIMARY KEY,
  class_name VARCHAR(100) NOT NULL,
  trainer_id INT NOT NULL,
  starts_at DATETIME NOT NULL,
  capacity INT NOT NULL,
  CONSTRAINT ck_class_capacity CHECK (capacity BETWEEN 1 AND 100),
  CONSTRAINT fk_class_trainer FOREIGN KEY (trainer_id)
    REFERENCES trainers(trainer_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS bookings (
  booking_id INT AUTO_INCREMENT PRIMARY KEY,
  member_id INT NOT NULL,
  class_id INT NOT NULL,
  booked_on DATE NOT NULL,
  CONSTRAINT uq_member_class UNIQUE (member_id, class_id),
  CONSTRAINT fk_booking_member FOREIGN KEY (member_id)
    REFERENCES members(member_id) ON DELETE CASCADE,
  CONSTRAINT fk_booking_class FOREIGN KEY (class_id)
    REFERENCES classes(class_id) ON DELETE CASCADE
);
