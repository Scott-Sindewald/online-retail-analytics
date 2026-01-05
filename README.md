# online-retail-analytics

This dbt project is for transforming the raw `online_retail` Snowflake dataset.

- Sources are defined in `models/src/sources.yml`
- No transformations applied yet
- Connection verified with dbt debug

### Freshness Strategy

The raw source does not currently include an ingestion timestamp.
Source freshness checks will be enabled after introducing a
`loaded_at` column in the staging or ingestion layer.

Business event time (`InvoiceDate`) is intentionally not used
for freshness checks.