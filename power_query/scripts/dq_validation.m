// ============================================================
// PROJECT: Retail Sales Analytics
// SCRIPT: dq_validation.m
// AUTHOR: Lebohang Peace Letsela
//
// PURPOSE:
// Validate the structural integrity, data quality and
// financial consistency of the cleaned retail sales dataset.
//
// OUTPUT: 10 validation checks
// ============================================================

let
    // ========================================================
    // 1. DATA SOURCE
    // ========================================================

    Source = Clean_Retail_Sales,

    // ========================================================
    // 2. STRUCTURAL VALIDATION
    // ========================================================

    // Count records in the cleaned dataset.
    RowCount = Table.RowCount(Source),

    // Count columns in the cleaned dataset.
    ColumnCount = Table.ColumnCount(Source),

    // ========================================================
    // 3. DATA QUALITY VALIDATION
    // ========================================================

    // Count excess records based on duplicate Order_ID values.
    DuplicateOrderIDs = RowCount -
        Table.RowCount(
            Table.Distinct(Source, {"Order_ID"})
        ),

    // Check for missing primary key values.
    NullOrderIDs = Table.RowCount(
        Table.SelectRows(
            Source,
            each [Order_ID] = null
        )
    ),

    // Count missing quantities retained during cleansing.
    NullQuantities = Table.RowCount(
        Table.SelectRows(
            Source,
            each [Quantity] = null
        )
    ),

    // Count orders with unknown gross revenue.
    NullGrossRevenue = Table.RowCount(
        Table.SelectRows(
            Source,
            each [Gross_Revenue] = null
        )
    ),

    // ========================================================
    // 4. FINANCIAL RECONCILIATION
    // ========================================================

    // Calculate aggregate financial metrics.
    TotalRevenue = List.Sum(Source[Net_Revenue]),

    TotalCost = List.Sum(Source[Total_Cost]),

    TotalProfit = List.Sum(Source[Profit]),

    // Calculate overall profit margin using aggregate values.
    // Protect against zero or missing total revenue.
    ProfitMargin =
        if TotalRevenue = null or TotalRevenue = 0
        then null
        else TotalProfit / TotalRevenue,

    // ========================================================
    // 5. VALIDATION REPORT
    // ========================================================

    Validation = #table(
        {"Check", "Expected", "Actual","Status"},
        {
            {"Row Count",3000, RowCount,null},
            {"Column Count",20, ColumnCount,null},
            {"Duplicate Order IDs",0, DuplicateOrderIDs,null},
            {"Null Order IDs",0, NullOrderIDs,null},
            {"Null Quantities",0, NullQuantities,null},
            {"Null Gross Revenue",0, NullGrossRevenue,null},
            {"Total Net Revenue",28936375 ,TotalRevenue,null},
            {"Total Cost",20507060 ,TotalCost,null},
            {"Total Profit",8429315,TotalProfit,null},
            {"Overall Profit Margin",0.2913 ,ProfitMargin,null}
        }
    ),
    #"Removed Columns" = Table.RemoveColumns(Validation,{"Status"}),
    #"Added Custom" = Table.AddColumn(#"Removed Columns", "Status", each if [Actual] = [Expected] then "PASS" else if [Check] = "Null Quantities" then "WARNING" else if [Check] = "Null Gross Revenue" then "WARNING" else if [Check] = "Overall Profit Margin" and  Number.Round([Actual], 4)=[Expected] then "PASS" else "FAIL")

in
    #"Added Custom"