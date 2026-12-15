# Workshop 8 - Lambda vs Kappa Architecture

## Objective
Compare carrier reliability using Spark batch processing
on Dataproc and Kafka replay through Dataflow and BigQuery.

## Results

| Metric | Lambda | Kappa |
|---|---|---|
| Processing engine | Apache Spark | Dataflow + BigQuery |
| Data source | GCS archive | Kafka replay |
| Query execution time | 186.772 seconds | 7.293 seconds |
| Result rows | 6 | 6 |
| Arrived shipments | 853 | 853 |
| Delayed shipments | 354 | 354 |
| Correctness | Matching | Matching |
| Cost drivers | Dataproc VM and storage | Dataflow and BigQuery |
| Code complexity | Separate batch job | Reused streaming pipeline |

## Validation
Both architectures produced identical carrier reliability
results across all six carriers.

All three Kafka replay partitions reached zero lag.

## Performance
The Kappa SQL execution step was approximately 25.6 times
faster than the Spark batch job. However, this excludes
Dataflow replay and draining time.

Actual monetary costs and end-to-end replay duration
were not measured.

## Recommendation
For the launch customer, Kappa architecture is recommended
because it reuses the streaming pipeline, reduces duplicated
processing logic and supports historical event replay.

Lambda remains useful for large historical datasets
and independent batch recomputation.

## Conclusion
Both architectures successfully produced equivalent
carrier reliability results.
