-- Simulate verified corrections on the disposable sample only.
UPDATE registrations SET state='cancelled' WHERE id=12;
UPDATE registrations SET checked_in=0 WHERE id=14;
INSERT INTO payments VALUES (7,22,500,'paid'),(8,23,50,'paid');
