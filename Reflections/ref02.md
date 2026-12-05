# Module 02 Reflection

## What I learned

I learned how to reconstruct an ER model by identifying entities, attributes, primary keys, foreign keys and relationships. I also learned how integrity constraints help maintain reliable database records. Using Pydantic and SQLAlchemy helped me understand how database structures can be represented as code-first data contracts.

## What surprised me

I was surprised by how easily data quality problems can occur in a legacy database. For example, orphan records, duplicate part numbers, incorrect data types and invalid dates can cause queries to return misleading results. I also learned that storing multiple part numbers in one comma-separated field makes relationships and joins difficult to manage.

## What I would improve

I would improve the audit by testing more edge cases and adding clearer validation rules for dates, prices and foreign-key relationships. I would also make the ER diagrams and database schema easier to compare so that structural problems can be identified earlier.

## My design takeaway

A reliable database needs more than tables and columns. It needs clear relationships, appropriate keys, integrity constraints and validation rules. A code-first data contract can help make these requirements explicit and consistent.
