# Data cleaning and quality report

## Scope
Synthetic retail sales CSV, with independent Excel worksheet analysis and a repeatable Power Query (M) ETL implementation. The Power Query source path is parameterised.

## Transformations

| Issue | Treatment | Result |
|---|---|---|
| Duplicate records | Retain one row per Order_ID | 45 exact duplicate records removed; 3,045 → 3,000 |
| Mixed dates | Parse as dates using en-GB locale | Consistent date type |
| Inconsistent city and category text | Trim and proper case | Standardised values |
| Negative quantity | Replace -1 with 1 | Simulation-specific assumption, not a generic returns rule |
| Missing quantities | Retain null | 20 missing quantities remain |
| Currency text in price | Remove R and comma; parse with en-GB locale | Numeric unit price |
| Discount | Convert to percentage type | Numeric fraction |
| Missing sales channel | Replace empty text with Not Specified | Explicit unknown channel |
| Financial metrics | Compute gross revenue, discount, net revenue, cost, profit and margin | Completed orders recognise revenue/cost; other statuses have zero under the chosen model |
| Time attributes | Extract month and year | 20 output columns |

## Validation results

Independent recomputation from the supplied CSV using the documented Power Query rules:

| Check | Expected | Actual | Status |
|---|---:|---:|---|
| Row count | 3,000 | 3,000 | PASS |
| Column count | 20 | 20 | PASS |
| Duplicate order IDs | 0 | 0 | PASS |
| Null order IDs | 0 | 0 | PASS |
| Null quantities | 0 | 20 | WARNING |
| Null gross revenue | 0 | 19 | WARNING |
| Total net revenue (ZAR) | 28,936,375 | 28,936,375 | PASS |
| Total cost (ZAR) | 20,507,060 | 20,507,060 | PASS |
| Total profit (ZAR) | 8,429,315 | 8,429,315 | PASS |
| Overall profit margin | 29.13% | 29.13% | PASS |

## Limitations and controls
- Nineteen completed orders lack quantities, so their financial contribution is unknown and excluded from sums. One cancelled order also lacks quantity.
- The correction of negative quantities is specific to the supplied synthetic dataset. In a real business, investigate source transactions before modifying them.
- Cancelled and returned orders contribute zero to this simplified reporting model; real-world refund and cost treatment requires confirmed accounting rules.
- Expected counts and totals apply to this snapshot, not arbitrary future datasets.
- Validation is a separate diagnostic query, not an automated rejection gate. Re-run the workbook checks after changing the input.
