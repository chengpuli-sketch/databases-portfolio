PRAGMA foreign_keys = ON;

-- Create a unique index to prevent duplicate readings
-- for the same sensor and timestamp
CREATE UNIQUE INDEX IF NOT EXISTS ux_reading_sensor_ts
ON reading(sensor_id, ts);

-- Insert a reading, or update its value if it already exists
INSERT INTO reading (sensor_id, ts, value, interval_s)
VALUES (1, '2026-03-01 08:00:00', 41.7, 1)
ON CONFLICT(sensor_id, ts)
DO UPDATE SET value = excluded.value;

-- Check the result
SELECT sensor_id, ts, value, interval_s, energy_j
FROM reading
WHERE sensor_id = 1;