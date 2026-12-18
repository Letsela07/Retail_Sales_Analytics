# Data dictionary

**Grain:** one row per unique Order_ID in the cleaned synthetic retail dataset. The original CSV contains 12 fields; the clean Power Query output contains 20.

| Column | Clean type | Meaning / business rule |
|---|---|---|
| Order_ID | Text | Unique order identifier; required. |
| Order_Date | Date | Order date; mixed formats parsed using UK locale. |
| Customer_ID | Text | Customer identifier; may recur across orders. |
| City | Text | Order city; trimmed and title-cased. |
| Product | Text | Product name. |
| Category | Text | Product category; trimmed and title-cased. |
| Quantity | Whole number, nullable | Units ordered; -1 corrected to 1 under the simulation's assumption; missing quantities retained. |
| Unit_Price | Whole number | Selling price per unit in ZAR; currency symbols and grouping separators removed before parsing. |
| Unit_Cost | Whole number | Cost per unit in ZAR. |
| Discount | Percentage | Fraction of gross revenue discounted; 0.15 = 15%. |
| Sales_Channel | Text | Online, In-store or Not Specified. |
| Order_Status | Text | Completed, Cancelled or Returned. |
| Gross_Revenue | Fixed decimal | Completed: quantity × unit price; otherwise 0. Missing completed quantities yield null. |
| Discount_Amount | Fixed decimal | Gross revenue × discount. |
| Net_Revenue | Fixed decimal | Gross revenue minus discount amount. |
| Total_Cost | Fixed decimal | Completed: quantity × unit cost; otherwise 0. Missing completed quantities yield null. |
| Profit | Fixed decimal | Net revenue minus total cost (gross profit, not net business profit). |
| Profit_Margin | Percentage | Profit divided by net revenue; 0 when revenue is zero; null when unknown. |
| Month | Whole number | Calendar month of Order_Date (1–12). |
| Year | Whole number | Calendar year of Order_Date. |

Currency values are in South African rand. Overall profit margin is SUM(Profit) / SUM(Net_Revenue), not a sum or simple average of row-level margins.
