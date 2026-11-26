Module 02 - Task 5: Mermaid Lab

Part 1: Three ER Diagram Examples

Example 1: Clear and Well-Designed ER Diagram

A good ER diagram uses clear entity names, identifies primary and foreign keys, and shows understandable cardinalities.

erDiagram
    CUSTOMER ||--o{ ORDER : places
    ORDER ||--|{ ORDER_ITEM : contains
    PRODUCT ||--o{ ORDER_ITEM : appears_in

Analysis: This diagram uses meaningful entity names and clear one-to-many relationships. ORDER_ITEM resolves the many-to-many relationship between ORDER and PRODUCT.

Example 2: Unusual ER Diagram

An unusual design may use a generic entity name such as DATA for unrelated information.

erDiagram
    CUSTOMER ||--o{ DATA : creates
    PRODUCT ||--o{ DATA : describes
    EMPLOYEE ||--o{ DATA : updates

Analysis: The generic DATA entity makes the model difficult to understand because its meaning and purpose are unclear.

Example 3: Misleading ER Diagram

A conceptual diagram may show a many-to-many relationship without an associative entity.

erDiagram
    STUDENT }o--o{ COURSE : attends

Analysis: A relational database normally needs a junction table such as ENROLLMENT to implement this relationship. The diagram does not show details such as enrollment_date or grade.

Conclusion

Good ER diagrams use meaningful names, clear cardinalities, and appropriate junction tables. Ambiguous entities and missing relationship details make implementation more difficult.

Part 2: Schema to Diagram

Prompt used

I provided the four CREATE TABLE definitions from my SQLAlchemy contract and asked an AI assistant to generate a Mermaid ER diagram showing entities, primary keys, foreign keys, and cardinalities.

AI-generated Mermaid ER diagram

erDiagram
    MACHINE ||--o{ MAINT_JOB : has
    MAINT_JOB ||--o{ JOB_PART : contains
    PART ||--o{ JOB_PART : appears_in

    MACHINE {
        int machine_id PK
        string serial_no UK
        string site
        date installed
    }

    MAINT_JOB {
        int job_id PK
        int machine_id FK
        string technician
        date done_on
    }

    PART {
        string part_no PK
        string description
        decimal unit_price
    }

    JOB_PART {
        int job_id PK, FK
        string part_no PK, FK
    }

Verification

The diagram represents the four tables and their foreign key relationships. JOB_PART is the junction table that resolves the many-to-many relationship between maintenance jobs and parts.

Reverse Conversion: Diagram to SQL

I asked an AI assistant to convert the Mermaid ER diagram back into SQLite-compatible SQL.

The generated SQL created four tables:

machine

part

maint_job

job_part

Comparison and Findings

The generated SQL preserved:

Primary keys for all four tables.

The UNIQUE constraint on machine.serial_no.

The foreign key from maint_job to machine.

The composite primary key in job_part.

Both foreign keys in job_part.

The resulting SQLite schema matches the intended relational structure.

One limitation is that an ER diagram does not always preserve every implementation detail, such as exact SQL data types, CHECK constraints, or naming conventions. These details should be reviewed after conversion rather than assumed to be preserved.

Conclusion

The round-trip conversion reproduced the main table relationships and key constraints. However, generated SQL still needs to be checked against the original schema.

## Part 3: Cardinality and Relationships

### What is Cardinality?

Cardinality describes how many records of one entity can be associated with records of another entity.

Common relationship types include:

- One-to-one (1:1)
- One-to-many (1:N)
- Many-to-many (M:N)

### Why Avoid Arbitrary Ratios Such as 1:4?

A relationship such as 1:4 may describe a specific business rule or observed dataset, but it should not automatically be treated as a permanent database relationship.

For example, a machine may have several maintenance jobs. The number of jobs can change over time. A fixed 1:4 relationship would incorrectly limit the model if the machine later has more than four jobs.

### Example

```mermaid
erDiagram
    MACHINE ||--o{ MAINT_JOB : has
```

One machine can have zero or many maintenance jobs. Each maintenance job belongs to exactly one machine.

### Conclusion

Cardinality should represent actual business rules, not temporary data counts. Flexible relationships such as one-to-many are usually more appropriate when the number of related records can change.

## Part 4: Inheritance in ER Modelling

### Example: Vehicle Inheritance

A vehicle has common attributes such as vehicle_id, manufacturer, and model. Cars and trucks have additional subtype-specific attributes.

```mermaid
erDiagram
    VEHICLE ||--o| CAR : has
    VEHICLE ||--o| TRUCK : has

    VEHICLE {
        int vehicle_id PK
        string manufacturer
        string model
    }

    CAR {
        int vehicle_id PK, FK
        int number_of_doors
    }

    TRUCK {
        int vehicle_id PK, FK
        decimal payload_capacity
    }
```

### Can Inheritance Be Overused?

Yes. Creating separate subtype tables for every small difference can make a database unnecessarily complex.

Inheritance is useful when subtypes have genuinely different attributes or business rules. If the differences are minor, a single table with a type discriminator may be simpler.

### Design Considerations

- Shared attributes belong in the parent entity.
- Subtype-specific attributes belong in subtype entities when they are substantially different.
- Subtype membership rules should be clearly defined.
- Additional constraints may be needed to prevent a vehicle from belonging to incompatible subtypes.

### Conclusion

Inheritance should be used when it reflects meaningful differences in the business domain. It should not be introduced simply because two entities have slightly different attributes.

## Part 5: Diagram to Share with Classmates

### Selected Diagram: Maintenance Jobs and Parts

I would share the maintenance database ER diagram with my classmates.

The most interesting part is the JOB_PART junction table. It resolves the many-to-many relationship between maintenance jobs and parts.

One maintenance job can use several parts, and one part can be used in several maintenance jobs.

This example demonstrates how database normalization and junction tables help create a flexible relational database design.

### Discussion Question

What problems could occur if we stored multiple part numbers in one comma-separated column instead of using a junction table?


