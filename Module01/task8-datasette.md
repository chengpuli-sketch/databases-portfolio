# Task 8 - Publish Data with Datasette

## Goal

Browse the telemetry database locally using Datasette and export filtered data as CSV.

## Steps Completed

- Started Datasette with the local telemetry database.
- Opened the `readings` table in the browser.
- Filtered readings to machine `cnc-02`.
- Exported the filtered results to `Module01/cnc-02-readings.csv`.

## Verification

The exported CSV file was checked using Python.

- The file exists at `Module01/cnc-02-readings.csv`.
- The CSV contains the columns `rowid`, `ts`, `machine`, `temp_c`, `vib_rms`, and `spindle_load`.
- The file contains 100 data rows.
- All exported rows belong to machine `cnc-02`.

## Data Safety

The SQLite database file remains local and should not be committed to Git.

## Conclusion

Datasette made it possible to browse the local telemetry database, filter records by machine, and export the results as CSV. The exported file was verified to contain 100 rows, all belonging to `cnc-02`.
