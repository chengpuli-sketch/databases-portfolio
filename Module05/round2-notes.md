# Module 5 – Round 2: Break It

## 1. Update Anomaly

The machine `cnc-01` appeared in three rows in the flat table. When its site changed from Gütersloh to Bielefeld, all three rows had to be updated.

This creates a risk of inconsistent data. If one row is missed, the same machine could appear to belong to two different sites.

## 2. Insert Anomaly

The flat table stores part information only together with a job. Therefore, a new part cannot be inserted naturally unless a job is also provided.

This may force the database to store false or incomplete information.

## 3. Delete Anomaly

Part `P-0002` was only associated with job 1. After deleting that job-part row, the database no longer contained any record of `P-0002` or its price of 7.00.

This demonstrates a delete anomaly: deleting one relationship also removes an independent piece of information.

## Conclusion

The flat table contains redundant data and is vulnerable to update, insert and delete anomalies. A normalized design separates machines, jobs and parts so that each fact is stored in one appropriate place.