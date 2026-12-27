# SecureGenAI Reference Architecture

This reference architecture shows how enterprise data can be prepared and retrieved for generative AI while maintaining authorization, traceability, evaluation, and human oversight.

```mermaid
flowchart TB
    subgraph SOURCES["Approved Enterprise Knowledge Sources"]
        DATA["Curated Data Products"]
        DOCS["Approved Documents"]
        META["Business Glossary and Metadata"]
    end

    subgraph PREP["Knowledge Preparation"]
        VALIDATE["Source Validation and Classification"]
        CHUNK["Chunking and Metadata Enrichment"]
        EMBED["Embeddings and Indexing"]
        DATA --> VALIDATE
        DOCS --> VALIDATE
        META --> CHUNK
        VALIDATE --> CHUNK --> EMBED
    end

    subgraph ACCESS["Identity and Governed Retrieval"]
        USER["Authenticated User / Application"]
        ID["Identity and Entitlement Resolution"]
        POLICY["Policy and Document-Level Authorization"]
        SEARCH["Hybrid / Semantic Retrieval"]
        CONTEXT["Authorized Context"]
        USER --> ID --> POLICY --> SEARCH
        EMBED --> SEARCH
        SEARCH --> CONTEXT
    end

    subgraph GENAI["Generation and Response"]
        PROMPT["Prompt and Context Assembly"]
        LLM["Large Language Model"]
        RESPONSE["Grounded Response with Source Citations"]
        CONTEXT --> PROMPT --> LLM --> RESPONSE
    end

    subgraph OVERSIGHT["Evaluation, Monitoring, and Oversight"]
        RETRIEVAL_EVAL["Retrieval Relevance Evaluation"]
        GROUND["Groundedness and Citation Validation"]
        SAFETY["Safety, Privacy, and Prompt-Injection Controls"]
        HUMAN["Human Review and Escalation"]
        MONITOR["Usage, Quality, and Risk Monitoring"]
        RESPONSE --> RETRIEVAL_EVAL
        RETRIEVAL_EVAL --> GROUND --> SAFETY --> HUMAN --> MONITOR
    end

    classDef source fill:#e8eef7,stroke:#52739b,color:#172b4d
    classDef prep fill:#f8ead8,stroke:#bb8746,color:#493116
    classDef access fill:#e9edf0,stroke:#788995,color:#25343d
    classDef genai fill:#fff2cc,stroke:#bd9b38,color:#4a3b0c
    classDef oversight fill:#e6f2e9,stroke:#57916a,color:#173b24

    class DATA,DOCS,META source
    class VALIDATE,CHUNK,EMBED prep
    class USER,ID,POLICY,SEARCH,CONTEXT access
    class PROMPT,LLM,RESPONSE genai
    class RETRIEVAL_EVAL,GROUND,SAFETY,HUMAN,MONITOR oversight
```

## Security and governance principles

1. **Authorize before retrieval:** enforce identity and entitlement checks in the application or data-serving layer before protected content is supplied to the model.
2. **Treat the model as untrusted for authorization:** the LLM must not decide which records a user may access.
3. **Preserve provenance:** retain source identifiers, document versions, timestamps, and citations so responses can be traced.
4. **Evaluate the full pipeline:** test retrieval relevance, groundedness, citation accuracy, abstention, and policy enforcement.
5. **Defend against malicious content:** treat retrieved documents as untrusted input and implement prompt-injection and data-poisoning defenses.
6. **Keep human accountability:** define review, escalation, and incident processes for consequential use cases.

**Scope:** This is a proposed reference architecture. It does not imply that all components are deployed or production-operational in the ClaimTrust AI learning environment.
