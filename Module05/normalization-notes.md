# Module 5 – Normalization Notes

## Round 1 – See it: Functional Dependencies

### 1. Functional Dependencies (FDs)

The starting relation contains:

- job_id
- machine_id
- site
- technician
- part_no
- part_price

The functional dependencies are:

| Functional Dependency | Meaning | Classification |
|---|---|---|
| job_id → technician | Each job has one technician | Domain assumption |
| machine_id → site | Each machine belongs to one site | Domain assumption |
| part_no → part_price | Each part number has one price | Domain assumption |

These dependencies are assumptions about the business domain. The five sample rows alone cannot prove that they always hold.

### 2. Candidate Key

The candidate key is:

(job_id, part_no)

A job can use multiple parts, and a part can be used by multiple jobs.

Together, job_id and part_no identify one job-part record.

### 3. First ER Sketch – Flat Relation

The original flat relation stores job, machine, site, technician and part information together.

```mermaid
erDiagram
    FLAT_JOB_PART {
        int job_id
        string machine_id
        string site
        string technician
        string part_no
        decimal part_price
    }
```

### 4. Second ER Sketch – Normalized Design

The proposed normalized design separates machine, job, part and job_part.

```mermaid
erDiagram
    MACHINE ||--o{ JOB : assigned_to
    JOB ||--o{ JOB_PART : contains
    PART ||--o{ JOB_PART : included_in

    MACHINE {
        string machine_id PK
        string site
    }

    JOB {
        int job_id PK
        string machine_id FK
        string technician
    }

    PART {
        string part_no PK
        decimal part_price
    }

    JOB_PART {
        int job_id PK, FK
        string part_no PK, FK
    }
```

### 5. Comparison

In the flat relation, machine site and part price are repeated across multiple rows.

In the normalized design:

- Machine site is stored once in MACHINE.
- Part price is stored once in PART.
- JOB_PART connects jobs and parts.
- Changes to a machine's site or a part's price can be made in one place.

The dependency arrows for machine_id → site and part_no → part_price are moved into their own tables.

### Round 1 Conclusion

Normalization separates facts according to their functional dependencies. This reduces duplicated data and helps prevent update, insert and delete anomalies.
