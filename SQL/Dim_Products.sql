--Categorizing annual fee

CREATE VIEW Dim_Products AS
SELECT ProductID,
	ProductName,
	Category,
	AnnualFeeINR,
	CASE
		WHEN AnnualFeeINR = 0 THEN 'Free Tier'
		WHEN AnnualFeeINR > 0 AND AnnualFeeINR <= 500 THEN 'Low Fee'
		WHEN AnnualFeeINR > 500 THEN 'Premium Fee' 
		ELSE 'Uncategorized'
	END AS FeeCategory
FROM dbo.products;

