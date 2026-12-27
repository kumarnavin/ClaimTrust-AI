# Medallion Architecture

Medallion Architecture is a logical data organization pattern, not a Snowflake-specific physical feature.

## Bronze — RAW
**Goal:** Preserve source information and traceability. Capture source system/file identifiers, ingestion timestamps, batch IDs, schema validation, and rejected records.

## Silver — CURATED
**Goal:** Produce standardized and validated datasets. Typical transformations include type and format standardization, deduplication, referential integrity checks, business-rule validation, privacy-aware field selection, and financial reconciliation.

## Gold — ANALYTICS
**Goal:** Publish business-oriented data products such as claims summaries, denial trends, transaction summaries, executive scorecards, and approved AI-ready datasets.

## Cross-cutting controls
Quality, security, ownership, metadata, lineage, observability, and cost management apply across all layers; they are not a fourth Medallion layer.

## Design cautions
- Do not assume Bronze is safe to expose because it is a landing layer.
- Do not assume Silver is trusted without evidence.
- Do not assume Gold is anonymous or AI-ready merely because it is aggregated.
- Keep business definitions and data contracts versioned.
