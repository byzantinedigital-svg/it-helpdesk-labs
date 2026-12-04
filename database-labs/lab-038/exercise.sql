-- PostgreSQL only. Run in a disposable database as an authorized administrator.
BEGIN;
CREATE ROLE lab_readonly NOLOGIN;
CREATE SCHEMA dba_practice;
CREATE TABLE dba_practice.tickets(id integer PRIMARY KEY);
GRANT USAGE ON SCHEMA dba_practice TO lab_readonly;
GRANT SELECT ON dba_practice.tickets TO lab_readonly;
SELECT has_table_privilege('lab_readonly','dba_practice.tickets','SELECT'), has_table_privilege('lab_readonly','dba_practice.tickets','INSERT');
ROLLBACK;
