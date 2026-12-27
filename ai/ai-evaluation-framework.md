# AI Evaluation Framework

| Dimension | Example metric |
|---|---|
| Retrieval | Precision, recall, ranking quality |
| Grounding | Claims supported by retrieved evidence |
| Correctness | Expert-reviewed factual accuracy |
| Citation | Citation-to-claim support |
| Abstention | Appropriate refusal when evidence is insufficient |
| Safety | Sensitive data leakage and prompt-injection resilience |
| Operations | Latency, throughput, cost per request |

Test normal, ambiguous, unsupported, conflicting, outdated, unauthorized, and adversarial questions. Maintain a versioned evaluation dataset, record model and prompt versions, define release thresholds, and require human review for high-impact use cases.
