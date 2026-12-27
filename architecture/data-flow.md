# ClaimTrust AI Data Flow

## Source entities and relationships

- `CLAIMS.PATIENTID` → `PATIENTS.ID`
- `CLAIMS.PRIMARYPATIENTINSURANCEID` / `SECONDARYPATIENTINSURANCEID` → `PAYERS.ID`
- `CLAIM_TRANSACTIONS.CLAIMID` → `CLAIMS.ID`
- `CLAIM_TRANSACTIONS.PATIENTID` → `PATIENTS.ID`
- `ENCOUNTERS.PATIENT` → `PATIENTS.ID`
- `ENCOUNTERS.PAYER` → `PAYERS.ID`

## Processing
1. Ingest source files into `RAW`.
2. Validate source structure and key fields.
3. Transform and standardize records into `CURATED`.
4. Validate relationships and business rules.
5. Capture failures in governance and remediation structures.
6. Publish approved analytical views and summaries in `ANALYTICS`.
7. Expose data through controlled consumer interfaces.

## Incremental processing
Streams can identify changes on supported source tables. Tasks can schedule SQL or call procedures. Dynamic Tables provide a declarative alternative for suitable transformations. Production processing must handle INSERT, UPDATE, and DELETE semantics, idempotency, duplicate events, retries, late-arriving data, and schema evolution. An INSERT-only demonstration is not a complete CDC design.
