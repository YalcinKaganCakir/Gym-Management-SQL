USE gym_portfolio;
-- Q1: list upcoming classes and trainer names
SELECT c.class_id, c.class_name, t.full_name AS trainer, c.starts_at, c.capacity
FROM classes AS c JOIN trainers AS t ON t.trainer_id = c.trainer_id
ORDER BY c.starts_at;

-- Q2: booked members and corresponding classes
SELECT m.full_name AS member, c.class_name, b.booked_on
FROM bookings AS b
JOIN members AS m ON m.member_id=b.member_id
JOIN classes AS c ON c.class_id=b.class_id
ORDER BY c.class_name, m.full_name;

-- Q3: enrollment count INCLUDING empty classes
SELECT c.class_name, c.capacity, COUNT(b.booking_id) AS booked,
       c.capacity - COUNT(b.booking_id) AS spaces_left
FROM classes AS c LEFT JOIN bookings AS b ON b.class_id=c.class_id
GROUP BY c.class_id,c.class_name,c.capacity
ORDER BY c.class_name;

-- Q4: members who have never booked a class
SELECT m.member_id,m.full_name
FROM members AS m LEFT JOIN bookings AS b ON b.member_id=m.member_id
WHERE b.booking_id IS NULL;

-- Q5: trainers and number of classes taught
SELECT t.full_name,COUNT(c.class_id) AS class_count
FROM trainers AS t LEFT JOIN classes AS c ON c.trainer_id=t.trainer_id
GROUP BY t.trainer_id,t.full_name ORDER BY class_count DESC;

-- Q6: members with at least 2 bookings
SELECT m.full_name,COUNT(b.booking_id) AS booking_count
FROM members AS m JOIN bookings AS b ON b.member_id=m.member_id
GROUP BY m.member_id,m.full_name HAVING COUNT(b.booking_id)>=2;
