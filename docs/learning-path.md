# ClaimTrust AI — 20-Chapter Learning Path

This repository consolidates the technical patterns explored while building the ClaimTrust AI healthcare-claims data trust and AI-readiness reference platform.

> **Evidence convention:** historical learning results are reported as learning-environment observations. SQL files are representative, reviewable examples; they are not a verbatim export of every command previously executed or a deployed production implementation.

| Chapter | Focus | Repository entry points |
|---|---|---|
| 01 | Snowflake platform and account foundations | `sql/01_foundation/` |
| 02 | Databases, schemas, warehouses, and object organization | `sql/01_foundation/` |
| 03 | Stages, file formats, and batch ingestion | `sql/02_ingestion/` |
| 04 | Semi-structured data and transformations | `sql/02_ingestion/` |
| 05 | Bronze-to-Silver curation and validation | `sql/03_curated/` |
| 06 | Incremental processing with streams and tasks | `sql/04_incremental/` |
| 07 | Data quality rules, exceptions, and monitoring | `sql/05_governance/` |
| 08 | DQ scorecards and AI-readiness measures | `governance/`, `capstone/` |
| 09 | Micro-partitions, pruning, and query profiling | `sql/08_performance/` |
| 10 | Dimensional modeling and analytical serving | `sql/07_analytics/` |
| 11 | Dynamic tables and managed transformation patterns | `sql/09_advanced/` |
| 12 | Time Travel, cloning, and recovery | `sql/10_recovery/` |
| 13 | RBAC, masking, row access, and tagging | `sql/06_security/` |
| 14 | Remediation lifecycle and operational controls | `sql/11_remediation/` |
| 15 | Advanced SQL: windows, CTEs, pivots, and deduplication | `sql/09_advanced/` |
| 16 | Stored procedures, scripting, and orchestration | `sql/12_orchestration/` |
| 17 | Data sharing and governed data products | `sql/13_data_products/` |
| 18 | Performance engineering and FinOps | `sql/08_performance/`, `operations/` |
| 19 | Cortex, embeddings, retrieval, and AI evaluation | `ai/`, `sql/14_ai/` |
| 20 | Enterprise capstone, operating model, and roadmap | `capstone/`, `architecture/` |

## Suggested reading order
1. Start with the [project README](../README.md) and [reference architecture](../architecture/reference-architecture.md).
2. Review the [data dictionary](data-dictionary.md) and [assumptions and limitations](assumptions-and-limitations.md).
3. Follow the SQL folders in numerical order. Some folders support more than one chapter because the concepts are related.
4. Finish with the [AI governance](../governance/ai-governance.md), [AI evaluation](../ai/ai-evaluation-framework.md), and capstone material.

## What the project demonstrates
- Layered data architecture using Bronze/Raw, Silver/Curated, and Gold/Analytics concepts.
- Data quality controls, exception handling, and measurable readiness dimensions.
- Security and governance controls across the data lifecycle.
- Incremental processing, operational recovery, and performance/FinOps considerations.
- A proposed governed RAG pattern for enterprise claims knowledge.

## What it does not claim
This is a portfolio and learning reference. It does not claim a production healthcare platform was deployed, that real patient data was used, or that proposed AI controls were implemented and independently validated.
