
-- Module 05 - Round 4: Race It

-- 1. Build a denormalized reporting table.
DROP TABLE IF EXISTS report_jobpart;

CREATE TABLE report_jobpart AS
SELECT
    j.job_id,
    m.machine_id,
    m.site,
    j.technician,
    jp.part_no,
    p.part_price,
    j.done_on
FROM job j
JOIN machine m
    ON m.machine_id = j.machine_id
JOIN job_part jp
    ON jp.job_id = j.job_id
JOIN part p
    ON p.part_no = jp.part_no;

-- Add an index for machine lookups.
CREATE INDEX ix_report_machine
ON report_jobpart(machine_id);

-- Check report table row count.
SELECT COUNT(*) AS report_rows
FROM report_jobpart;


-- 2. Query A: normalized design
EXPLAIN QUERY PLAN
SELECT
    m.machine_id,
    m.site,
    j.technician,
    SUM(p.part_price) AS cost
FROM job j
JOIN machine m
    ON m.machine_id = j.machine_id
JOIN job_part jp
    ON jp.job_id = j.job_id
JOIN part p
    ON p.part_no = jp.part_no
WHERE j.done_on >= date('2026-03-01')
GROUP BY m.machine_id, j.technician;


-- 3. Query B: denormalized design
EXPLAIN QUERY PLAN
SELECT
    machine_id,
    site,
    technician,
    SUM(part_price) AS cost
FROM report_jobpart
WHERE done_on >= date('2026-03-01')
GROUP BY machine_id, technician;
