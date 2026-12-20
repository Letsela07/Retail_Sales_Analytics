
# Retail Sales Analytics

An end-to-end retail sales analytics project using Excel, Power Query and Power BI to transform synthetic raw sales data into a validated, analytics-ready dataset and interactive business intelligence reports.

## Excel Dashboard

![Retail Sales Performance Dashboard](images/retail_sales_dashboard.png)

An interactive Excel dashboard developed using the cleaned retail sales dataset to analyse business performance, revenue trends and profitability.

### Features

- Revenue, gross profit, total cost and profit margin KPIs.
- Data aggregation using PivotTables.
- Interactive reporting using PivotCharts.
- Monthly revenue trend analysis.
- Revenue comparison across cities.
- Gross profit analysis by product.
- Revenue and gross profit comparison by category.
- Revenue contribution by sales channel.
- Interactive slicers for city, category, sales channel and month.

[Download Excel Dashboard (.xlsx)](excel/retail_sales_dashboard.xlsx)

## Power BI Report

![Power BI Retail Sales Dashboard](images/power_bi_dashboard.png)

The project was extended into Power BI using the validated retail sales dataset to provide interactive business performance reporting and reusable analytical measures.

### Features

- Reusable DAX measures for revenue, profit, cost and profit margin.
- Calculated month number column for chronological sorting.
- Monthly revenue trend analysis.
- Revenue comparison across cities.
- Gross profit analysis by product.
- Revenue and gross profit comparison by category.
- Revenue contribution by sales channel.
- Interactive slicers for city, category, sales channel and month.
- Financial reconciliation against the Excel dashboard.

[Download Power BI Report (.pbix)](power_bi/retail_sales_dashboard.pbix)

## Project Objectives

- Profile and clean inconsistent source data.
- Implement repeatable ETL using Power Query (M) and a parameterised CSV path.
- Validate data quality and reconcile financial metrics.
- Develop reusable business measures using DAX.
- Communicate retail performance through interactive Excel and Power BI reports.

## Architecture

![Retail Sales Analytics Architecture](docs/architecture/retail_sales_architecture.png)

The original architecture consists of two workflows using the same source: worksheet-based Excel cleaning and dashboard development, and a separate refreshable Power Query transformation and validation workflow.

The project was subsequently extended into Power BI using the processed retail sales dataset as its reporting source.

## Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Excel | Data profiling, cleaning and analysis |
| Power Query | Repeatable ETL and data transformation |
| M Language | Transformation and data quality validation |
| PivotTables and PivotCharts | Data aggregation and reporting |
| Power BI | Interactive business intelligence reporting |
| DAX | Business measures and calculated columns |
| Git and GitHub | Version control and project documentation |

## Dataset and Results

The synthetic source contains 3,045 records and 12 fields. Cleaning reduces it to 3,000 unique orders and produces 20 fields in Power Query.

### Key Performance Indicators

| KPI | Value |
|---|---:|
| Net Revenue | R28,936,375 |
| Total Cost | R20,507,060 |
| Gross Profit | R8,429,315 |
| Gross Profit Margin | 29.13% |

### Data Quality Validation

The quality report contains ten checks: eight pass and two warnings for missing quantities and gross revenue.

Missing financial values are not imputed.

## Repository Structure

```text
Retail_Sales_Analytics/
├── data/
│   ├── raw/
│   └── processed/
├── docs/
│   ├── architecture/
│   ├── business_insights.md
│   ├── data_cleaning_report.md
│   └── data_dictionary.md
├── excel/
│   └── retail_sales_dashboard.xlsx
├── images/
│   ├── retail_sales_dashboard.png
│   └── power_bi_dashboard.png
├── power_bi/
│   └── retail_sales_dashboard.pbix
├── power_query/
│   ├── scripts/
│   └── retail_sales_pipeline.xlsx
├── .gitignore
└── README.md
```

## Documentation

- [Architecture Diagram](docs/architecture/retail_sales_architecture.png)
- [Editable Architecture](docs/architecture/retail_sales_architecture.drawio)
- [Data Dictionary](docs/data_dictionary.md)
- [Data Cleaning and Validation Report](docs/data_cleaning_report.md)
- [Business Insights](docs/business_insights.md)

## Reproduce the Pipeline

1. Clone or download this repository.
2. Open `power_query/retail_sales_pipeline.xlsx`.
3. Update the raw file path parameter to point to `data/raw/Messy_Retail_Sales (1).csv`.
4. Refresh all Power Query queries.
5. Review the data quality validation results.
6. Open `excel/retail_sales_dashboard.xlsx` to explore the interactive Excel dashboard.
7. Open `power_bi/retail_sales_dashboard.pbix` in Power BI Desktop to explore the interactive Power BI report.
8. To refresh the Power BI report, update its CSV source path to point to `data/processed/cleaned_retail_sales.csv`.

## Business Rules and Limitations

- Revenue and cost are recognised only for completed orders under this simulation.
- Unknown quantities remain null.
- Negative quantity correction reflects a documented assumption for the synthetic source.
- Overall profit margin is calculated from aggregate gross profit divided by aggregate net revenue.
- Report figures exclude unknown completed-order amounts.
- The dataset is synthetic and does not represent an actual business.
- The Power BI report uses a single analytics-ready table rather than a dimensional star schema.
- The Power BI report imports the processed CSV and is not directly connected to the Excel Power Query pipeline.

## Author

**Lebohang Peace Letsela**

BSc Informatics Student | Data Engineering and Analytics

- [GitHub](https://github.com/Letsela07)
- [LinkedIn](https://www.linkedin.com/in/lebohang-letsela/)
