-- Creating Fact_CustomerJourney View: Clean, Deduplicate and Handle Missing Durations

CREATE VIEW dbo.Fact_CustomerJourney AS
WITH CTE AS (
    SELECT 
        JourneyID,
        CustomerID,
        ProductID,
        CAST(VisitDate AS DATE) AS VisitDate,
        REPLACE(TRIM(Stage), 'kyc_upload', 'KYC Upload') AS Stage,
        Action,
        Duration,
		ROW_NUMBER() OVER (
            PARTITION BY
                CustomerID,
                ProductID,
                CAST(VisitDate AS DATE),
                REPLACE(TRIM(Stage), 'kyc_upload', 'KYC Upload'),
                Action
            ORDER BY JourneyID
        ) AS row_num

    FROM dbo.customer_journey
)
SELECT 
    JourneyID,
    CustomerID,
    ProductID,
    VisitDate,
    Stage,
    Action,
    ROUND(
        COALESCE(
            Duration,
            AVG(Duration) OVER (PARTITION BY Stage),
            AVG(Duration) OVER ()
        ), 2
    ) AS Duration
FROM CTE
WHERE row_num = 1;