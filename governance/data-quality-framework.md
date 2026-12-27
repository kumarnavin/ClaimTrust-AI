# Data Quality and Remediation Framework

| Dimension | Example control |
|---|---|
| Completeness | Required claim identifier is populated |
| Uniqueness | Transaction identifier is unique |
| Validity | Transaction type is in approved reference data |
| Referential integrity | Transaction references an existing claim |
| Consistency | Related attributes agree across records |
| Timeliness | Data meets freshness SLA |
| Accuracy | Values reconcile to authoritative evidence |

## Exception lifecycle

Detect → Assess → Quarantine → Remediate → Verify → Report

## Required rule metadata

Rule ID, business definition, target object and field, severity, business and technical owner, execution frequency, threshold, failure evidence, remediation SLA, exception status, and closure evidence.

## Learning-project evidence

Fourteen rules were reported as passing in an earlier learning exercise. A deliberately injected invalid transaction type was detected under `DQ010`. These are learning results, not production assurance.
