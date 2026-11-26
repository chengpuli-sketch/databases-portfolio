
# Round 5 – Price It

## Rows touched
- Normalized design: 1 machine row.
- Denormalized design: 4,000 report rows.

## Storage
- Normalized tables: 4,071,424 bytes.
- Denormalized report table: 11,091,968 bytes.
- The denormalized report table uses approximately 2.72 times as much storage.

## Update timing
- Normalized update: 0.008452 seconds.
- Denormalized update: 0.025378 seconds.

## Observation
The denormalized design makes reporting convenient, but duplicates machine information across many rows. This increases storage and makes updates more expensive.
