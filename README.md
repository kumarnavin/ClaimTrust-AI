# ClaimTrust AI
## Engineering Healthcare Data Trust and Enterprise AI Readiness

**ClaimTrust AI** is an enterprise data and AI reference architecture that explores how healthcare claims information can be transformed into trusted, governed, reusable data products and responsibly exposed to analytics and AI applications.

Built as a portfolio and learning project using Snowflake and synthetic Synthea healthcare data, it brings together five enterprise capabilities:

- **Modern data platform architecture** — layered ingestion, transformation, incremental processing, and analytical serving.
- **Data trust engineering** — data quality, referential integrity, reconciliation considerations, exception management, and remediation.
- **Governance and security by design** — classification, privacy-aware projections, access controls, masking, lineage, and accountability.
- **AI-ready data products** — curated information with business meaning, ownership, quality expectations, and controlled access.
- **Governed enterprise AI** — retrieval-augmented generation (RAG), authorization-aware retrieval, evaluation, monitoring, and human oversight.

> **Enterprise AI is only as reliable as the data, controls, and operating model supporting it.**

**Project type:** Enterprise data and AI reference architecture  
**Platform explored:** Snowflake  
**Architecture patterns:** Medallion, data products, governance, RAG  
**Dataset:** Synthetic Synthea healthcare data  
**Status:** Learning and portfolio reference implementation

---

## Executive perspective: from data platforms to trusted enterprise AI

Enterprise data platforms must do more than consolidate information. They must provide reliable, reusable, governed data assets that support business decisions, operational processes, and increasingly, AI-enabled applications.

ClaimTrust AI explores an architecture in which trust is engineered across the data lifecycle rather than added as a downstream reporting control. The design connects platform engineering with data ownership, quality management, security, governance, and AI oversight.

The project is organized around five capabilities:

1. **Modern data platform:** separate source-aligned ingestion, curated data, and business-oriented consumption while supporting analytical and AI workloads.
2. **Enterprise data trust:** establish quality rules, referential checks, reconciliation controls, lineage, and accountable remediation.
3. **Governance and security:** apply classification, privacy, access, and policy controls throughout the data lifecycle.
4. **Reusable data products:** expose well-defined data assets with owners, business meaning, quality expectations, and service objectives.
5. **Governed AI:** extend trusted data into retrieval and generation patterns with authorization, provenance, evaluation, and human oversight.

The intended enterprise outcome is a shift from fragmented pipelines toward a managed data ecosystem where data trust and AI readiness are measurable engineering and operating capabilities.

## The enterprise problem

Healthcare claims information is distributed across operational processes and source systems. Turning it into dependable enterprise insight requires more than moving data into a cloud platform.

Common challenges include:

- **Fragmented data and inconsistent definitions** that make cross-domain reporting difficult to reconcile.
- **Quality defects discovered too late** to prevent downstream reporting and operational impacts.
- **Unclear ownership and lineage** that slow impact analysis, issue resolution, and audit response.
- **Sensitive information exposure** when access and privacy controls are inconsistent across data products.
- **New AI-specific risks** involving retrieval authorization, source provenance, stale knowledge, and unsupported generated responses.

ClaimTrust AI explores an architectural response: build trusted, reusable data products with measurable quality, clear ownership, governed access, and controlled AI consumption.

## Enterprise architecture

### 1. Data Lakehouse Medallion Architecture

The platform separates source-aligned ingestion, curated and validated information, and business-ready analytical outputs. Data quality, security, governance, lineage, and operational controls apply across all layers.

![Data Lakehouse Medallion Architecture](architecture/images/DataLakehouse_Medallion_Architecture.webp)

[Open the full-size Data Lakehouse Medallion Architecture](architecture/images/DataLakehouse_Medallion_Architecture.webp).

### 2. Secure GenAI Reference Architecture

The AI reference architecture illustrates API access, policy enforcement, orchestration, ACL-based retrieval, a secure vector database, LLM interaction, monitoring, and audit. Authorization must be enforced in trusted application and data-serving layers; the LLM is not the security boundary.

![Secure GenAI Reference Architecture](architecture/images/SecureGenAI_Reference_Architecture.webp)

[Open the full-size Secure GenAI Reference Architecture](architecture/images/SecureGenAI_Reference_Architecture.webp).

