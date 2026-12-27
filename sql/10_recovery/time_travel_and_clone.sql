-- Illustrative recovery patterns. Retention and privileges vary by edition/object.
SELECT *
FROM CURATED.CURATED_CLAIMS
AT (OFFSET => -60 * 60);

-- Zero-copy clone for investigation, where supported.
CREATE TABLE RECOVERY_LAB.CLAIMS_INVESTIGATION_CLONE
CLONE CURATED.CURATED_CLAIMS;
-- Treat clones as sensitive if the source contains sensitive data.
