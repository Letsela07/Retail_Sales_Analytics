// =============================================
// RETAIL SALES ANALYTICS PROJECT
// Script: raw_retail_sales.m
// Purpose: Extract raw retail sales data
// Source: CSV file
// =============================================

let
    // Step 1: Read the source CSV file
    Source = Csv.Document(
        File.Contents(RawFilePath),
        [
            Delimiter = ",",
            Columns = 12,
            Encoding = 65001,
            QuoteStyle = QuoteStyle.None
        ]
    ),

    // Step 2: Promote column headers
    #"Use First Row as Headers" = Table.PromoteHeaders(
        Source,
        [PromoteAllScalars = true]
    )

in
    #"Use First Row as Headers"