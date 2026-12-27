# Data Dictionary — Learning Dataset

| Entity | Description | Learning row count |
|---|---|---:|
| Patients | Synthetic patient demographic records | 111 |
| Encounters | Synthetic healthcare encounters | 5,059 |
| Claims | Synthetic healthcare claims | 8,275 |
| Claim transactions | Financial transaction records associated with claims | 80,981 |
| Payers | Payer reference records | 10 |

## Curated transaction fields used in examples

Several examples assume `TRANSACTION_ID`, `CLAIM_ID`, `PATIENT_ID`, `TRANSACTION_TYPE`, `AMOUNT`, and `TRANSACTION_DATE`. Illustrative transaction types include `CHARGE`, `PAYMENT`, and `ADJUSTMENT`. Production implementations must use approved reference data and documented financial sign conventions.

## Sensitive data

SSN, driver's license, passport, and address fields were discussed as sensitive examples. The curated patient table was designed to exclude unnecessary sensitive attributes. Do not use real patient data in this repository.
