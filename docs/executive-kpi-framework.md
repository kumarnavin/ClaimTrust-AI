# Executive KPI Framework for Data Trust and Enterprise AI Readiness

This framework proposes measures an enterprise can use to manage data trust, data product adoption, and governed AI. The measures are illustrative and are not production results from ClaimTrust AI.

## KPI catalogue

| KPI | Definition | Suggested calculation | Owner | Example evidence |
|---|---|---|---|---|
| Critical data quality pass rate | Share of applicable critical data quality checks passing | Passing applicable critical checks / total applicable critical checks | Data quality lead with domain owner | Rule execution results and exceptions |
| Freshness SLO attainment | Share of delivery windows meeting freshness commitments | On-time successful deliveries / total scheduled deliveries | Data product/platform owner | Pipeline timestamps and SLO report |
| Critical data ownership coverage | Share of critical datasets with a named accountable business owner | Critical datasets with approved owner / total critical datasets | Data governance | Approved catalog and ownership records |
| High-severity remediation aging | Time high-severity data issues remain unresolved | Median and 90th percentile age, plus count beyond SLA | Domain owner / data quality | Issue register and remediation workflow |
| Lineage coverage | Share of priority data products with traceable upstream dependencies | Products with validated lineage / priority products in scope | Data governance/platform | Catalog and lineage evidence |
| Governed product adoption | Active consumers or workloads using approved data products | Active approved consumers, usage frequency, or share of workloads on governed products | Data product owner | Usage telemetry and consumer registry |
| Retrieval authorization pass rate | Share of authorization test cases correctly enforced | Correctly allowed/denied test outcomes / total test cases | Application/security owner | Automated access test results |
| RAG groundedness | Degree to which generated claims are supported by retrieved context | Evaluated grounded claims / total evaluated claims, using an approved rubric | AI product owner | Evaluation dataset and reviewer results |
| Citation accuracy | Share of citations that correctly support the associated answer | Correct supporting citations / citations evaluated | AI product owner | Citation evaluation results |
| Cost per workload | Platform cost attributable to a defined data or AI workload | Allocated compute and service cost / workload unit | Platform FinOps owner | Usage, billing, and workload telemetry |

## Measurement and governance requirements

Every KPI should have:

- A named accountable owner and operational steward.
- A precise definition, population, grain, and calculation.
- An authoritative source of evidence and retention expectation.
- A reporting cadence and escalation threshold.
- Segmentation by domain, criticality, product, and environment where useful.
- A documented remediation path when performance falls below threshold.

## Avoid misleading aggregation

A composite data quality or AI-readiness score can support prioritization, but should not replace dimension-level reporting. For example, a high average score must not conceal a failure in privacy controls, retrieval authorization, financial reconciliation, or a critical data freshness commitment.

## Baseline before benefit claims

Establish a baseline before claiming improvement. Separate:
- **Control execution:** whether a rule or control ran.
- **Control outcome:** whether it passed or detected an issue.
- **Control effectiveness:** whether the control reduces the relevant risk in practice.
- **Business outcome:** whether the improvement changed a business process or decision.

ClaimTrust AI currently provides learning evidence for selected data quality and readiness exercises, not production KPI measurements.
