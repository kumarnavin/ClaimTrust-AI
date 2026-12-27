# Architecture Decision Records

## ADR-001 — Use a logical Medallion architecture
**Decision:** Organize data into Raw/Bronze, Curated/Silver, and Analytics/Gold layers.
**Rationale:** Separate source fidelity, conformed trusted data, and consumer-oriented analytical products.
**Trade-off:** Additional layers add storage, transformation, and operational complexity. Layer names alone do not establish trust.

## ADR-002 — Keep governance cross-cutting
**Decision:** Apply classification, access control, quality, lineage, retention, and ownership across all layers.
**Rationale:** Raw and intermediate data can also contain sensitive or regulated information.

## ADR-003 — Separate detection from remediation
**Decision:** Record quality exceptions and manage remediation as an explicit lifecycle.
**Rationale:** A failed rule is a signal, not a resolution. Owners, severity, SLAs, root cause, and verification evidence are required.

## ADR-004 — Treat AI readiness as evidence-based
**Decision:** Assess data quality, referential integrity, reconciliation, governance/privacy, and freshness/lineage separately.
**Rationale:** A composite score can hide material weaknesses; dimension-level evidence must remain visible.

## ADR-005 — Enforce authorization outside the model
**Decision:** Apply identity and entitlement controls in application and data-serving layers before context reaches an LLM.
**Rationale:** A language model is not a trusted policy enforcement point.

## ADR-006 — Label financial logic as business-defined
**Decision:** Do not assume transaction signs, adjustment treatment, or claim status semantics.
**Rationale:** Financial measures require approved definitions, reconciliation, and auditability.
