# Data Cleaning Notes

Before performing the analysis, the dataset was validated to ensure data quality and consistency.

## Data Validation

The following checks were performed:

- Verified row counts for all seven tables after importing the dataset.
- Checked for duplicate Order IDs.
- Checked for missing values in key columns.
- Validated product prices to identify zero or negative values.
- Verified review scores to ensure they were between 1 and 5.
- Identified missing product categories.
- Checked for invalid delivery dates where the delivery date occurred before the purchase date.
- Reviewed order status distribution.


## Data Quality Decisions

- The analysis focused only on **delivered orders** wherever delivery performance or revenue calculations required completed transactions.
- Orders with missing delivery dates were not removed because they represent cancelled or undelivered orders, which are valid business cases.
- Invalid prices and invalid review scores were checked before analysis to ensure the reliability of business metrics.



## Final Dataset

After validation, the dataset was considered suitable for analysis and was used to build SQL queries, Python visualizations, and Power BI dashboards.