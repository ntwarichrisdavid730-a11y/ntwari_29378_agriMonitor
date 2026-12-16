-- Student Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda


-- 1. Confirm the current PDB
SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS container_name
FROM dual;

-- 2. Create the data tablespace
CREATE TABLESPACE agrimon_data
DATAFILE 'C:\APP\ORADATA\ORCL\MON_29378_NTWARI_AGRIMON_DB\agrimon_data01.dbf'
SIZE 100M
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- 3. Create the index tablespace
CREATE TABLESPACE agrimon_idx
DATAFILE 'C:\APP\ORADATA\ORCL\MON_29378_NTWARI_AGRIMON_DB\agrimon_idx01.dbf'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- 4. Create the temporary tablespace
CREATE TEMPORARY TABLESPACE agrimon_temp
TEMPFILE 'C:\APP\ORADATA\ORCL\MON_29378_NTWARI_AGRIMON_DB\agrimon_temp01.dbf'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- 5. Set the default permanent tablespace
ALTER DATABASE DEFAULT TABLESPACE agrimon_data;

-- 6. Set the default temporary tablespace
ALTER DATABASE DEFAULT TEMPORARY TABLESPACE agrimon_temp;

-- 7. Grant unlimited quota on data tablespace
ALTER USER ntwari_admin QUOTA UNLIMITED ON agrimon_data;

-- 8. Grant unlimited quota on index tablespace
ALTER USER ntwari_admin QUOTA UNLIMITED ON agrimon_idx;

-- ============================================================
-- VERIFICATION QUERIES
-- ============================================================

-- 9. Verify default and temporary tablespaces
SELECT username, default_tablespace, temporary_tablespace
FROM dba_users
WHERE username = 'NTWARI_ADMIN';

-- 10. Verify all three tablespaces
SELECT tablespace_name, contents, status
FROM dba_tablespaces
WHERE tablespace_name IN (
    'AGRIMON_DATA',
    'AGRIMON_IDX',
    'AGRIMON_TEMP'
)
ORDER BY tablespace_name;

-- 11. Verify unlimited quotas
SELECT username, tablespace_name, max_bytes
FROM dba_ts_quotas
WHERE username = 'NTWARI_ADMIN'
AND tablespace_name IN ('AGRIMON_DATA', 'AGRIMON_IDX')
ORDER BY tablespace_name;

-- 12. Verify data and index tablespace sizes
SELECT tablespace_name,
       file_name,
       ROUND(bytes / 1024 / 1024) AS size_mb,
       autoextensible,
       ROUND(increment_by *
       (SELECT value FROM v$parameter
        WHERE name = 'db_block_size') / 1024 / 1024) AS next_mb,
       ROUND(maxbytes / 1024 / 1024) AS max_size_mb
FROM dba_data_files
WHERE tablespace_name IN ('AGRIMON_DATA', 'AGRIMON_IDX')
ORDER BY tablespace_name;

-- 13. Verify temporary tablespace size
SELECT tablespace_name,
       file_name,
       ROUND(bytes / 1024 / 1024) AS size_mb,
       autoextensible,
       ROUND(increment_by *
       (SELECT value FROM v$parameter
        WHERE name = 'db_block_size') / 1024 / 1024) AS next_mb,
       ROUND(maxbytes / 1024 / 1024) AS max_size_mb
FROM dba_temp_files
WHERE tablespace_name = 'AGRIMON_TEMP';
