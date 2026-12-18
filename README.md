# Retail Sales Analytics

An Excel and Power Query project that transforms a messy synthetic retail sales CSV into a validated, analytics-ready dataset and an interactive retail performance dashboard.

## Dashboard Preview

![Retail Sales Performance Dashboard](images/retail_sales_dashboard.png)

## Project objectives

- Profile and clean inconsistent source data.
- Implement repeatable ETL using Power Query (M) and a parameterised CSV path.
- Validate data quality and reconcile financial metrics.
- Communicate retail performance through an interactive Excel dashboard.

## Architecture

![Retail Sales Analytics architecture](docs/architecture/retail_sales_architecture.png)

Two workflows use the same source: worksheet-based Excel cleaning and dashboard development, and a separate refreshable Power Query transformation and validation workflow. Financial totals reconcile across the documented baseline.

## Technology stack

Microsoft Excel, Power Query (M), PivotTables, PivotCharts, slicers, Git and GitHub.

## Dataset and results

The synthetic source contains 3,045 records and 12 fields. Cleaning reduces it to 3,000 unique orders and produces 20 fields in Power Query.

| KPI | Value |
|---|---:|
| Net revenue | R28,936,375 |
| Total cost | R20,507,060 |
| Gross profit | R8,429,315 |
| Gross profit margin | 29.13% |

The quality report contains ten checks: eight pass and two warnings for missing quantities and gross revenue. Missing financial values are not imputed.

## Documentation

- [Architecture diagram](docs/architecture/retail_sales_architecture.png)
- [Editable architecture](docs/architecture/retail_sales_architecture.drawio)
- [Data dictionary](docs/data_dictionary.md)
- [Data cleaning and validation report](docs/data_cleaning_report.md)
- [Business insights](docs/business_insights.md)

## Reproduce the Pipeline

1. Clone or download this repository.
2. Open `power_query/retail_sales_pipeline.xlsx`.
3. Update the raw file path parameter to point to:
   `data/raw/Messy_Retail_Sales (1).csv`
4. Refresh all Power Query queries.
5. Review the data quality validation results.
6. Open `excel/retail_sales_dashboard.xlsx`
   to explore the interactive dashboard.

## Business rules and limitations

Revenue and cost are recognised only for completed orders under this simulation. Unknown quantities remain null. Negative quantity correction reflects a documented assumption for the synthetic source. Profit margin is calculated from aggregate profit divided by aggregate net revenue. Report figures exclude unknown completed-order amounts and do not represent a real business.

## Author

Lebohang Peace Letsela — [GitHub](https://github.com/Letsela07) | [LinkedIn](https://www.linkedin.com/in/lebohang-letsela/)
