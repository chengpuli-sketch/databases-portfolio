PRAGMA foreign_keys = ON;

-- 1. Insert valid sensors
INSERT INTO sensor
VALUES
    (1, 'cnc-01', 'temp_c', 'degC'),
    (2, 'cnc-01', 'vib_rms', 'mm/s');

-- 2. Insert a valid reading
INSERT INTO reading (sensor_id, ts, value, interval_s)
VALUES (1, '2026-03-01 08:00:00', 41.5, 1);

-- 3. Test CHECK constraint: value cannot exceed 5000
INSERT INTO reading (sensor_id, ts, value, interval_s)
VALUES (1, '2026-03-01 08:00:01', 9000, 1);

-- 4. Test STRICT typing: text cannot be inserted into REAL
INSERT INTO reading (sensor_id, ts, value, interval_s)
VALUES (1, '2026-03-01 08:00:02', 'hot', 1);

-- 5. Test FOREIGN KEY: sensor_id 99 does not exist
INSERT INTO reading (sensor_id, ts, value, interval_s)
VALUES (99, '2026-03-01 08:00:03', 40, 1);

-- 6. Test UNIQUE constraint: duplicate machine_id + metric
INSERT INTO sensor
VALUES (3, 'cnc-01', 'temp_c', 'degC');

-- 7. Check successful records and generated column
SELECT reading_id, sensor_id, ts, value, interval_s, energy_j
FROM reading;

SELECT * FROM sensor;