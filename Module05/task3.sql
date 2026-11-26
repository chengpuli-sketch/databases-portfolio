
-- Module 05 - Round 3: Build It
PRAGMA foreign_keys = ON;

-- 1. Create a flat table with 200,000 rows
DROP TABLE IF EXISTS flat_jobpart;

CREATE TABLE flat_jobpart (
    job_id INTEGER,
    machine_id TEXT,
    site TEXT,
    technician TEXT,
    part_no TEXT,
    part_price TEXT,
    done_on TEXT
);

-- Generate 20,000 jobs, each with 10 parts.
WITH RECURSIVE
    j(n) AS (
        SELECT 1
        UNION ALL
        SELECT n + 1 FROM j WHERE n < 20000
    ),
    p(k) AS (
        SELECT 1
        UNION ALL
        SELECT k + 1 FROM p WHERE k < 10
    )
INSERT INTO flat_jobpart
SELECT
    n,
    'cnc-' || printf('%02d', (n % 50) + 1),
    CASE (n % 50)
        WHEN 0 THEN 'Bielefeld'
        ELSE 'Gütersloh'
    END,
    'tech-' || (n % 7),
    'P-' || printf('%04d', (k % 40) + 1),
    printf('%.2f', 5 + (k % 40)),
    date('2026-01-01', '+' || (n % 90) || ' days')
FROM j CROSS JOIN p;

CREATE INDEX ix_flat_machine
ON flat_jobpart(machine_id);

-- Check flat table row count.
SELECT COUNT(*) AS flat_rows
FROM flat_jobpart;


-- 2. Create the normalized 3NF tables
DROP TABLE IF EXISTS job_part;
DROP TABLE IF EXISTS job;
DROP TABLE IF EXISTS part;
DROP TABLE IF EXISTS machine;

CREATE TABLE machine (
    machine_id TEXT PRIMARY KEY,
    site TEXT NOT NULL
);

CREATE TABLE part (
    part_no TEXT PRIMARY KEY,
    part_price REAL NOT NULL
);

CREATE TABLE job (
    job_id INTEGER PRIMARY KEY,
    machine_id TEXT NOT NULL
        REFERENCES machine(machine_id),
    technician TEXT NOT NULL,
    done_on TEXT NOT NULL
);

CREATE TABLE job_part (
    job_id INTEGER REFERENCES job(job_id),
    part_no TEXT REFERENCES part(part_no),
    PRIMARY KEY (job_id, part_no)
);


-- 3. Populate the normalized tables
INSERT INTO machine
SELECT DISTINCT machine_id, site
FROM flat_jobpart;

INSERT INTO part
SELECT DISTINCT part_no, CAST(part_price AS REAL)
FROM flat_jobpart;

INSERT INTO job
SELECT DISTINCT job_id, machine_id, technician, done_on
FROM flat_jobpart;

INSERT INTO job_part
SELECT DISTINCT job_id, part_no
FROM flat_jobpart;


-- 4. Compare row counts
SELECT
    (SELECT COUNT(*) FROM flat_jobpart) AS flat_rows,
    (SELECT COUNT(*) FROM machine) AS machine_rows,
    (SELECT COUNT(*) FROM job) AS job_rows,
    (SELECT COUNT(*) FROM part) AS part_rows,
    (SELECT COUNT(*) FROM job_part) AS normalized_rows;


-- 5. Check database integrity
PRAGMA integrity_check;

-- This should return no rows if there are no foreign key errors.
PRAGMA foreign_key_check;
