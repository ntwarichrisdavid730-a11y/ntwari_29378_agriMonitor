-- Student Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda


CREATE PLUGGABLE DATABASE mon_29378_ntwari_agrimon_db
    ADMIN USER ntwari_admin
    IDENTIFIED BY &admin_password
    FILE_NAME_CONVERT = (
        'C:\APP\ORADATA\ORCL\PDBSEED\',
        'C:\APP\ORADATA\ORCL\mon_29378_ntwari_agrimon_db\'
    );
    
    SELECT name, open_mode
FROM v$pdbs
WHERE name = 'MON_29378_NTWARI_AGRIMON_DB';

ALTER PLUGGABLE DATABASE mon_29378_ntwari_agrimon_db OPEN;

SELECT name, open_mode
FROM v$pdbs
WHERE name = 'MON_29378_NTWARI_AGRIMON_DB';

ALTER PLUGGABLE DATABASE mon_29378_ntwari_agrimon_db SAVE STATE;
