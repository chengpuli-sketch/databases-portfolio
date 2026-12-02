# Module 6b — Polyglot Persistence Decision Record

**Project:** Kortmann  
**Decision:** Use different storage engines for different workloads rather than forcing every workload into one database.

| Workload | Engine | Why | Evidence | Cost accepted | What breaks if stale or missing? |
|---|---|---|---|---|---|
| Month-end report over two years | DuckDB + Parquet | Designed for analytical scans and aggregation over large datasets. | Module 6a: dashboard query median was 1510.84 ms in SQLite and 16.69 ms in DuckDB. Monthly query median was 1177.01 ms in SQLite and 57.66 ms in DuckDB. The Parquet file was compressed from 2.40 MB to 1.41 MB using ZSTD. | Data must be refreshed and validated before reports use it. | Reports may show outdated totals or miss recent production data. |
| Sensor/job ingest every 30 seconds; crashes must not lose rows | SQLite | SQLite provides ACID transactions for reliable local writes. A transaction can keep related changes atomic. | Module 1 and Module 4 operational database work; SQLite transactions provide the required reliability. | Multiple writers can contend for the database write lock. | Lost production records would make operational and reporting data incomplete. |
| Vendor metadata with changing fields | SQLite with JSON | JSON allows vendor-specific fields without adding many nullable columns. `json_valid` checks valid JSON, and expression indexes speed up selected paths. | Module 6b `json_bench.py`: the vendor expression index produced `SEARCH device USING INDEX ix_device_vendor`; the `->>` expression produced `SCAN device`. | JSON values do not have the same column-level typing and convenient relational joins as normal columns. Index expressions must match the query expression. | Missing or invalid metadata can make vendor details and device information incomplete. |
| Dashboard session state; one-key lookups | SQLite key-value table | SQLite supports key-based lookup and can also query across sessions. | Module 6b benchmark: shelve set 7.004 s and get 0.112 s; SQLite set 0.029 s and get 0.506 s for 20,000 records. | SQLite reads were slower than shelve in this test. | Missing or stale sessions can lose dashboard filters and user state. |
| Optional concurrent users on a network | Shared PostgreSQL server | A central server supports multiple clients and coordinates concurrent access. | Module 6b Task 1: use the shared PostgreSQL `machine` table and observe concurrent updates and server availability. | Network dependency, credentials, server administration and a server outage risk. | Users cannot access shared data while the server is unavailable. |

## Final decision

If Kortmann could use only one engine, I would choose SQLite because it supports reliable operational transactions, structured data, JSON and key-value access in one local database. The first workload to suffer would be large analytical reporting, because SQLite was much slower than DuckDB in our Module 6a benchmarks.

## Data ownership and refresh

Operational data should remain in SQLite or PostgreSQL. Analytical Parquet files are derived data and should be refreshed from the operational source. After each refresh, validate the row count and total part price before replacing the previous file. Keep the previous valid file if validation fails.

## ACID, BASE and CAP

ACID describes transaction guarantees: atomicity, consistency, isolation and durability. A bank transfer is an example where both sides must succeed together. BASE describes basically available, soft state and eventual consistency, which can suit systems such as social feeds. CAP describes the trade-off between consistency and availability when a network partition occurs; partition tolerance is unavoidable in a distributed system. SQLite provides ACID transactions on one machine because it does not distribute the database across a network.

## Defense notes

- **Which row lacks a measurement?** The sensor/job ingest workload and the shared PostgreSQL concurrency workload still need direct measurements.
- **Where is data duplicated?** Parquet reporting data is derived from operational data. The operational database remains the source of truth.
- **Who updates duplicated data?** The scheduled refresh process creates and validates the analytical files.
- **What happens when two users write at the same time?** The database must coordinate conflicting writes. A server database can serialize conflicting updates, but application logic must still avoid unsafe read-modify-write patterns.
- **Why not spreadsheets?** Databases provide transactions, constraints, indexes and controlled concurrent access that spreadsheets do not provide in the same way.
