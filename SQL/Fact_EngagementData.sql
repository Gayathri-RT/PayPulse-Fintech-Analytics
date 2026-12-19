--Checking for discrepancies

SELECT ContentType, COUNT(*)
FROM dbo.engagement_data
GROUP BY ContentType

--Seperating Views and clicks
--Checking for impossible clicks > views

CREATE VIEW Fact_EngagementData AS
SELECT EngagementID,
	CampaignID,
	ProductID,
	REPLACE(UPPER(LEFT(TRIM(ContentType),1)) + SUBSTRING(TRIM(ContentType),2,LEN(TRIM(ContentType))),
	'Socialmedia','Social Media') AS ContentType,
	CAST(LEFT(ViewsClicksCombined,CHARINDEX('-',ViewsClicksCombined)-1)AS INT) AS Views,
	CAST(RIGHT(ViewsClicksCombined,LEN(ViewsClicksCombined)-CHARINDEX('-',ViewsClicksCombined)) AS INT) AS Clicks,
	EngagementDate AS Date
FROM dbo.engagement_data
WHERE 
	CAST(LEFT(ViewsClicksCombined,CHARINDEX('-',ViewsClicksCombined)-1)AS INT) >=
	CAST(RIGHT(ViewsClicksCombined,LEN(ViewsClicksCombined)-CHARINDEX('-',ViewsClicksCombined)) AS INT);



--Altering the view

ALTER VIEW dbo.Fact_EngagementData AS

SELECT
    EngagementID,
    CampaignID,
    ProductID,
    REPLACE(
        UPPER(LEFT(TRIM(ContentType),1)) +
        SUBSTRING(TRIM(ContentType),2,LEN(TRIM(ContentType))),
        'Socialmedia','Social Media'
    ) AS ContentType,

    CAST(LEFT(ViewsClicksCombined,
        CHARINDEX('-',ViewsClicksCombined)-1) AS INT) AS Views,

    CAST(RIGHT(ViewsClicksCombined,
        LEN(ViewsClicksCombined)-CHARINDEX('-',ViewsClicksCombined)) AS INT) AS Clicks,

    EngagementDate AS Date

FROM dbo.engagement_data

WHERE
    CAST(LEFT(ViewsClicksCombined,
        CHARINDEX('-',ViewsClicksCombined)-1) AS INT)
    >=
    CAST(RIGHT(ViewsClicksCombined,
        LEN(ViewsClicksCombined)-CHARINDEX('-',ViewsClicksCombined)) AS INT)

    AND LOWER(REPLACE(TRIM(ContentType), ' ', '')) <> 'newsletter';
