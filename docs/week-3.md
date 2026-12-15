# Week 3 - Freight Data Architecture

## Lambda Architecture
The Lambda architecture uses Apache Spark on Dataproc
to process historical freight events stored in GCS.

## Kappa Architecture
The Kappa architecture uses Kafka replay, Dataflow
and BigQuery to process freight events.

## Architecture Comparison
Both architectures produced matching results:
- Carriers: 6
- Arrived shipments: 853
- Delayed shipments: 354
- Spark execution time: 186.772 seconds
- Kappa SQL execution time: 7.293 seconds

The SQL execution step was approximately 25.6 times
faster, although this is not an end-to-end comparison.

## Databricks Lakehouse
Workshop 9 introduces Delta Lake and the medallion
architecture:
- Bronze: Raw freight events.
- Silver: Cleaned and deduplicated events.
- Gold: Business-level carrier reliability.

Delta Lake supports transaction history, versioning
and restoration through Time Travel.

## Machine Learning
Two Logistic Regression models were configured:
- Lane, origin and destination.
- Lane, origin, destination and carrier.

MLflow tracks model parameters and evaluation metrics.
The reported always-on-time baseline accuracy is 58.6%.

## Platform Recommendation
BigQuery is suitable for operational reporting and
serverless SQL analytics.

Databricks is suitable for advanced data engineering,
machine learning, experimentation and Delta Lake
version management.

Both platforms can complement each other.

## Validation Status
Final Gold comparison, Time Travel restoration and
model performance metrics require confirmation.
