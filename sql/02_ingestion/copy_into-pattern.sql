-- Illustrative bulk-load pattern. Replace stage, file format, and column mapping.
-- Confirm source file layout and target table schema before execution.
COPY INTO CLAIMTRUST_AI.RAW.RAW_CLAIMS
FROM @CLAIMTRUST_AI.RAW.CLAIMS_STAGE
FILE_FORMAT = (FORMAT_NAME = CLAIMTRUST_AI.RAW.CLAIMS_CSV_FORMAT)
ON_ERROR = 'CONTINUE';
