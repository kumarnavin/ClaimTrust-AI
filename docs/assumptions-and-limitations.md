# Assumptions and Limitations

## Project status
ClaimTrust AI is a learning and portfolio reference project. It is not a production healthcare system and has not been independently validated for regulatory compliance, security, performance, or AI accuracy.

## Execution status
Historical counts and scores are recorded as learning results. After the Snowflake trial ended, later lessons were provided as reading-based tutorials. SQL from those lessons is illustrative unless explicitly marked otherwise. No claim is made that every script was executed successfully or benchmarked at production scale.

## Schema assumptions
Some examples use assumed columns or conceptual tables, including `CURATED_CLAIM_DENIALS`, `CLAIM_POLICY_DOCUMENTS`, `PAYER_NAME`, `CLAIM_STATUS`, and `DOCUMENT_TEXT`. Align these with the actual schema before use.

## Financial semantics
Transaction sign conventions, reversals, adjustments, denied-claim definitions, and reconciliation rules require business-owner approval. Do not infer financial meaning from transaction labels alone.

## Snowflake features
Syntax, model identifiers, Cortex capabilities, regional availability, editions, privileges, and service behavior may change. Validate examples against current Snowflake documentation and the target account.

## Security and AI
A masking policy does not remove sensitive values from storage. Secure views do not automatically anonymize output. A share does not establish contractual permission for downstream use. An LLM must not enforce access controls. RAG retrieval must filter unauthorized content before it reaches the model. Embeddings represent similarity, not truth; RAG can still retrieve stale sources or generate unsupported answers.
