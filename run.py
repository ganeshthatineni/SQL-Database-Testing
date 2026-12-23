"""Verify exact offending IDs before and after simulated corrections."""
import sqlite3
from pathlib import Path

root = Path(__file__).resolve().parent

def read(name):
    return (root / name).read_text(encoding="utf-8")

db = sqlite3.connect(":memory:")
db.executescript(read("data.sql"))
queries = [q.strip() for q in read("checks.sql").split(";") if q.strip()]
expected = {"DB01":[12], "DB02":[1], "DB03":[14], "DB04":[22], "DB05":[23], "DB06":[]}
if [q.split()[1] for q in queries] != list(expected):
    raise ValueError("Check IDs or order changed. Review the expected results.")

def verify(phase, targets):
    print(phase)
    for query in queries:
        key = query.split()[1]
        found = sorted(row[0] for row in db.execute(query))
        print(key, "expected", targets[key], "found", found)
        if found != targets[key]:
            raise AssertionError(key + " returned unexpected IDs")

verify("Seeded data", expected)
db.executescript(read("corrections.sql"))
verify("After corrections", {key: [] for key in expected})
db.execute("INSERT INTO payments VALUES (9,11,50,'paid')")
verify("Free-event charge regression", {key: [11] if key=="DB06" else [] for key in expected})
db.close()
print("PASS - all 18 comparisons matched")
