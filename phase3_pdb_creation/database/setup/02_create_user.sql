-- Student Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda


ALTER SESSION SET CONTAINER = mon_29378_ntwari_agrimon_db;

SELECT
    SYS_CONTEXT('USERENV', 'CON_NAME') AS container_name,
    USER AS connected_user
FROM dual;

GRANT DBA TO ntwari_admin;

-- Verify the DBA role assignment
SELECT grantee, granted_role
FROM dba_role_privs
WHERE grantee = 'NTWARI_ADMIN'
AND granted_role = 'DBA';