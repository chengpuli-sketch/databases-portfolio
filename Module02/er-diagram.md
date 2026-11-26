
# Module 02 - Entity Relationship Diagram

## Redesigned Database Schema

```mermaid
erDiagram
    MACHINE ||--o{ MAINT_JOB : has
    TECHNICIAN ||--o{ MAINT_JOB : performs
    MAINT_JOB ||--o{ JOB_PART : contains
    PART ||--o{ JOB_PART : included_in

    MACHINE {
        string machine_name PK
        string serial_no UK
        string site
        date installed
    }

    TECHNICIAN {
        int technician_id PK
        string technician_name
    }

    MAINT_JOB {
        int job_id PK
        string machine_name FK
        int technician_id FK
        date done_on
    }

    PART {
        string part_no PK
        string description
        real unit_price
    }

    JOB_PART {
        int job_id PK, FK
        string part_no PK, FK
    }
```

## Relationships

1. One machine can have many maintenance jobs.
2. One technician can perform many maintenance jobs.
3. One maintenance job can use many parts.
4. One part can be used in many maintenance jobs.
5. JOB_PART resolves the many-to-many relationship between MAINT_JOB and PART.

## Integrity Rules

- Every entity has a primary key.
- Foreign keys enforce valid relationships.
- Part numbers must be unique.
- Prices use a numeric data type.
- Installation and maintenance dates must be valid.
- JOB_PART uses a composite primary key (job_id, part_no).

## Normalization
The JOB_PART junction table resolves the many-to-many relationship between MAINT_JOB and PART. Each part is stored separately instead of using comma-separated values in the parts_used column. This reduces data duplication and improves data consistency.