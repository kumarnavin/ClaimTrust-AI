-- Snowflake Scripting procedure skeleton. Add exception handling, logging,
-- transaction boundaries, and idempotency appropriate to the workload.
CREATE OR REPLACE PROCEDURE GOVERNANCE.LOG_PIPELINE_START(PIPELINE_NAME STRING)
RETURNS STRING
LANGUAGE SQL
AS
$$
BEGIN
    INSERT INTO GOVERNANCE.PIPELINE_RUN_LOG
        (PIPELINE_NAME, RUN_STARTED_AT, RUN_STATUS)
    VALUES
        (:PIPELINE_NAME, CURRENT_TIMESTAMP(), 'STARTED');
    RETURN 'Pipeline start logged: ' || PIPELINE_NAME;
END;
$$;
