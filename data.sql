-- Fictional event roster. All prices are whole Indian rupees.
PRAGMA foreign_keys = ON;
CREATE TABLE events(id INTEGER PRIMARY KEY, title TEXT NOT NULL, capacity INTEGER NOT NULL CHECK(capacity>0), fee INTEGER NOT NULL CHECK(fee>=0));
CREATE TABLE registrations(
  id INTEGER PRIMARY KEY, event_id INTEGER NOT NULL REFERENCES events(id),
  member_id INTEGER NOT NULL, state TEXT NOT NULL CHECK(state IN ('confirmed','cancelled','pending')),
  checked_in INTEGER NOT NULL CHECK(checked_in IN (0,1))
);
CREATE TABLE payments(
  id INTEGER PRIMARY KEY, registration_id INTEGER NOT NULL REFERENCES registrations(id),
  amount INTEGER NOT NULL CHECK(amount>0), status TEXT NOT NULL CHECK(status IN ('paid','failed'))
);
INSERT INTO events VALUES (1,'Testing meetup',2,0),(2,'SQL lab',3,500),(3,'Design clinic',5,250);
INSERT INTO registrations VALUES
 (11,1,101,'confirmed',1),(12,1,101,'confirmed',0),(13,1,102,'confirmed',0),
 (14,1,103,'pending',1),(21,2,101,'confirmed',1),(22,2,102,'confirmed',0),
 (23,2,103,'confirmed',0),(24,2,103,'cancelled',0),(31,3,104,'confirmed',0);
INSERT INTO payments VALUES
 (1,21,500,'failed'),(2,21,500,'paid'),(3,22,500,'failed'),(4,23,450,'paid'),
 (5,31,100,'paid'),(6,31,150,'paid');