**Architecture interpretation:** These diagrams communicate reference and target-state patterns. They do not imply that every depicted component is deployed in the learning environment. See the detailed [architecture documentation](architecture/README.md).

## Medallion architecture

| Layer | Purpose | ClaimTrust AI mapping |
|---|---|---|
| Bronze / Raw | Preserve source-aligned data and ingestion context | `RAW` schema |
| Silver / Curated | Standardize, validate, and minimize data | `CURATED` schema |
| Gold / Analytics | Serve business-oriented metrics and data products | `ANALYTICS` schema |

Medallion is a logical architecture pattern, not a Snowflake-specific feature. A layer designation does not automatically establish quality, governance, or AI readiness. Controls must be applied and evidenced throughout the lifecycle.

## Enterprise value and outcomes

| Enterprise challenge | Architectural capability | Intended enterprise outcome |
|---|---|---|
| Fragmented source data | Layered ingestion and standardization | More consistent, reusable data assets |
| Inconsistent data quality | Automated rules and exception management | Earlier defect detection and accountable remediation |
| Limited data transparency | Metadata and lineage | Better traceability and impact analysis |
| Sensitive information exposure | Classification, masking, and access controls | Stronger protection of sensitive data |
| Duplicated analytical logic | Governed data products and shared definitions | More consistent business reporting |
| Uncontrolled AI data access | Entitlement-aware retrieval | Better alignment between AI access and enterprise policy |
| Uncertain AI readiness | Evidence-based readiness dimensions | More informed prioritization and investment decisions |

These are intended outcomes of the architecture, not measured production benefits or claims of realized financial savings.

## Executive performance measures

The following measures illustrate how an enterprise could manage data trust and AI readiness as ongoing capabilities. They are proposed KPIs; this project does not claim production measurements for them.

| Executive KPI | What it measures | Example management question |
|---|---|---|
| Critical data quality | Quality of priority data elements and rules | Are critical datasets meeting agreed quality thresholds? |
| Data freshness SLO attainment | Timeliness of business-critical data products | Are consumers receiving data within the agreed service window? |
| Data ownership coverage | Critical datasets with named accountable owners | Do priority data assets have clear business accountability? |
| Remediation aging | Time to resolve significant data defects | Are high-severity issues being resolved within target timelines? |
| Governed data product adoption | Reuse of approved, managed data products | Are teams reusing trusted products rather than rebuilding pipelines? |
| Retrieval authorization effectiveness | Whether AI retrieval respects user entitlements | Can users retrieve only the information they are authorized to access? |
| AI groundedness and citation quality | Whether responses are supported by retrieved evidence | Are answers traceable to approved and relevant sources? |
| Cost per data product or workload | Cost efficiency of platform consumption | Are reliability and data product usage improving relative to cost? |

Metric definitions should specify the owner, calculation, population, measurement frequency, threshold, and evidence source. Composite scores should never conceal a critical weakness in an individual dimension.

## Learning-project baseline and evidence

The learning exercises used synthetic Synthea data.

| Source file | Records |
|---|---:|
| Patients | 111 |
| Encounters | 5,059 |
| Claims | 8,275 |
| Claim transactions | 80,981 |
| Payers | 10 |
| **Total** | **94,426** |

Previously recorded learning observations:

- Curated patients: 111; curated claims: 8,275; curated claim transactions: 80,981.
- An incremental test brought the target transaction count to 80,982.
- Zero invalid patient references, zero invalid claim references, and zero duplicate keys in the tested checks.
- 14 of 14 data quality rules passed in the recorded scorecard exercise.
- Weighted data quality score: 100.00.
- AI-readiness score: 87.00 across five dimensions.
- An intentionally invalid transaction type was detected under rule `DQ010`.

**Evidence boundary:** These are learning-environment observations under the exercise's rule definitions. They are not production service-level guarantees, independently validated control results, or universal benchmarks. Later chapters included reading-based tutorials after the Snowflake trial ended and were not necessarily executed. Details are in [Evidence and Reproducibility](docs/evidence-and-reproducibility.md).

## Enterprise operating model

A data platform is not sustained by engineering alone. Business ownership, governance, security, data quality, AI product accountability, and independent risk challenge must work together.

