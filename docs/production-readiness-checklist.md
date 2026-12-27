# Production-Readiness Checklist

Use this checklist to distinguish a portfolio demonstration from a production service.

## Data engineering
- [ ] Define data contracts, schema evolution policy, and source ownership.
- [ ] Implement idempotent ingestion with replay and duplicate-event handling.
- [ ] Handle inserts, updates, deletes, late-arriving records, and out-of-order events.
- [ ] Define quarantine, retry, dead-letter, and recovery procedures.
- [ ] Test reconciliation at the correct business grain.

## Data quality and governance
- [ ] Approve rule definitions, severity, thresholds, and ownership.
- [ ] Version rules and retain execution evidence.
- [ ] Define exception SLAs, escalation, remediation, and closure evidence.
- [ ] Establish lineage, catalog, classification, retention, and deletion controls.
- [ ] Confirm privacy and regulatory requirements with accountable control owners.

## Security
- [ ] Use least-privilege role design and service identities.
- [ ] Validate masking and row-access behavior with negative tests.
- [ ] Review grants, inheritance, ownership, and break-glass access.
- [ ] Protect secrets and credentials outside source control.
- [ ] Log and review privileged and sensitive-data access.

## AI and RAG
- [ ] Approve data sources and document access entitlements.
- [ ] Enforce authorization before retrieval and at the data-serving layer.
- [ ] Test retrieval relevance, groundedness, citation accuracy, and abstention.
- [ ] Defend against prompt injection and malicious or poisoned documents.
- [ ] Define human review, monitoring, model change control, and incident response.

## Operations and economics
- [ ] Establish SLOs, freshness targets, alert routing, and on-call ownership.
- [ ] Baseline compute, storage, and service consumption.
- [ ] Set budgets, resource monitors, and cost anomaly detection.
- [ ] Test restore, failover, and disaster-recovery objectives.
- [ ] Review capacity and performance against representative workloads.
