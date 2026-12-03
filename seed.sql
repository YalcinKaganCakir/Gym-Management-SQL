USE gym_portfolio;
-- Fictional names and example.com addresses only.
INSERT INTO members (full_name,email,joined_on) VALUES
 ('Deniz Kaya','deniz@example.com','2026-10-02'),
 ('Ece Yilmaz','ece@example.com','2026-10-05'),
 ('Ali Demir','ali@example.com','2026-10-12'),
 ('Mina Aydin','mina@example.com','2026-10-21'),
 ('Can Arslan','can@example.com','2026-11-03');
INSERT INTO trainers (full_name,specialty) VALUES
 ('Selin Ak','Pilates'),('Emre Gul','Strength'),('Oya Koc','Yoga');
INSERT INTO classes (class_name,trainer_id,starts_at,capacity) VALUES
 ('Morning Pilates',1,'2027-01-10 09:00:00',8),
 ('Strength Basics',2,'2027-01-11 18:00:00',10),
 ('Evening Yoga',3,'2027-01-12 19:00:00',12),
 ('Pilates Core',1,'2027-01-13 10:00:00',6);
INSERT INTO bookings (member_id,class_id,booked_on) VALUES
 (1,1,'2026-12-01'),(2,1,'2026-12-01'),(3,2,'2026-12-02'),
 (1,2,'2026-12-02'),(4,3,'2026-12-02'),(2,3,'2026-12-03');