| Function | Primary accountability |
|---|---|
| Business data owners | Business meaning, ownership, and quality expectations |
| Data engineering | Ingestion, transformation, platform reliability, and data products |
| Data governance | Standards, metadata, lineage, classification, and policy |
| Data quality | Rule ownership, exception management, remediation, and reporting |
| Security and privacy | Identity, access, data protection, and control monitoring |
| AI product owners | Intended use, outcomes, human oversight, and product accountability |
| Independent risk oversight | Challenge, risk assessment, and control effectiveness |

The operating lifecycle is:

**Define → Engineer → Validate → Govern → Consume → Monitor → Remediate**

See the [detailed operating model](docs/enterprise-operating-model.md).

## Leadership perspective

The objective is not to build another centralized data platform. It is to establish a federated enterprise capability in which business domains own the meaning and quality expectations of their data, platform teams provide reusable engineering services, governance establishes enterprise standards, security protects information, and risk oversight provides independent challenge.

This balance enables enterprise-wide consistency without removing domain accountability. It also creates a more sustainable foundation for analytics and AI: data products become managed enterprise assets, and AI applications inherit governed access, provenance, and evaluation requirements rather than treating them as afterthoughts.

## Strategic roadmap

| Phase | Strategic priority | Enterprise capability |
|---|---|---|
| 1 | Establish trusted data foundations | Ingestion, Medallion layers, data quality |
| 2 | Industrialize governance | Ownership, lineage, security, remediation |
| 3 | Scale reusable data products | Shared definitions, semantic consistency, governed consumption |
| 4 | Enable enterprise AI | RAG, retrieval authorization, evaluation |
| 5 | Optimize and operationalize | Observability, FinOps, control monitoring |

This is a proposed roadmap, not a claim that every phase has been deployed. See the [strategic roadmap](docs/strategic-roadmap.md).

## Repository map

- `architecture/` — reference architecture, Medallion design, data flow, architecture decisions, and architecture images.
- `docs/` — learning path, data dictionary, evidence, assumptions, executive positioning, operating model, and roadmap.
- `sql/` — representative SQL patterns organized by engineering capability.
- `governance/` — data quality, security, and AI governance frameworks.
- `ai/` — RAG architecture, AI-readiness dimensions, and evaluation framework.
- `operations/` — performance and FinOps considerations.
- `capstone/` — business case, scorecard, roadmap, and architecture decisions.

Start with the [20-chapter learning path](docs/learning-path.md).

## Getting started

1. Read the [reference architecture](architecture/reference-architecture.md).
2. Review the [data dictionary](docs/data-dictionary.md) and [assumptions and limitations](docs/assumptions-and-limitations.md).
3. Follow the [20-chapter learning path](docs/learning-path.md).
4. Review SQL examples before execution and adapt assumed names, columns, privileges, and feature dependencies to the target account.
5. Use synthetic data only and a non-production Snowflake environment.

## Important implementation boundaries

- SQL scripts are representative examples, not a single ordered deployment migration or a verbatim export of every learning exercise.
- Some examples use assumed object names, fields, or conceptual tables; comments identify these dependencies.
- Validate Snowflake syntax, feature availability, model identifiers, privileges, and regional support against current documentation and the target account.
- Do not load real patient information into this learning project.
- Financial sign conventions, adjustment treatment, claim lifecycle semantics, and denial-rate definitions require approved business rules.
- Authorization must be enforced by trusted application and data-serving layers, not delegated to an LLM.
- Proposed production capabilities are distinguished from learning exercises; this repository does not claim a deployed production healthcare system.

## Portfolio positioning

ClaimTrust AI is intended to demonstrate enterprise architecture thinking across modern data platform strategy, data trust, governance, and enterprise AI readiness. It combines technical patterns with operating-model considerations and explicit design trade-offs. It is a portfolio reference project, not a claim that every proposed capability was deployed or production-validated.

## Further reading

- [Executive positioning](docs/executive-positioning.md)
- [Enterprise value and outcomes](docs/enterprise-value-and-outcomes.md)
- [Enterprise operating model](docs/enterprise-operating-model.md)
- [Strategic roadmap](docs/strategic-roadmap.md)
- [Evidence and reproducibility](docs/evidence-and-reproducibility.md)
- [Production-readiness checklist](docs/production-readiness-checklist.md)
- [Enterprise problem statement](docs/enterprise-problem-statement.md)
- [Executive KPI framework](docs/executive-kpi-framework.md)
- [Leadership perspective](docs/leadership-perspective.md)
