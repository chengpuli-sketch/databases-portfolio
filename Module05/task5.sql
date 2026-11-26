
.timer on

-- Update the normalized design: one machine row
UPDATE machine
SET site = 'Bielefeld'
WHERE machine_id = 'cnc-02';

-- Update the denormalized design: repeated report rows
UPDATE report_jobpart
SET site = 'Bielefeld'
WHERE machine_id = 'cnc-02';

-- Count affected rows in each design
SELECT 'Normalized machine rows' AS design, COUNT(*) AS rows
FROM machine
WHERE machine_id = 'cnc-02';

SELECT 'Denormalized report rows' AS design, COUNT(*) AS rows
FROM report_jobpart
WHERE machine_id = 'cnc-02';

-- Compare storage size (bytes)
SELECT
    'Normalized tables' AS design,
    SUM(pgsize) AS bytes
FROM dbstat
WHERE name IN ('job', 'job_part', 'part', 'machine');

SELECT
    'Denormalized report table' AS design,
    SUM(pgsize) AS bytes
FROM dbstat
WHERE name = 'report_jobpart';

.timer off
