# Module 02 - Task 3: Data Contract

## SQLAlchemy DDL Output

The SQLAlchemy schema successfully generates four tables:

- MACHINE
- PART
- MAINT_JOB
- JOB_PART

## Design Decisions

1. MACHINE uses machine_id as its primary key.
2. serial_no has a UNIQUE constraint.
3. PART uses part_no as its primary key.
4. unit_price uses NUMERIC(9, 2).
5. MAINT_JOB references MACHINE through machine_id.
6. JOB_PART resolves the many-to-many relationship using a composite primary key (job_id, part_no).
7. Foreign keys enforce referential integrity.

## Pydantic Validation

- Machine data requires a positive machine_id.
- Serial numbers must start with SN-.
- Installation and maintenance dates use the date type.
- Maintenance jobs store part numbers as a list.

## Result

The redesigned schema separates entities, enforces key constraints, and avoids comma-separated part numbers.

## Constraint Design: Application vs Database

Pydantic validates application input:
- machine_id must be greater than or equal to 1.
- serial_no must start with "SN-".
- installed and done_on must be valid dates.

The database enforces structural integrity:
- Primary keys identify each record.
- serial_no must be unique.
- Foreign keys connect maintenance jobs and parts.
- unit_price uses NUMERIC(9, 2).

Application validation gives users clear feedback before data is saved. Database constraints protect data integrity even when records are inserted by another application or directly through SQL.