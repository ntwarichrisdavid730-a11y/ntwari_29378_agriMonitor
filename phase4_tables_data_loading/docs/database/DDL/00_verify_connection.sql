/* ============================================================
   Script: 00_verify_connection.sql
   Student ID: 29378
   Group: Monday (Group I)
   Project: AgriMonitor Rwanda
   Purpose: Verify the active Oracle connection and tablespaces
   ============================================================ */

-- 1. Confirm database, PDB, and connected user
SELECT
    SYS_CONTEXT('USERENV', 'DB_NAME')  AS database_name,
    SYS_CONTEXT('USERENV', 'CON_NAME') AS pdb_name,
    SYS_CONTEXT('USERENV', 'SESSION_USER') AS connected_user
FROM dual;

-- 2. Confirm the project tablespaces are visible
SELECT
    tablespace_name,
    status,
    contents
FROM user_tablespaces
ORDER BY tablespace_name;