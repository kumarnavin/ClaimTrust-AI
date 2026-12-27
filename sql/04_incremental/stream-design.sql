-- Design note: this is not a complete production CDC implementation.
-- Ensure downstream logic handles INSERT, UPDATE, DELETE, idempotency,
-- duplicate events, retries, late-arriving data, and schema evolution.
CREATE STREAM IF NOT EXISTS
CLAIMTRUST_AI.INCREMENTAL_LAB.CLAIM_TRANSACTION_STREAM
ON TABLE CLAIMTRUST_AI.RAW.RAW_CLAIM_TRANSACTIONS;
