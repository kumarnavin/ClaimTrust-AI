# ClaimTrust AI — Enterprise Reference Architecture

## Objective
Create a governed data foundation for healthcare claims analytics and AI. Separate source preservation, trusted transformation, and business consumption while applying security, quality, lineage, and operational controls end to end.

## Logical layers

### Bronze — `RAW`
Preserve source-aligned attributes; capture source and ingestion metadata, batch IDs, timestamps, schema version, and rejected-record information. Bronze is not a security-free landing zone.

### Silver — `CURATED`
Standardize data types and formats; deduplicate using approved business keys; validate referential integrity; apply data minimization; normalize business attributes; reconcile claims and transactions; publish quality status and exceptions. Silver is not automatically trusted without evidence against approved rules.

### Gold — `ANALYTICS`
Publish business metrics, approved data products, dashboards, semantic definitions, and suitable datasets for AI. Gold is not automatically non-sensitive; assess aggregation and disclosure risk.

## Cross-cutting capabilities

| Capability | Responsibility |
|---|---|
| Data quality | Rule registry, execution, scorecards, exception lifecycle |
| Security | RBAC, masking, row access, secure views, least privilege |
| Governance | Ownership, classification, definitions, policies |
| Metadata and lineage | Source-to-target traceability and change history |
| Orchestration | Streams, Tasks, procedures, Dynamic Tables where suitable |
| Observability | Pipeline status, freshness, failures, performance |
| FinOps | Workload isolation, credit monitoring, cost allocation |
| AI governance | Retrieval permissions, evaluation, model and prompt controls |

## Data flow
1. Ingest source files or system data into Bronze.
2. Record ingestion metadata and structural checks.
3. Standardize and validate records into Silver.
4. Capture failures in exception and remediation processes.
5. Publish approved Gold products.
6. Expose products through governed roles, views, and sharing mechanisms.
7. Retrieve authorized structured and unstructured information for AI applications.
8. Collect monitoring and audit evidence throughout.

## Architecture principles
1. Preserve source traceability.
2. Separate raw, curated, and business-ready responsibilities.
3. Make data quality measurable and actionable.
4. Enforce access outside the LLM.
5. Define business metrics centrally.
6. Publish governed data products rather than arbitrary tables.
7. Diagnose performance before scaling compute.
8. Treat AI readiness as an evidence-based assessment.
