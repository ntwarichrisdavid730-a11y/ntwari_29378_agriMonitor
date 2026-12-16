-- Student Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda


-- 1. Set the container to CDB$ROOT
ALTER SESSION SET CONTAINER = CDB$ROOT;

-- 2. Check the current CDB archive log mode
SELECT name, log_mode, open_mode
FROM v$database;

-- 3. Explain why ARCHIVELOG is a CDB-level setting
/*
ARCHIVELOG mode is configured at the Container Database (CDB) level.
All Pluggable Databases (PDBs) share the CDB redo log infrastructure.
Therefore, ARCHIVELOG cannot be enabled independently for a single PDB.
Enabling ARCHIVELOG affects the entire CDB and all its PDBs.
*/

-- 4. Configure the archive log destination
--    Performed on this local Oracle installation.
ALTER SYSTEM SET log_archive_dest_1 =
'LOCATION=C:\APP\ORADATA\ORCL\ARCHIVELOG'
SCOPE=BOTH;

-- Verify the archive log destination

SELECT name, value
FROM v$parameter
WHERE name = 'log_archive_dest_1';

-- 5. Enable ARCHIVELOG mode
--    These commands were executed separately in SQL*Plus
--    while connected as SYSDBA.


-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;


-- 6. Verify the final CDB archive log mode
SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS container_name,
       name,
       log_mode,
       open_mode
FROM v$database;
