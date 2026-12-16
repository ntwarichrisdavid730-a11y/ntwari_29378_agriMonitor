SELECT
    constraint_type,
    status,
    validated,
    COUNT(*) AS total_constraints
FROM user_constraints
WHERE constraint_type IN ('P', 'U', 'R', 'C')
GROUP BY constraint_type, status, validated
ORDER BY constraint_type, status;

SELECT
    trigger_name,
    status
FROM user_triggers
WHERE trigger_name = 'TRG_PC_SAME_FARMER';