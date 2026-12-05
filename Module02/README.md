# Module 02 — Data Contracts & Reading Legacy Schemas

[← Back to Portfolio Overview](../README.md) | [Next: Module 03 →](../Module03/README.md)

## 🎯 Learning Goals & Proof Links

By completing this module, I explored conceptual database design, legacy schema auditing, data integrity, and code-first data contracts.

### Reflection

Reflect on ER modeling, integrity defects, data contracts and database design improvements.

**Proof:** [Module 02 Reflection](./Reflections/ref02.md)

### 1. Reconstruct an ER model from a legacy database schema

Understand entities, attributes, primary keys, foreign keys, relationships, and cardinalities.

**Proof Links:**
- [ER Diagram and Database Design](./er-diagram.md)
- [ER Diagram Image](./image.png)
- [Mermaid ER Diagram Lab](./mermaid-lab.md)

### 2. Identify integrity defects using SQL queries

Investigate orphan records, duplicate natural keys, incorrect data types, invalid dates, and normalization problems.

**Proof Links:**
- [Integrity Audit](./integrity-audit.md)
- [SQL Roundtrip Script](./roundtrip.sql)
- [Task 3 Results](./task3-results.md)

### 3. Understand natural keys, surrogate keys, and relational constraints

Explore how primary keys, unique constraints, foreign keys, and composite keys protect data consistency.

**Proof Links:**
- [Data Contract Implementation](./contract.py)
- [ER Diagram](./er-diagram.md)
- [SQL Roundtrip Database](./roundtrip.db)

### 4. Implement a code-first data contract with Pydantic and SQLAlchemy

Translate database design into executable application validation and database constraints.

**Proof Links:**
- [Pydantic and SQLAlchemy Contract](./contract.py)
- [Task 3 Results](./task3-results.md)
- [SQL Roundtrip Script](./roundtrip.sql)

### 5. Model inheritance and evaluate alternative schema designs

Compare single-table inheritance with separate subtype tables and understand the trade-offs.

**Proof Links:**
- [Task 4 — Inheritance Models](./task4-inheritance.md)
- [Mermaid ER Diagram Lab](./mermaid-lab.md)

---

## 📦 Artifacts & Stretchers

### Core Documentation

- [ER Diagram](./er-diagram.md)
- [Integrity Audit](./integrity-audit.md)
- [Mermaid Lab](./mermaid-lab.md)

### Core Scripts & Database

- [contract.py — Pydantic and SQLAlchemy](./contract.py)
- [roundtrip.sql — SQL Script](./roundtrip.sql)
- [roundtrip.db — SQLite Database](./roundtrip.db)

### Task Results

- [Task 3 Results](./task3-results.md)
- [Task 4 — Inheritance](./task4-inheritance.md)
- [Task 5 Results](./task5-results.md)

---

## 💡 Key Takeaways

- An ER diagram helps reconstruct the meaning and structure of an undocumented database.
- Primary keys and foreign keys are essential for reliable relationships between tables.
- Comma-separated values in a single column make many-to-many relationships difficult to query and maintain.
- Data types and constraints should be enforced by the database rather than relying only on application code.
- Pydantic and SQLAlchemy provide a practical way to translate conceptual database design into executable contracts.
- Inheritance requires deliberate schema design to balance clarity, integrity, and flexibility.

---

## 🔗 Related Modules

- [Module 01 — Introduction](../Module01/README.md)
- [Module 03 — LLM-Assisted SQL and Query Profiling](../Module03/README.md)
- [Module 04](../Module04/README.md)
- [Module 05 — Normalization vs. Denormalization](../Module05/README.md)
- [Module 06a — Analytical Engine](../Module06a/README.md)
- [Module 06b — Polyglot Persistence & the Decision](../Module06b/README.md)