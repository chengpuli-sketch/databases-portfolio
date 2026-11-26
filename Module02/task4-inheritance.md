# Module 02 - Task 4: Model Inheritance

## Scenario

The factory has two machine subtypes:

- CNC mills, which have spindle speed and spindle count.
- Injection molders, which have clamping force and shot volume.

The two subtypes share common machine attributes such as machine_id, serial_no, site, and installed.

## Option 1: Single Table with a Discriminator

All machines are stored in one table. The `machine_type` column identifies the subtype.

```sql
CREATE TABLE machine (
    machine_id INTEGER PRIMARY KEY,
    serial_no TEXT NOT NULL UNIQUE,
    site TEXT NOT NULL,
    installed DATE NOT NULL,
    machine_type TEXT NOT NULL
        CHECK (machine_type IN ('CNC', 'INJECTION')),
    spindle_count INTEGER,
    max_rpm INTEGER,
    clamping_force_tons REAL,
    shot_volume_cm3 REAL,
    CHECK (
        (machine_type = 'CNC'
         AND spindle_count IS NOT NULL
         AND max_rpm IS NOT NULL
         AND clamping_force_tons IS NULL
         AND shot_volume_cm3 IS NULL)
        OR
        (machine_type = 'INJECTION'
         AND clamping_force_tons IS NOT NULL
         AND shot_volume_cm3 IS NOT NULL
         AND spindle_count IS NULL
         AND max_rpm IS NULL)
    )
);
```

This design uses one table and a discriminator column. The CHECK constraint ensures that each machine has attributes for exactly one subtype.

## Option 2: Separate Subtype Tables

Common attributes are stored in the `machine` table. Each subtype has its own table.

```sql
CREATE TABLE machine (
    machine_id INTEGER PRIMARY KEY,
    serial_no TEXT NOT NULL UNIQUE,
    site TEXT NOT NULL,
    installed DATE NOT NULL
);

CREATE TABLE cnc_mill (
    machine_id INTEGER PRIMARY KEY
        REFERENCES machine(machine_id),
    spindle_count INTEGER NOT NULL,
    max_rpm INTEGER NOT NULL
);

CREATE TABLE injection_molder (
    machine_id INTEGER PRIMARY KEY
        REFERENCES machine(machine_id),
    clamping_force_tons REAL NOT NULL,
    shot_volume_cm3 REAL NOT NULL
);
```

This design separates subtype-specific attributes into different tables. Additional triggers or application validation would be needed to guarantee that a machine cannot belong to both subtype tables.

## Decision

I would choose the separate subtype tables because each machine type has different attributes. This design avoids many NULL values and keeps subtype-specific data clearly separated. I would add validation to enforce the disjointness rule.