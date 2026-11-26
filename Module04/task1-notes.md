# Module 4 – Task 1: Data Integrity Constraints

## Objective

Test how SQLite enforces data integrity using CHECK, STRICT, FOREIGN KEY, UNIQUE, and generated columns.

## Successful Inserts

Two sensors were inserted successfully:

- Sensor 1: cnc-01, temp_c, degC
- Sensor 2: cnc-01, vib_rms, mm/s

One valid reading was inserted with a value of 41.5.

## Constraint Tests

| Constraint | Test | Result |
|---|---|---|
| CHECK | Insert value 9000 | Rejected |
| STRICT | Insert text 'hot' into REAL column | Rejected |
| FOREIGN KEY | Insert non-existent sensor_id 99 | Rejected |
| UNIQUE | Insert duplicate machine_id and metric | Rejected |

## Error Messages

- CHECK: `CHECK constraint failed: value >= -273.15 AND value <= 5000`
- STRICT: `cannot store TEXT value in REAL column reading.value`
- FOREIGN KEY: `FOREIGN KEY constraint failed`
- UNIQUE: `UNIQUE constraint failed: sensor.machine_id, sensor.metric`

## Generated Column

The generated column `energy_j` was calculated automatically:

- value = 41.5
- interval_s = 1
- energy_j = 41.5

## Conclusion

SQLite successfully rejected all four invalid inserts. Valid records were stored correctly, and the generated column calculated its value automatically. This demonstrates how database constraints protect data integrity.