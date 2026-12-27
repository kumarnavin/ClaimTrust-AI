# DataLakehouse Medallion Architecture

This diagram illustrates the logical Bronze/Raw, Silver/Curated, and Gold/Analytics layers used by ClaimTrust AI. Governance, security, data quality, lineage, and operational controls apply across the layers.

```mermaid
flowchart TB
    subgraph SOURCES["Source Systems — Synthetic Healthcare Data"]
        P["Patients"]
        C["Claims"]
        E["Encounters"]
        T["Claim Transactions"]
        Y["Payers"]
    end

    subgraph BRONZE["Bronze — Raw"]
        STAGE["File Stages and File Formats"]
        LOAD["Batch Ingestion / COPY INTO"]
        RAW["RAW Schema<br/>Source-aligned data"]
        STAGE --> LOAD --> RAW
    end

    subgraph SILVER["Silver — Curated"]
        CLEAN["Standardization and Cleansing"]
        VALIDATE["Validation and Deduplication"]
        CURATED["CURATED Schema<br/>Conformed, minimized entities"]
        CLEAN --> VALIDATE --> CURATED
    end

    subgraph GOLD["Gold — Analytics"]
        MODEL["Business Modeling"]
        MART["ANALYTICS Schema<br/>Claims and payment analytics"]
        PRODUCT["Governed Data Products"]
        MODEL --> MART --> PRODUCT
    end

    P --> STAGE
    C --> STAGE
    E --> STAGE
    T --> STAGE
    Y --> STAGE
    RAW --> CLEAN
    CURATED --> MODEL

    subgraph CONTROLS["Cross-Layer Governance and Platform Controls"]
        DQ["Data Quality and Remediation"]
        SEC["Security, Privacy, and Access"]
        LIN["Metadata and Lineage"]
        ORCH["Orchestration and Observability"]
        COST["Performance and FinOps"]
    end

    CONTROLS -.-> RAW
    CONTROLS -.-> CURATED
    CONTROLS -.-> MART

    classDef source fill:#e8eef7,stroke:#52739b,color:#172b4d
    classDef bronze fill:#f8ead8,stroke:#bb8746,color:#493116
    classDef silver fill:#e9edf0,stroke:#788995,color:#25343d
    classDef gold fill:#fff2cc,stroke:#bd9b38,color:#4a3b0c
    classDef control fill:#e6f2e9,stroke:#57916a,color:#173b24

    class P,C,E,T,Y source
    class STAGE,LOAD,RAW bronze
    class CLEAN,VALIDATE,CURATED silver
    class MODEL,MART,PRODUCT gold
    class DQ,SEC,LIN,ORCH,COST control
```

## Architectural interpretation

- **Bronze / Raw:** preserves source-aligned records and ingestion context.
- **Silver / Curated:** standardizes and validates data, applies approved transformations, and minimizes unnecessary sensitive attributes.
- **Gold / Analytics:** exposes business-oriented models, measures, and governed data products.
- **Cross-layer controls:** quality, security, privacy, lineage, observability, and cost management are not confined to one layer.

**Important:** Medallion is a logical data architecture pattern, not a Snowflake-specific feature. A layer designation does not, by itself, certify data quality or AI readiness.
