# Module 02 - Task 2: Integrity Audit

## 1. Orphan Maintenance Jobs

```sql
SELECT m.job_id, m.machine_name
FROM maint_job m
LEFT JOIN machine x ON m.machine_name = x.machine_name
WHERE x.machine_name IS NULL;
```

**Result:** Job 3 references machine `cnc-05`, which does not exist.

**Impact:** A maintenance job cannot be assigned to a valid machine.

## 2. Duplicate Part Numbers

```sql
SELECT part_no, COUNT(*) AS copies
FROM part
GROUP BY part_no
HAVING COUNT(*) > 1;
```

**Result:** Part `P-1003` appears twice.

**Impact:** Duplicate part numbers can cause duplicate records and incorrect reports.

## 3. Text-Based Prices

```sql
SELECT part_no, unit_price
FROM part
WHERE unit_price < '15';
```

**Result:** `unit_price` is stored as TEXT. The query returns `P-1001` with price `12.50`.

**Impact:** Text comparison can produce incorrect numeric filtering and financial reports.

## 4. Invalid Installation Dates

```sql
SELECT machine_name, installed
FROM machine
WHERE installed NOT GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]';
```

**Result:** `RANDOM-NAME` has installation date `unknown`.

**Impact:** Invalid dates make maintenance planning and date calculations unreliable.

## 5. Incorrect Parts Join

```sql
SELECT j.job_id, p.description
FROM maint_job j
JOIN part p ON p.part_no = j.parts_used;
```

**Result:** Job 1 does not match because `parts_used` contains `P-1001,P-1002`. Job 2 shows duplicate coolant filter rows because `P-1003` is duplicated.

**Impact:** Comma-separated part numbers cause incomplete maintenance and parts reports.