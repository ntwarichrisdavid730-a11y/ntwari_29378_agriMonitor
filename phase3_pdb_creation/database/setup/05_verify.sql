-- Student Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda


ALTER SESSION SET CONTAINER = CDB$ROOT;

SELECT name, open_mode
FROM v$pdbs
WHERE name = 'MON_29378_NTWARI_AGRIMON_DB';

-- 2. Verify administrator default and temporary tablespaces

ALTER SESSION SET CONTAINER = MON_29378_NTWARI_AGRIMON_DB;

SELECT username,
       default_tablespace,
       temporary_tablespace
FROM dba_users
WHERE username = 'NTWARI_ADMIN';

-- 3. Verify permanent tablespace datafiles


SELECT d.tablespace_name,
       ROUND(d.bytes / 1024 / 1024, 2) AS size_mb,
       d.autoextensible,
       ROUND(d.increment_by * t.block_size / 1024 / 1024, 2)
           AS next_mb,
       ROUND(d.maxbytes / 1024 / 1024, 2) AS max_mb
FROM dba_data_files d
JOIN dba_tablespaces t
  ON d.tablespace_name = t.tablespace_name
WHERE d.tablespace_name IN ('AGRIMON_DATA', 'AGRIMON_IDX')
ORDER BY d.tablespace_name;

-- 4. Verify temporary tablespace tempfile

SELECT f.tablespace_name,
       ROUND(f.bytes / 1024 / 1024, 2) AS size_mb,
       f.autoextensible,
       ROUND(f.increment_by * t.block_size / 1024 / 1024, 2)
           AS next_mb,
       ROUND(f.maxbytes / 1024 / 1024, 2) AS max_mb
FROM dba_temp_files f
JOIN dba_tablespaces t
  ON f.tablespace_name = t.tablespace_name
WHERE f.tablespace_name = 'AGRIMON_TEMP';

-- 5. Verify administrator tablespace quotas

SELECT username,
       tablespace_name,
       max_bytes
FROM dba_ts_quotas
WHERE username = 'NTWARI_ADMIN'
  AND tablespace_name IN ('AGRIMON_DATA', 'AGRIMON_IDX')
ORDER BY tablespace_name;

-- 6. Verify EM Express HTTPS port

SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS container_name,
       DBMS_XDB_CONFIG.GETHTTPSPORT() AS https_port
FROM dual;

-- 7. Verify final CDB archive log mode

ALTER SESSION SET CONTAINER = CDB$ROOT;

SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS container_name,
       name,
       log_mode,
       open_mode
FROM v$database;
