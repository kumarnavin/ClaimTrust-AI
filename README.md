# ClaimTrust AI
### Engineering Healthcare Data Trust and Enterprise AI Readiness

**ClaimTrust AI** is a healthcare claims data trust and AI-readiness reference platform demonstrating how enterprise data architecture, data quality, governance, security, and AI engineering can work together to establish trusted foundations for analytics and AI.

Built using Snowflake and synthetic healthcare data, the project explores an enterprise-oriented architecture spanning:

- **Modern data engineering:** layered data architecture, ingestion, transformation, incremental processing, and analytical data products.
- **Data trust:** data quality rules, referential integrity, reconciliation, exception management, and remediation.
- **Enterprise governance:** data classification, access controls, masking, lineage, and accountability.
- **AI readiness:** data readiness assessment, governed retrieval-augmented generation (RAG), and AI evaluation.

> Enterprise AI is only as reliable as the data, controls, and operating model supporting it.

**Project type:** Enterprise data and AI reference architecture  
**Technology:** Snowflake SQL, Medallion Architecture, RAG, data governance  
**Dataset:** Synthetic Synthea healthcare data  
**Status:** Learning and portfolio reference implementation

---

## Reference architecture

The platform separates source-aligned ingestion, curated trusted data, and consumer-oriented analytical products. Governance, security, quality, lineage, and operational controls apply across all layers.

```mermaid
flowchart TB
    subgraph SRC["Source Systems"]
        P["Patients"]
        C["Claims"]
        E["Encounters"]
        T["Claim Transactions"]
        Y["Payers"]
    end

    subgraph BRONZE["Bronze — Raw Layer"]
        I["File stages and ingestion"]
        R["RAW schema<br/>Source-aligned data"]
    end

    subgraph SILVER["Silver — Curated Layer"]
        S["CURATED schema<br/>Standardization and validation"]
        V["Referential integrity<br/>Deduplication and quality checks"]
    end

    subgraph GOLD["Gold — Analytics Layer"]
        G["ANALYTICS schema"]
        M["Business metrics and reporting"]
        D["Governed data products"]
    end

    subgraph GOV["Cross-cutting enterprise controls"]
        Q["Data quality and remediation"]
        SEC["Security and privacy"]
        L["Lineage and metadata"]
        O["Orchestration and observability"]
    end

    P --> I
    C --> I
    E --> I
    T --> I
    Y --> I
    I --> R --> S --> V --> G --> M --> D
    GOV -. applies across all layers .-> R
    GOV -. applies across all layers .-> S
    GOV -. applies across all layers .-> G
```

## Governed AI reference architecture

The AI design separates knowledge preparation, retrieval authorization, model orchestration, and evaluation. Authorization is enforced in the application/data-serving layer; the LLM is not the security boundary.

See [Governed AI Architecture](architecture/governed-ai-reference-architecture.mmd).

## Architecture diagrams

The following diagrams illustrate the platform's data foundation and its governed generative AI extension.

### 1. Data Lakehouse Medallion Architecture

The architecture organizes data into Bronze/Raw, Silver/Curated, and Gold/Analytics layers. Data quality, security, governance, lineage, and operational controls apply across the layers.

![Data Lakehouse Medallion Architecture](architecture/images/DataLakehouse_Medallion_Architecture.webp)

[Open the full-size Medallion architecture diagram](architecture/images/DataLakehouse_Medallion_Architecture.webp).

### 2. Secure GenAI Reference Architecture

The architecture illustrates the security and orchestration layers around enterprise GenAI, including API access, policy enforcement, ACL-based retrieval, a secure vector database, LLM orchestration, monitoring, and audit.

![Secure GenAI Reference Architecture](architecture/images/SecureGenAI_Reference_Architecture.webp)

[Open the full-size Secure GenAI architecture diagram](architecture/images/SecureGenAI_Reference_Architecture.webp).

These are reference diagrams. They communicate a target architecture and should not be interpreted as proof that every component is deployed in the ClaimTrust AI learning environment.

## Medallion architecture

| Layer | Purpose | ClaimTrust AI implementation |
|---|---|---|
| Bronze / Raw | Preserve source-aligned data and ingestion evidence | `RAW` schema |
| Silver / Curated | Standardize, validate, and minimize data | `CURATED` schema |
| Gold / Analytics | Serve business-oriented metrics and products | `ANALYTICS` schema |

Medallion is a logical architecture pattern, not a Snowflake-specific feature. Quality and governance controls are required at every layer; a Silver or Gold label does not automatically make data trustworthy or AI-ready.

## Project evidence

The learning exercises used synthetic Synthea data. Historical observations include:

- 94,426 source records across five source files.
- 111 curated patients, 8,275 curated claims, and 80,981 curated claim transactions.
- Zero invalid patient references, zero invalid claim references, and zero duplicate keys in the tested checks.
- 14 of 14 data quality rules passed in the recorded scorecard exercise.
- Weighted data quality score: 100.00.
- AI-readiness score: 87.00 across five dimensions.

These are results from the learning environment and the defined exercise rules. They are not production service-level guarantees, independent certifications, or universal benchmarks. See [Evidence and Reproducibility](docs/evidence-and-reproducibility.md).

## Repository map

- `architecture/` — reference architecture, Medallion design, data flow, operating model, and architecture decisions.
- `docs/` — data dictionary, assumptions, evidence, learning path, and production-readiness checklist.
- `sql/` — representative SQL patterns organized by engineering capability.
- `governance/` — data quality, security, and AI governance frameworks.
- `ai/` — RAG architecture, AI-readiness dimensions, and evaluation framework.
- `operations/` — performance and FinOps considerations.
- `capstone/` — business case, scorecard, roadmap, and architecture decisions.

Start with the [20-chapter learning path](docs/learning-path.md).

## Important scope and limitations

This is a learning and portfolio reference architecture using synthetic healthcare data. It is not a deployed production healthcare system and does not contain real patient information. SQL examples may require adaptation to actual object names, privileges, Snowflake edition, and approved data contracts. Financial measures require approved business definitions and reconciliation rules. Proposed production capabilities are explicitly distinguished from learning exercises.

## Suggested review path

1. Read the [reference architecture](architecture/reference-architecture.md).
2. Review the [data dictionary](docs/data-dictionary.md) and [assumptions and limitations](docs/assumptions-and-limitations.md).
3. Follow the SQL examples and the [learning path](docs/learning-path.md).
4. Review the [AI evaluation framework](ai/ai-evaluation-framework.md) and [production-readiness checklist](docs/production-readiness-checklist.md).
