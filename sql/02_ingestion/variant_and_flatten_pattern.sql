-- Illustrative semi-structured ingestion pattern; assumes RAW.EVENTS has VARIANT PAYLOAD.
SELECT
    PAYLOAD:eventType::STRING AS EVENT_TYPE,
    PAYLOAD:eventId::STRING AS EVENT_ID,
    PAYLOAD:occurredAt::TIMESTAMP_NTZ AS OCCURRED_AT,
    item.value:code::STRING AS ITEM_CODE,
    item.value:quantity::NUMBER(18, 2) AS QUANTITY
FROM RAW.EVENTS,
LATERAL FLATTEN(INPUT => PAYLOAD:items) item;
