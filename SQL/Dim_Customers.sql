--Enriching customers data with geography data
--Categorizing Age into demographic groups

CREATE VIEW dbo.Dim_Customers AS
SELECT c.CustomerID,
	c.CustomerName,
	c.Email,
	c.Gender,
	c.Age,
	Case 
		WHEN AGE < 25 THEN 'GEN Z'
		WHEN AGE BETWEEN 25 AND 35 THEN 'Young Professional'
		WHEN AGE BETWEEN 36 AND 45 THEN 'Mid-Career'
		Else 'Experienced'
	END AS AgeGroup,
	c.AccountSegment,
	g.City,
	g.State
FROM dbo.Customers c
LEFT JOIN dbo.Geography g
ON c.GeographyID = g.GeographyID;