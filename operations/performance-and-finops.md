# Performance Engineering and FinOps

## Diagnose before scaling
Investigate Query Profile operators, partitions scanned versus total, bytes scanned, queue time, spilling, join and aggregation behavior, and warehouse utilization.

## Optimization choices

| Technique | Typical objective |
|---|---|
| SQL tuning | Reduce unnecessary work |
| Warehouse resizing | More compute for eligible workloads |
| Multi-cluster | Higher concurrency |
| Micro-partition pruning | Skip irrelevant partitions |
| Clustering | Improve organization for recurring access patterns |
| Search Optimization | Eligible selective lookup patterns |
| Query Acceleration | Accelerate eligible queries |
| Materialization | Avoid repeated expensive computation |

Track warehouse credits and other service consumption, attribute costs to owners, set budgets, use resource monitors where applicable, and review cost against business outcomes. Resource monitors do not cover every Snowflake service or account charge.
