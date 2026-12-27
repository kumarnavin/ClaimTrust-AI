-- Illustrative orchestration pattern; validate syntax and privileges in your account.
-- A stream records table changes. A task schedules work; it does not imply a procedure call.
CREATE OR REPLACE STREAM RAW.CLAIM_TRANSACTIONS_STREAM
    ON TABLE RAW.CLAIM_TRANSACTIONS
    APPEND_ONLY = FALSE;

-- Placeholder task body: production MERGE must define update/delete semantics,
-- idempotency, business keys, retries, and operational logging.
CREATE OR REPLACE TASK RAW.PROCESS_CLAIM_TRANSACTIONS_TASK
    WAREHOUSE = TRAINING_WH
    SCHEDULE = '5 MINUTE'
    WHEN SYSTEM$STREAM_HAS_DATA('RAW.CLAIM_TRANSACTIONS_STREAM')
AS
    INSERT INTO GOVERNANCE.PIPELINE_RUN_LOG
        (PIPELINE_NAME, RUN_STARTED_AT, RUN_STATUS)
    VALUES ('CLAIM_TRANSACTIONS_INCREMENTAL', CURRENT_TIMESTAMP(), 'STARTED');

-- Enable only after reviewing task ownership, grants, and task body:
-- ALTER TASK RAW.PROCESS_CLAIM_TRANSACTIONS_TASK RESUME;
