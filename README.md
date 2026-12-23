# SQL testing for event registrations

[Ganesh Thatineni](https://github.com/ganeshthatineni) · QA portfolio · SQLite and Python

A free meetup has two seats and three confirmed registrations. Should the organiser increase capacity? In this sample, member 101 booked twice. Cancelling the duplicate brings the roster back within capacity without removing a unique attendee.

This exercise uses fictional data. All changes run in a temporary in-memory database.

## Run the checks

With Python 3 installed, open a terminal in the extracted folder and run `py run.py` on Windows or `python3 run.py` on macOS or Linux. No packages or database server are required.

The runner checks exact IDs. A passing run means the queries caught the planned errors and cleared them after correction. See [captured output](results.txt).

## What the queries found

| Check | Initial finding | After correction |
|---|---|---|
| DB01 · Duplicate booking | Registration 12 repeats 11 | Clear |
| DB02 · Capacity | Event 1 has 3 bookings for 2 seats | Clear |
| DB03 · Check-in | Pending registration 14 marked present | Clear |
| DB04 · Missing payment | Registration 22 has only a failed attempt | Clear |
| DB05 · Payment total | Registration 23 paid ₹450 of ₹500 | Clear |
| DB06 · Free event charge | Clear | Clear |

The final regression step deliberately adds a ₹50 charge to free registration 11. Only DB06 should flag it. Closing the database discards the change.

## Why these cases matter

- **Duplicate scope** — Member 101 also attends event 2. Grouping by member alone would flag a valid booking.
- **Payment retries** — Registration 21 has a failed attempt followed by a successful payment. Counting both would double the amount.
- **Split payments** — Registration 31 pays ₹100 and ₹150 toward a ₹250 fee. Compare the combined amount with the fee.
- **Assumptions** — Each confirmed record reserves one seat. Lower IDs represent earlier bookings. Refunds and cancellations after payment are outside this exercise.

## Files

[Sample schema and records](data.sql) · [Six SQL checks](checks.sql) · [Simulated corrections](corrections.sql) · [Test runner](run.py)
