# Enterprise Operating Model

A data platform is an enterprise capability, not solely a technology implementation. Sustained trust requires clear ownership and coordinated accountability across business, engineering, governance, security, AI product, and risk functions.

## Accountability model

| Function | Primary accountability | Typical decisions |
|---|---|---|
| Business data owner | Business meaning, ownership, and quality expectations | Definitions, acceptable quality, issue priority |
| Data product owner | Product purpose, consumers, service expectations | Product roadmap, contract, lifecycle |
| Data engineering | Ingestion, transformation, reliability, and data products | Pipeline design, orchestration, platform patterns |
| Data governance | Standards, metadata, lineage, classification, and policy | Enterprise standards, ownership forums, exceptions |
| Data quality | Rule design, monitoring, exception management, and reporting | Thresholds, severity, remediation workflow |
| Security and privacy | Identity, access, data protection, and monitoring | Access policy, masking, retention, control requirements |
| AI product owner | Intended use, outcomes, human oversight, and product accountability | Use-case scope, user controls, performance acceptance |
| Independent risk oversight | Challenge, risk assessment, and control effectiveness | Risk challenge, findings, escalation |

## Operating lifecycle

**Define → Engineer → Validate → Govern → Consume → Monitor → Remediate**

1. **Define:** document business purpose, source ownership, data contract, classification, quality expectations, and intended consumers.
2. **Engineer:** implement ingestion, transformations, lineage, access controls, and automated tests.
3. **Validate:** test completeness, validity, uniqueness, referential integrity, reconciliation, and freshness.
4. **Govern:** approve definitions, access, retention, and policy exceptions with accountable owners.
5. **Consume:** publish governed data products and approved interfaces.
6. **Monitor:** observe quality, freshness, reliability, usage, security events, and cost.
7. **Remediate:** triage issues, assign owners, resolve root causes, verify fixes, and retain evidence.

## Governance forums

A production program should establish fit-for-purpose forums such as:
- Data product and domain ownership review.
- Data quality and remediation review.
- Data access and privacy review.
- AI use-case and model-risk review.
- Architecture and technology standards review.

Forums should have decision rights, named accountable owners, escalation paths, and recorded outcomes. Avoid creating meetings without clear decisions.

## Design principle

Business domains remain accountable for the meaning and acceptable use of their data. Platform teams provide reusable capabilities and operational evidence. Governance defines policy and standards. Security and privacy functions establish protection requirements. Independent risk functions provide challenge rather than taking over first-line ownership.
