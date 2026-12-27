# AI Governance Framework

## Use-case intake
Capture business purpose, affected users, data categories, model/provider, retrieval sources, human oversight, decision impact, third-party involvement, retention, and secondary-use terms.

## RAG controls
1. Authenticate the user.
2. Authorize access to data and documents.
3. Filter retrieval candidates by entitlement and document status.
4. Treat retrieved content as untrusted.
5. Ground answers in retrieved evidence.
6. Return source references.
7. Abstain when evidence is insufficient.
8. Log prompt, retrieval metadata, model version, and outcomes according to policy.

AI should assist investigation and explanation. Coverage, payment, or other consequential decisions require a separately governed decision process and appropriate human oversight.
