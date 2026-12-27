# Evidence, Reproducibility, and Interpretation

## Dataset
The learning exercise used synthetic Synthea healthcare data. Reported source-file counts:

| File | Rows |
|---|---:|
| patients.csv | 111 |
| encounters.csv | 5,059 |
| claims.csv | 8,275 |
| claims_transactions.csv | 80,981 |
| payers.csv | 10 |
| **Total** | **94,426** |

These counts describe source files used in the learning environment, not a production data estate.

## Historical learning observations

| Measure | Observed result | Interpretation |
|---|---:|---|
| Curated patients | 111 | Patient curation exercise |
| Curated claims | 8,275 | Claim curation exercise |
| Curated claim transactions | 80,981 | Transaction curation exercise |
| Invalid patient references | 0 | Referential check passed for tested data |
| Invalid claim references | 0 | Referential check passed for tested data |
| Duplicate keys | 0 | Duplicate check passed for tested keys |
| Incremental target row count | 80,982 | Includes described test insertion |
| DQ rules | 14 of 14 passed | Learning scorecard result |
| Weighted DQ score | 100.00 | Under exercise rule definitions and weights |
| AI-readiness score | 87.00 | Composite learning score, not certification |

An intentionally invalid transaction-type value was injected and detected by DQ010; the exercise recorded the exception.

## Reproducibility notes
- SQL examples may use assumed object names, stage names, file formats, or columns. Align them to your account before execution.
- Snowflake editions, account settings, role grants, region, and feature availability affect execution.
- Examples are representative patterns, not a complete deployment automation package.
- AI-readiness scores depend on governed dimensions, weights, thresholds, and evidence; they are not universally comparable.
- Financial reconciliation requires approved definitions for signs, reversals, adjustments, claim lifecycle states, and aggregation grain.
- Production requires automated tests, CI/CD, observability, access reviews, runbooks, and independent control validation.
