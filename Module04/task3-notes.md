# Module 4 – Task 3: Triggers and Audit Logging

## Objective

Use SQLite triggers to automatically detect high vibration readings and record changes to sensor readings.

## Alarm Table

Created an `alarm` table to store vibration alarms.

## Trigger 1: Vibration Alarm

Created `trg_vib_alarm`.

Condition:
- The inserted reading belongs to a `vib_rms` sensor.
- The reading value is greater than 2.0.

Test:
- Inserted a vibration reading of 2.7 mm/s.
- SQLite automatically inserted an alarm record.

Result:
- Sensor ID: 2
- Value: 2.7
- Reason: vibration over 2.0 mm/s

## Trigger 2: Audit Logging

Created `trg_reading_audit`.

The trigger records changes to the `value` column.

Test:
- Old value: 2.7
- New value: 1.4
- Reading ID: 6

The audit table automatically stored the old and new values.

## Conclusion

Both triggers worked successfully. SQLite automatically created an alarm when vibration exceeded the threshold and recorded changes to reading values. This demonstrates how triggers can enforce business rules and provide an audit trail at database level.