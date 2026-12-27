# ClaimTrust AI
## Healthcare Claims Data Trust & AI Readiness Platform

ClaimTrust AI is an enterprise data-platform reference project demonstrating how healthcare claims data can be ingested, standardized, governed, monitored, and made available for analytics and AI applications.

The project uses a **Medallion Architecture**:
- **Bronze (`RAW`)** — source-aligned data and ingestion traceability.
- **Silver (`CURATED`)** — standardized, validated, privacy-aware data.
- **Gold (`ANALYTICS`)** — governed business metrics and reusable data products.

> **Status:** Learning and portfolio reference implementation. The repository distinguishes previously completed learning exercises from illustrative SQL and proposed production patterns. It is not represented as a deployed production healthcare system.

## Business problem

Healthcare claims ecosystems combine patient, encounter, payer, claim, and transaction information. Fragmented formats, inconsistent definitions, weak lineage, manual remediation, and sensitive data create challenges for reliable analytics and responsible AI.

ClaimTrust AI demonstrates an architectural approach to establish traceable ingestion, trusted curated data, measurable data quality, security and governance, reusable data products, and AI-ready information.

## Reference architecture

```mermaid
flowchart TB
  subgraph Sources[Source systems and documents]
    P[Patients] --- E[Encounters]
    C[Claims] --- T[Claim transactions]
    Y[Payers] --- D[Policies and procedures]
  end
  subgraph Platform[Snowflake data platform]
    B[BRONZE - RAW] --> S[SILVER - CURATED] --> G[GOLD - ANALYTICS]
    Q[Data quality and remediation] --- B
    Q --- S
    SEC[Security and governance] --- S
    SEC --- G
    M[Metadata, lineage and audit] --- B
    M --- G
  end
  subgraph Consumers[Consumption and AI]
    BI[Executive analytics]
    SHARE[Governed data products]
    RAG[Document search and RAG]
    NLP[Natural-language analytics]
  end
  Sources --> B
  G --> BI
  G --> SHARE
  D --> RAG
  G --> NLP
```

## Learning-project baseline

| Source | Records |
|---|---:|
| Patients | 111 |
| Encounters | 5,059 |
| Claims | 8,275 |
| Claim transactions | 80,981 |
| Payers | 10 |
| **Total** | **94,426** |

Previously recorded learning results: curated patients 111, claims 8,275, transactions 80,981; one incremental test brought the target transaction count to 80,982; 14 DQ rules were reported passing; initial weighted AI-readiness score 87.00; injected invalid transaction type detected under `DQ010`.

These are learning results, not production-scale evidence. Later chapters were taught as reading-based tutorials after the Snowflake trial ended and were not necessarily executed.

## Repository map

- `architecture/` — reference architecture, Medallion design, data flows, decisions.
- `sql/` — SQL examples grouped by capability; not a single deployment migration.
- `governance/` — DQ, security, remediation, and AI governance.
- `ai/` — RAG, embeddings, semantic analytics, and evaluation.
- `operations/` — performance, cost, monitoring, and operating model.
- `capstone/` — business case, roadmap, scorecard, and limitations.
- `docs/` — data dictionary, assumptions, glossary, and lessons learned.

## Getting started

1. Review `architecture/reference-architecture.md`.
2. Review `docs/data-dictionary.md` and `docs/assumptions-and-limitations.md`.
3. Review SQL before running it; adapt illustrative names and columns to the actual schema.
4. Use synthetic data only and a non-production Snowflake environment.
5. Implement Bronze ingestion, Silver validation, and Gold products before enabling AI features.

## Important implementation notes

- SQL scripts are examples, not an ordered deployment migration.
- Some examples use assumed fields or conceptual tables; comments identify these.
- Validate Snowflake syntax, feature availability, model identifiers, privileges, and regional support against current documentation and the target account.
- Do not load real patient information into this learning project.
- Financial sign conventions, adjustment treatment, and denial-rate definitions require approved business rules.
- A secure share does not establish contractual permission for downstream use; an LLM must not enforce access controls.

## Portfolio positioning

This project is designed to demonstrate enterprise architecture thinking across modern data platform strategy, data trust and governance, and enterprise AI readiness. It is a technical reference project, not a claim that every proposed capability was deployed or production-validated.
