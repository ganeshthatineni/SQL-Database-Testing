-- DB01 | One confirmed seat per member per event. Keep the earliest ID.
SELECT id FROM registrations r
WHERE state='confirmed' AND EXISTS (
  SELECT 1 FROM registrations earlier
  WHERE earlier.event_id=r.event_id AND earlier.member_id=r.member_id
    AND earlier.state='confirmed' AND earlier.id<r.id
);

-- DB02 | Confirmed seats must fit the event capacity. Return event IDs.
SELECT e.id FROM events e JOIN registrations r ON r.event_id=e.id
WHERE r.state='confirmed'
GROUP BY e.id,e.capacity HAVING COUNT(*)>e.capacity;

-- DB03 | Only confirmed registrations can check in.
SELECT id FROM registrations WHERE checked_in=1 AND state<>'confirmed';

-- DB04 | Each confirmed paid-event registration needs a successful payment.
SELECT r.id FROM registrations r JOIN events e ON e.id=r.event_id
LEFT JOIN payments p ON p.registration_id=r.id AND p.status='paid'
WHERE r.state='confirmed' AND e.fee>0 AND p.id IS NULL;

-- DB05 | Successful installments must total the fee. DB04 handles missing payments.
SELECT r.id FROM registrations r JOIN events e ON e.id=r.event_id
JOIN payments p ON p.registration_id=r.id AND p.status='paid'
WHERE r.state='confirmed' AND e.fee>0
GROUP BY r.id,e.fee HAVING SUM(p.amount)<>e.fee;

-- DB06 | Free events must have no successful charges.
SELECT DISTINCT r.id FROM registrations r JOIN events e ON e.id=r.event_id
JOIN payments p ON p.registration_id=r.id
WHERE e.fee=0 AND p.status='paid';
