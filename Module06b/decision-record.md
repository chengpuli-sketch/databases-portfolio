# Module 06b — Polyglot Persistence Decision Record

**Project:** Kortmann Manufacturing Database  
**Module:** 06b — Polyglot Persistence  
**Focus:** Choosing the right database engine for different workloads

## 1. Workload Decision Table

| Workload | Recommended Engine | Why | Evidence | Accepted Cost | What breaks if stale or missing? |
|---|---|---|---|---|---|
| Month-end reports over two years | DuckDB + Parquet | Optimised for analytical queries and large scans | Dashboard query: SQLite 1510.84 ms, DuckDB 16.69 ms. Monthly query: SQLite 1177.01 ms, DuckDB 57.66 ms | Data must be exported and refreshed periodically | Reports may use outdated production data |
| Sensor/job ingestion every 30 seconds | SQLite | Reliable transactions and efficient single-machine writes | SQLite inserted 1,000 rows in 0.96 ms, compared with DuckDB executemany at 212.5 ms | Limited suitability for many simultaneous remote writers | Missing production events can make operational records incomplete |
| Vendor metadata with changing fields | SQLite JSON | Flexible metadata without adding a new relational column for every vendor field | `json_extract()`, `json_each()` and expression index experiment | JSON values need validation and expression indexes must match query expressions | Missing or invalid metadata can affect vendor information and reports |
| Dashboard session state | SQLite | Transactional storage, SQL querying and much faster writes than Shelve in my benchmark | SQLite set: 0.034 s; Shelve set: 7.492 s for 20,000 records | Shelve was faster for reads in my experiment | Missing sessions may interrupt user workflows |
| Concurrent users on a shared database | PostgreSQL | Centralised data and transaction management for multiple clients | Two pgweb sessions successfully updated the same machine record; final observed value was 4 | Requires a running server, network access and credentials | Server or network failure can make the database unavailable to all clients |

## 2. Benchmark Evidence

### DuckDB and Parquet

My Module06a benchmark used 2,000,000 historical rows.

Median query times across five runs:

| Query | SQLite | DuckDB |
|---|---:|---:|
| Dashboard | 1510.84 ms | 16.69 ms |
| Monthly report | 1177.01 ms | 57.66 ms |

DuckDB was approximately 90.5 times faster for the dashboard query and 20.4 times faster for the monthly query.

The original Parquet file was approximately 2.40 MB. ZSTD compression reduced it to 1.41 MB, saving approximately 41.25% of storage.

This supports using DuckDB and Parquet for analytical workloads rather than operational transactions.

### SQLite Concurrency

My local SQLite experiment produced the following result:

- Writer 1 acquired the write lock and updated the record.
- Writer 2 waited approximately 210.7 ms.
- Writer 2 received a `database is locked` error.
- Writer 1 committed successfully.
- Final `parts_produced`: 1.

This demonstrates SQLite write-lock contention when two connections attempt to write concurrently.

### PostgreSQL Concurrency

I connected to the shared PostgreSQL database through pgweb.

Two separate pgweb sessions successfully executed:

```sql
UPDATE machine
SET parts_produced = parts_produced + 1
WHERE machine_id = 1;
```

Both updates succeeded. The final observed `parts_produced` value was 4.

This demonstrated successful concurrent updates through the shared PostgreSQL server. The exact waiting time was not measured.

### JSON Metadata

I tested SQLite JSON functions:

- `json_extract()` retrieved vendor information.
- `->>` retrieved firmware values.
- `json_each()` expanded JSON objects into key-value rows.

The expression index was used with:

```sql
json_extract(meta, '$.vendor')
```

The query plan showed:

`SEARCH device USING INDEX ix_device_vendor (<expr>=?)`

However, using:

```sql
meta ->> 'vendor'
```

produced:

`SCAN device`

This demonstrates that SQLite expression indexes depend on the expression used in the query.

### Key-Value Benchmark

I compared Shelve and SQLite using 20,000 key-value records.

| Operation | Shelve | SQLite |
|---|---:|---:|
| Set | 7.492 s | 0.034 s |
| Get | 0.120 s | 0.566 s |

SQLite was approximately 220.4 times faster for writes, while Shelve was approximately 4.7 times faster for reads in this experiment.

I would choose SQLite for dashboard sessions because it offers transactional reliability, SQL queries across sessions and significantly faster writes in this benchmark.

## 3. Local vs Remote Database Observations

**What became easier?**

A shared PostgreSQL database allows multiple clients to access and update centralised data without exchanging separate database files.

**What became harder?**

Remote database access requires correct credentials, network connectivity and a running server.

**New failure mode:**

If the PostgreSQL server or network connection becomes unavailable, all remote clients may lose database access simultaneously. This is a failure mode that a purely local embedded database does not have in the same form.

## 4. ACID, BASE and CAP

**ACID**

- Atomicity: A transaction succeeds completely or is rolled back.
- Consistency: Database constraints remain valid.
- Isolation: Concurrent transactions do not expose incomplete work.
- Durability: Committed changes survive a crash, subject to the database's durability configuration.

Both SQLite and PostgreSQL support ACID transactions.

**BASE**

- Basically Available
- Soft State
- Eventually Consistent

BASE describes a distributed-system approach that can favour availability and eventual consistency.

**CAP Theorem**

During a network partition, a distributed system must trade off consistency and availability. Partition tolerance is unavoidable in a distributed environment.

SQLite provides ACID transactions on one machine because it does not distribute its database across a network.

## 5. Final Architecture Recommendation

I recommend a polyglot persistence architecture:

1. **SQLite** for operational records, job ingestion, vendor JSON metadata and dashboard sessions.
2. **DuckDB + Parquet** for historical analysis, dashboards and month-end reports.
3. **PostgreSQL** when multiple users or applications need shared centralised database access.

Historical analytical data should be refreshed from operational data on a scheduled basis. Before replacing a Parquet file, the refresh process should validate its row count and total values.

Duplicate data should be controlled through a clear refresh process. SQLite remains the operational source of truth, while Parquet stores analytical copies.

## 6. If Kortmann Could Use Only One Database

If Kortmann could only use one database engine, I would choose **SQLite**.

It supports operational transactions, relational constraints, JSON metadata and dashboard sessions. It also performed well in my local write benchmark.

The first limitation would be large analytical workloads and the need for a shared database across multiple remote users. DuckDB performs much better for analytical scans, while PostgreSQL is more suitable for centralised multi-client access.

**Final decision:** Use the database engine that best matches each workload rather than forcing every workload into one system.