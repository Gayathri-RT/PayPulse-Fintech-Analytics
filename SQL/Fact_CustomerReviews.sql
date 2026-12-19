CREATE VIEW dbo.Fact_CustomerReviews AS
SELECT 
    ReviewID,
    CustomerID,
    ProductID,
    CAST(ReviewDate AS DATE) AS ReviewDate,
    Rating,
    REPLACE(TRIM(ReviewText), '  ', ' ') AS ReviewText
FROM dbo.customer_reviews;
