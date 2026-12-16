-- Name: NTWARI CHRIS DAVID
-- Student ID: 29378
-- Group: Monday (Group I)
-- Project: AgriMonitor Rwanda
-- Phase: VII
-- Purpose: Configure initial post-harvest loss alert threshold

INSERT INTO ALERT_THRESHOLD (
    MAX_LOSS_PERCENT,
    IS_ACTIVE
)
VALUES (
    20,
    'Y'
);

COMMIT;

SELECT *
FROM ALERT_THRESHOLD;