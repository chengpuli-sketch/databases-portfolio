# Task 5 – SQLite Trigger Timing

## Objective

Compare the behaviour of BEFORE INSERT, AFTER INSERT and INSTEAD OF INSERT triggers in SQLite.

## 1. BEFORE INSERT and AFTER INSERT

I created two triggers on the `trigger_test` table.

Both triggers recorded the inserted value of 25.5 in the `trigger_log` table.

The results showed:

- BEFORE INSERT executes before the new row is inserted.
- AFTER INSERT executes after the new row has been inserted.

Both triggers received the same NEW.value of 25.5.

## 2. INSTEAD OF INSERT

I created a view called `trigger_test_view` and an INSTEAD OF INSERT trigger.

The trigger multiplied the incoming value by 2 before inserting it into the underlying table.

Test:

- Inserted value through the view: 10.0
- Stored value in the underlying table: 20.0

This demonstrates that INSTEAD OF triggers can implement custom behaviour for operations on views.

## 3. Why AFTER INSERT is the right default for the alarm trigger

The vibration alarm trigger in Task 3 uses AFTER INSERT.

This is a suitable choice because the alarm should be generated after a reading has been successfully inserted.

It keeps the alarm logic separate from the original insert operation and avoids creating an alarm for a reading that fails its insertion constraints.

BEFORE INSERT would be more appropriate when validating or modifying incoming data before insertion.

INSTEAD OF is designed for views rather than ordinary tables, so it is not appropriate for the original reading table alarm trigger.

## Conclusion

The experiment demonstrated that SQLite supports different trigger timings for different purposes:

- BEFORE: perform actions before an insert.
- AFTER: perform actions after an insert.
- INSTEAD OF: replace an operation on a view with custom logic.

AFTER INSERT remains the appropriate default for the vibration alarm use case.
