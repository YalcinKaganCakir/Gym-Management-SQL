# Gym Management Database | MySQL 8

An introductory relational database project for managing gym members, trainers, fitness classes, and bookings. Built as a **learning portfolio project** using synthetic sample data (no real member information).

## Skills demonstrated
- Relational schema, PK/FK constraints and one-to-many relationships
- CHECK, UNIQUE and referential integrity
- JOIN, GROUP BY, HAVING and aggregate functions
- Simple reports to answer practical questions

## Database structure
- `members`: member profiles
- `trainers`: fitness instructors
- `classes`: class schedule, capacity and trainer
- `bookings`: members registered to classes (unique per member/class)

Relationship: trainers 1..N classes; members N..M classes through bookings.

## Run using MySQL Workbench
1. Open and execute `schema.sql` (creates database and tables).
2. Execute `seed.sql` (inserts **fictional** sample data).
3. Execute `queries.sql` (six useful reports).

**MySQL 8.0+** recommended. Scripts use a dedicated database called `gym_portfolio`; do not run them on a production server.

## What you can explain in interviews
- Why booking is a separate table for a many-to-many relationship
- How a composite UNIQUE constraint prevents duplicate bookings
- How LEFT JOIN differs from INNER JOIN
- Why indexes on foreign keys support common query patterns

## Limitations and future ideas
No user interface or authentication. A future improvement could add a REST API and a capacity check before booking.
