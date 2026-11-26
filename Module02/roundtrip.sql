PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS job_part;
DROP TABLE IF EXISTS maint_job;
DROP TABLE IF EXISTS part;
DROP TABLE IF EXISTS machine;

CREATE TABLE machine (
    machine_id INTEGER PRIMARY KEY,
    serial_no VARCHAR NOT NULL UNIQUE,
    site VARCHAR NOT NULL,
    installed DATE NOT NULL
);

CREATE TABLE part (
    part_no VARCHAR PRIMARY KEY,
    description VARCHAR NOT NULL,
    unit_price NUMERIC(9, 2) NOT NULL
);

CREATE TABLE maint_job (
    job_id INTEGER PRIMARY KEY,
    machine_id INTEGER NOT NULL,
    technician VARCHAR NOT NULL,
    done_on DATE NOT NULL,
    FOREIGN KEY (machine_id)
        REFERENCES machine(machine_id)
);

CREATE TABLE job_part (
    job_id INTEGER NOT NULL,
    part_no VARCHAR NOT NULL,
    PRIMARY KEY (job_id, part_no),
    FOREIGN KEY (job_id)
        REFERENCES maint_job(job_id),
    FOREIGN KEY (part_no)
        REFERENCES part(part_no)
);