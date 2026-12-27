-- Keep the latest row per business key using deterministic tie-breakers.
-- Replace INGESTED_AT and SOURCE_SEQUENCE with actual source-contract fields.
SELECT *
FROM RAW.CLAIM_TRANSACTIONS
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY ID
    ORDER BY INGESTED_AT DESC, SOURCE_SEQUENCE DESC
) = 1;
