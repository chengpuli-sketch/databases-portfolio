
-- Module 05 - Round 2: Break It
-- Demonstrate update, insert and delete anomalies.

DROP TABLE IF EXISTS flat5;

CREATE TABLE flat5 (
    job_id INTEGER,
    machine_id TEXT,
    site TEXT,
    technician TEXT,
    part_no TEXT,
    part_price REAL
);

-- Insert the five sample rows.
INSERT INTO flat5 VALUES
    (1, 'cnc-01', 'Gütersloh', 'tech-0', 'P-0001', 6.00),
    (1, 'cnc-01', 'Gütersloh', 'tech-0', 'P-0002', 7.00),
    (2, 'cnc-02', 'Gütersloh', 'tech-1', 'P-0001', 6.00),
    (2, 'cnc-02', 'Gütersloh', 'tech-1', 'P-0003', 8.50),
    (3, 'cnc-01', 'Gütersloh', 'tech-0', 'P-0003', 8.50);

-- Show the original data.
SELECT 'Original data' AS stage;
SELECT * FROM flat5 ORDER BY job_id, part_no;

-- 1. UPDATE ANOMALY
-- Move machine cnc-01 to Bielefeld.
-- The same machine appears in three rows, so all three must be updated.
UPDATE flat5
SET site = 'Bielefeld'
WHERE machine_id = 'cnc-01';

SELECT 'After update anomaly' AS stage;
SELECT * FROM flat5 ORDER BY job_id, part_no;

-- 2. INSERT ANOMALY
-- The flat table stores parts only as part of a job-part row.
-- A new part with no job cannot be represented naturally.
-- Inserting a made-up job would create false information.
SELECT
    'Insert anomaly: cannot naturally store a part without a job'
    AS explanation;

-- 3. DELETE ANOMALY
-- P-0002 is only used by job 1.
-- Deleting this row also removes the only stored record of its price.
DELETE FROM flat5
WHERE job_id = 1 AND part_no = 'P-0002';

SELECT 'After delete anomaly' AS stage;
SELECT * FROM flat5 ORDER BY job_id, part_no;

-- Check whether P-0002 still exists.
SELECT COUNT(*) AS remaining_p0002_rows
FROM flat5
WHERE part_no = 'P-0002';
