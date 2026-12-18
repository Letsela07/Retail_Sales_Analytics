// ============================================================
// PROJECT: Retail Sales Analytics
// SCRIPT: clean_retail_sales.m
// AUTHOR: Lebohang Peace Letsela
//
// PURPOSE:
// Transform raw retail sales data into a structured,
// standardised and analysis-ready dataset.
//
// OUTPUT: 20 columns
// ============================================================

let
    // ========================================================
    // 1. DATA EXTRACTION
    // ========================================================

    Source = Csv.Document(
        File.Contents(RawFilePath),

        
        [
            Delimiter = ",",
            Columns = 12,
            Encoding = 65001,
            QuoteStyle = QuoteStyle.None
        ]
    ),

    PromotedHeaders = Table.PromoteHeaders(
        Source,
        [PromoteAllScalars = true]
    ),

    // ========================================================
    // 2. INITIAL DATA TYPE ASSIGNMENT
    // ========================================================

    AssignedDataTypes = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"Order_ID", type text},
            {"Order_Date", type text},
            {"Customer_ID", type text},
            {"City", type text},
            {"Product", type text},
            {"Category", type text},
            {"Quantity", Int64.Type},
            {"Unit_Price", type text},
            {"Unit_Cost", Int64.Type},
            {"Discount", type text},
            {"Sales_Channel", type text},
            {"Order_Status", type text}
        }
    ),

    // ========================================================
    // 3. DATA CLEANSING AND STANDARDISATION
    // ========================================================

    // Remove duplicate records based on Order_ID.
    RemovedDuplicates = Table.Distinct(
        AssignedDataTypes,
        {"Order_ID"}
    ),

    // Standardise mixed date formats using UK locale.
    StandardisedDates = Table.TransformColumnTypes(
        RemovedDuplicates,
        {{"Order_Date", type date}},
        "en-GB"
    ),

    // Standardise city names and remove surrounding whitespace.
    CapitalisedCities = Table.TransformColumns(
        StandardisedDates,
        {{"City", Text.Proper, type text}}
    ),

    TrimmedCities = Table.TransformColumns(
        CapitalisedCities,
        {{"City", Text.Trim, type text}}
    ),

    // Standardise product category names.
    CapitalisedCategories = Table.TransformColumns(
        TrimmedCities,
        {{"Category", Text.Proper, type text}}
    ),

    TrimmedCategories = Table.TransformColumns(
        CapitalisedCategories,
        {{"Category", Text.Trim, type text}}
    ),

    // Project assumption: -1 is treated as a quantity error.
    // Missing quantities are retained to avoid inventing values.
    CorrectedQuantity = Table.ReplaceValue(
        TrimmedCategories,
        -1,
        1,
        Replacer.ReplaceValue,
        {"Quantity"}
    ),

    // Remove currency symbols from unit prices.
    RemovedCurrencySymbol = Table.ReplaceValue(
        CorrectedQuantity,
        "R",
        "",
        Replacer.ReplaceText,
        {"Unit_Price"}
    ),

    // Remove thousands separators.
    RemovedPriceSeparators = Table.ReplaceValue(
        RemovedCurrencySymbol,
        ",",
        "",
        Replacer.ReplaceText,
        {"Unit_Price"}
    ),

    // Convert cleaned unit prices to whole numbers.
    ConvertedUnitPrice = Table.TransformColumnTypes(
        RemovedPriceSeparators,
        {{"Unit_Price", Int64.Type}},
        "en-GB"
    ),

    // Convert discount values to percentages.
    ConvertedDiscount = Table.TransformColumnTypes(
        ConvertedUnitPrice,
        {{"Discount", Percentage.Type}},
        "en-GB"
    ),

    // Replace empty sales channel strings.
    StandardisedSalesChannel = Table.ReplaceValue(
        ConvertedDiscount,
        "",
        "Not Specified",
        Replacer.ReplaceValue,
        {"Sales_Channel"}
    ),

    // ========================================================
    // 4. FINANCIAL TRANSFORMATIONS
    // ========================================================

    // Business rule:
    // Revenue and cost are recognised for completed orders only.
    // Cancelled and returned orders contribute zero.

    // Calculate gross revenue before discounts.
    AddedGrossRevenue = Table.AddColumn(
        StandardisedSalesChannel,
        "Gross_Revenue",
        each
            if [Order_Status] = "Completed"
            then [Quantity] * [Unit_Price]
            else 0,
        Currency.Type
    ),

    // Calculate the monetary value of the discount.
    AddedDiscountAmount = Table.AddColumn(
        AddedGrossRevenue,
        "Discount_Amount",
        each [Gross_Revenue] * [Discount],
        Currency.Type
    ),

    // Calculate revenue after discounts.
    AddedNetRevenue = Table.AddColumn(
        AddedDiscountAmount,
        "Net_Revenue",
        each [Gross_Revenue] - [Discount_Amount],
        Currency.Type
    ),

    // Calculate the total cost of completed orders.
    AddedTotalCost = Table.AddColumn(
        AddedNetRevenue,
        "Total_Cost",
        each
            if [Order_Status] = "Completed"
            then [Quantity] * [Unit_Cost]
            else 0,
        Currency.Type
    ),

    // Calculate gross profit.
    AddedProfit = Table.AddColumn(
        AddedTotalCost,
        "Profit",
        each [Net_Revenue] - [Total_Cost],
        Currency.Type
    ),

    // Calculate order-level profit margin.
    // Return zero when net revenue is zero.
    AddedProfitMargin = Table.AddColumn(
        AddedProfit,
        "Profit_Margin",
        each
            if [Net_Revenue] = 0
            then 0
            else [Profit] / [Net_Revenue],
        Percentage.Type
    ),

    // ========================================================
    // 5. TEMPORAL DATA ENRICHMENT
    // ========================================================

    // Extract month number for monthly analysis.
    AddedMonth = Table.AddColumn(
        AddedProfitMargin,
        "Month",
        each Date.Month([Order_Date]),
        Int64.Type
    ),

    // Extract year for annual analysis.
    AddedYear = Table.AddColumn(
        AddedMonth,
        "Year",
        each Date.Year([Order_Date]),
        Int64.Type
    )

in
    AddedYear