-- Conceptual retrieval authorization filter. Enforce this in a trusted service.
-- Never trust a user-supplied role or principal identifier.
SELECT DOCUMENT_ID, DOCUMENT_TEXT, SOURCE_URI
FROM GOVERNANCE.APPROVED_KNOWLEDGE_DOCUMENTS
WHERE IS_ACTIVE = TRUE
  AND CLASSIFICATION IN (
      SELECT ALLOWED_CLASSIFICATION
      FROM GOVERNANCE.PRINCIPAL_DOCUMENT_ENTITLEMENTS
      WHERE PRINCIPAL_ID = :AUTHENTICATED_PRINCIPAL_ID
  );
-- The LLM must not be the authorization decision point.
