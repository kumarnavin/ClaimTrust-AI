# RAG Reference Architecture

## Workflow
1. Ingest approved documents.
2. Extract text and preserve metadata.
3. Chunk documents according to their structure.
4. Generate embeddings using a selected model.
5. Index text and metadata.
6. Authenticate and authorize the user.
7. Retrieve relevant, authorized chunks.
8. Construct a prompt that separates instructions from untrusted retrieved content.
9. Generate a response.
10. Return source references and log the interaction.
11. Evaluate retrieval and answer quality.

## Required metadata
Document ID, version, owner, category, status, effective date, expiry date, source URI, classification, and access policy.

## Failure modes
Stale documents, poor chunk boundaries, retrieval misses, prompt injection, conflicting sources, unsupported model claims, unauthorized retrieval, and incorrect citations.

The LLM is not the authorization boundary and retrieved text is not trusted instruction.
