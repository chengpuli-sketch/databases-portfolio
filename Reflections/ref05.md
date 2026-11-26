# Module 5 Reflection

## What I learned
I learned how functional dependencies help identify a suitable database structure. I also saw how normalization reduces duplicated data and prevents update, insert, and delete anomalies.

## What surprised me
I was surprised that the denormalized report table required 4,000 rows to be updated when changing one machine's site, while the normalized design required only one row.

## What I would improve
I would improve the benchmark by running each query several times under the same conditions and comparing median execution times. I would also test how different indexes affect query performance.

## My design takeaway
Normalization is a good choice for reliable data storage, while denormalization can be useful for read-heavy reporting when its extra storage and update costs are acceptable.