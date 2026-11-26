
-- Module 04 - Task 5
-- Compare BEFORE INSERT and AFTER INSERT triggers.

-- Create a separate table for trigger timing experiments.
DROP TABLE IF EXISTS trigger_test;
DROP TABLE IF EXISTS trigger_log;

CREATE TABLE trigger_test (
    id INTEGER PRIMARY KEY,
    value REAL NOT NULL
);

CREATE TABLE trigger_log (
    event TEXT NOT NULL,
    new_value REAL NOT NULL
);

-- BEFORE INSERT trigger
CREATE TRIGGER trg_test_before
BEFORE INSERT ON trigger_test
FOR EACH ROW
BEGIN
    INSERT INTO trigger_log (event, new_value)
    VALUES ('BEFORE INSERT', NEW.value);
END;

-- AFTER INSERT trigger
CREATE TRIGGER trg_test_after
AFTER INSERT ON trigger_test
FOR EACH ROW
BEGIN
    INSERT INTO trigger_log (event, new_value)
    VALUES ('AFTER INSERT', NEW.value);
END;

-- Insert one test record.
INSERT INTO trigger_test (id, value)
VALUES (1, 25.5);

-- Observe the inserted row.
SELECT * FROM trigger_test;

-- Observe the trigger execution log.
SELECT * FROM trigger_log;


-- INSTEAD OF INSERT trigger on a view.

DROP VIEW IF EXISTS trigger_test_view;

CREATE VIEW trigger_test_view AS
SELECT id, value
FROM trigger_test;

CREATE TRIGGER trg_test_instead
INSTEAD OF INSERT ON trigger_test_view
FOR EACH ROW
BEGIN
    INSERT INTO trigger_test (id, value)
    VALUES (NEW.id, NEW.value * 2);
END;

-- Insert through the view.
INSERT INTO trigger_test_view (id, value)
VALUES (2, 10.0);

-- Check the underlying table.
SELECT * FROM trigger_test ORDER BY id;
