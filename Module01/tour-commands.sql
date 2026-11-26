
.help
CREATE TABLE reading(machine TEXT, vib REAL);
INSERT INTO reading VALUES ('cnc-01', 1.2), ('cnc-02', 2.4), ('cnc-01', 0.9);
.tables
.schema reading
.mode column
.headers on
.timer on
SELECT machine, max(vib) AS peak FROM reading GROUP BY machine;
.quit

