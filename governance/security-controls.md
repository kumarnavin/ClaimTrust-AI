# Security and Governance Controls

Illustrative functional roles: `CLAIMTRUST_DATA_ENGINEER`, `CLAIMTRUST_ANALYST`, `CLAIMTRUST_EXECUTIVE`, and `CLAIMTRUST_PRIVACY_ADMIN`.

| Control | Purpose |
|---|---|
| RBAC | Object and operation privileges |
| Masking policy | Protect sensitive columns in query results |
| Row access policy | Restrict visible records |
| Secure view | Controlled data presentation |
| Tags | Classification and governance metadata |
| Access history | Evidence of data access |
| Future grants | Governed privileges for qualifying new objects |

Use least privilege and separate object ownership from routine consumer roles. A masking policy does not remove the underlying sensitive value. For AI, propagate user identity where feasible, authorize retrieval before context reaches the model, treat retrieved documents as untrusted, validate tool calls, and log retrieval sources and policy decisions.
