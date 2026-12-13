-- Checking for duplicate listing IDs

SELECT listing_id, COUNT(*) AS Duplicate_Count
FROM AirBnb.Listings
GROUP BY listing_id
HAVING COUNT(*) > 1
ORDER BY Duplicate_Count DESC;

 --Checking for missing values

DECLARE @ColumnName NVARCHAR(128);
DECLARE @SQL NVARCHAR(MAX);

CREATE TABLE #MissingValues (
    Column_Name NVARCHAR(128),
    Missing_Values INT
);

DECLARE ColumnCursor CURSOR FOR
SELECT name
FROM sys.columns
WHERE object_id = OBJECT_ID('Airbnb.Listings');

OPEN ColumnCursor;

FETCH NEXT FROM ColumnCursor INTO @ColumnName;

WHILE @@FETCH_STATUS = 0
BEGIN
    SET @SQL = 
        'INSERT INTO #MissingValues
         SELECT ''' + REPLACE(@ColumnName, '''', '''''') + ''',
         COUNT(*) 
         FROM Airbnb.Listings
         WHERE ' + QUOTENAME(@ColumnName) + ' IS NULL;';

    EXEC sp_executesql @SQL;

    FETCH NEXT FROM ColumnCursor INTO @ColumnName;
END;

CLOSE ColumnCursor;
DEALLOCATE ColumnCursor;

SELECT *
FROM #MissingValues
ORDER BY Missing_Values DESC;

DROP TABLE #MissingValues;

--Checking for blank values


CREATE TABLE #BlankValues (
    Column_Name NVARCHAR(128),
    Blank_Count INT
);

DECLARE ColumnCursor CURSOR FOR
SELECT name
FROM sys.columns
WHERE object_id = OBJECT_ID('Airbnb.Listings')
AND system_type_id IN (167, 175, 231, 239);

OPEN ColumnCursor;

FETCH NEXT FROM ColumnCursor INTO @ColumnName;

WHILE @@FETCH_STATUS = 0
BEGIN
    SET @SQL =
        'INSERT INTO #BlankValues
         SELECT ''' + REPLACE(@ColumnName, '''', '''''') + ''',
         COUNT(*)
         FROM Airbnb.Listings
         WHERE ' + QUOTENAME(@ColumnName) +
         ' IS NOT NULL
         AND LTRIM(RTRIM(' + QUOTENAME(@ColumnName) + ')) = '''';';

    EXEC sp_executesql @SQL;

    FETCH NEXT FROM ColumnCursor INTO @ColumnName;
END;

CLOSE ColumnCursor;
DEALLOCATE ColumnCursor;

SELECT *
FROM #BlankValues
ORDER BY Blank_Count DESC;

DROP TABLE #BlankValues;

--Checking unusual prices

SELECT
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price,
    AVG(CAST(price AS FLOAT)) AS Average_Price, 
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN price = 0 THEN 1 ELSE 0 END) AS Zero_Prices
FROM AirBnb.Listings;

--Checking zero price listings

SELECT listing_id, name, city, 
property_type, room_type, accommodates, price
FROM AirBnb.Listings
WHERE price = 0
order by CITY;

--Checking for zero-price listings and accomodation capacity

SELECT
    city,
    property_type,
    room_type,
    COUNT(*) AS Zero_Price_Listings,
    SUM(CASE
        WHEN accommodates = 0 THEN 1
        ELSE 0
    END) AS Zero_Accommodation_Count
FROM Airbnb.Listings
WHERE price = 0
GROUP BY
    city,
    property_type,
    room_type
ORDER BY Zero_Price_Listings DESC;

--Checking if pattern occurs across all 113 zero-price listings

SELECT
    COUNT(*) AS Total_Zero_Price_Listings,
    SUM(CASE WHEN accommodates = 0 THEN 1 ELSE 0 END)
        AS Zero_Accommodation,
    SUM(CASE WHEN accommodates > 0 THEN 1 ELSE 0 END)
        AS Positive_Accommodation
FROM Airbnb.Listings
WHERE price = 0;

--Investigating the 28 positive accomodation capacity in zero price listings

SELECT
    listing_id,
    name,
    city,
    property_type,
    room_type,
    accommodates,
    price
FROM Airbnb.Listings
WHERE price = 0
  AND accommodates > 0
ORDER BY city;

--Checking accomodation capacity across the entire dataset

SELECT
    COUNT(*) AS Total_Listings,
    SUM(CASE WHEN accommodates = 0 THEN 1 ELSE 0 END)
        AS Zero_Accommodation,
    SUM(CASE WHEN accommodates > 0 THEN 1 ELSE 0 END)
        AS Positive_Accommodation
FROM Airbnb.Listings;

--

SELECT COLUMN_NAME,
DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'AirBnb'
AND TABLE_NAME = 'Listings'
ORDER BY ORDINAL_POSITION;

--

SELECT
    COUNT(*) AS Total_Listings,
    COUNT(review_scores_rating) AS Listings_With_Rating,
    MIN(TRY_CONVERT(FLOAT, review_scores_rating)) AS Minimum_Rating,
    MAX(TRY_CONVERT(FLOAT, review_scores_rating)) AS Maximum_Rating,
    AVG(TRY_CONVERT(FLOAT, review_scores_rating)) AS Average_Rating
FROM AirBnb.Listings;