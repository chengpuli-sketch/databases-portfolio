
PRAGMA foreign_keys = ON;

-- Remove old tables and triggers if they exist
DROP TRIGGER IF EXISTS trg_vib_alarm;
DROP TRIGGER IF EXISTS trg_reading_audit;

DROP TABLE IF EXISTS audit;
DROP TABLE IF EXISTS alarm;

-- Create alarm table
CREATE TABLE alarm (
    alarm_id INTEGER PRIMARY KEY,
    sensor_id INTEGER NOT NULL REFERENCES sensor(sensor_id),
    ts TEXT NOT NULL,
    value REAL NOT NULL,
    reason TEXT NOT NULL
) STRICT;

-- Create audit table
CREATE TABLE audit (
    audit_id INTEGER PRIMARY KEY,
    reading_id INTEGER NOT NULL,
    old_value REAL,
    new_value REAL,
    changed_at TEXT NOT NULL DEFAULT (datetime('now'))
) STRICT;

-- Trigger 1: create an alarm for high vibration readings
CREATE TRIGGER trg_vib_alarm
AFTER INSERT ON reading
FOR EACH ROW
WHEN NEW.value > 2.0
AND (
    SELECT metric
    FROM sensor
    WHERE sensor_id = NEW.sensor_id
) = 'vib_rms'
BEGIN
    INSERT INTO alarm(sensor_id, ts, value, reason)
    VALUES (
        NEW.sensor_id,
        NEW.ts,
        NEW.value,
        'vibration over 2.0 mm/s'
    );
END;

-- Trigger 2: record changes to reading values
CREATE TRIGGER trg_reading_audit
AFTER UPDATE OF value ON reading
FOR EACH ROW
BEGIN
    INSERT INTO audit(reading_id, old_value, new_value)
    VALUES (NEW.reading_id, OLD.value, NEW.value);
END;

-- Insert a high vibration reading
INSERT INTO reading(sensor_id, ts, value, interval_s)
VALUES (2, '2026-03-01 11:00:00', 2.7, 1);

-- Update the reading value
UPDATE reading
SET value = 1.4
WHERE sensor_id = 2
AND ts = '2026-03-01 11:00:00';

-- Check alarm records
SELECT * FROM alarm;

-- Check audit records
SELECT * FROM audit;
