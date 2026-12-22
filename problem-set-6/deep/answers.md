# From the Deep

In this problem, you'll write freeform responses to the questions provided in the specification.

## Random Partitioning

Random partioning distributes observation evenly across all three boats, helping balance storage capacity and workload even when observations are collected more frequently at certain times. However, searching for observations within specific time range requires querying all three boats because observations from that period can be stored anywhere

## Partitioning by Hour

Partitioning by hour makes time-based queries more efficient because observations from a specific time range can be located on the corresponding boat without searching the others. However, this approach can create an uneven distribution of data and workload, since Boat A receives most observations when AquaByte is most active between midnight and 1 AM.

## Partitioning by Hash Value

Partitioning by hash value distributes observations evenly across the three boats, helping balance storage and workload regardless of when observations are collected. However, searching for observations within a time range requires querying all three boats, although searching for one specific timestamp is more efficient because its hash value identifies which boat stores it.
