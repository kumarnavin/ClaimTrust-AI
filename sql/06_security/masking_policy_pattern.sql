-- Illustrative masking policy. Adapt roles and classification to approved policy.
CREATE OR REPLACE MASKING POLICY GOVERNANCE.MASK_PII_TEXT
AS (VAL STRING) RETURNS STRING ->
    CASE
        WHEN CURRENT_ROLE() IN ('CLAIMTRUST_PRIVILEGED_ANALYST', 'ACCOUNTADMIN') THEN VAL
        ELSE '***MASKED***'
    END;

-- Example attachment; confirm column type and policy compatibility first.
-- ALTER TABLE CURATED.CURATED_PATIENTS
--   MODIFY COLUMN SSN SET MASKING POLICY GOVERNANCE.MASK_PII_TEXT;
