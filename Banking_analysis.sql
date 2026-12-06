-- Create a dedicated database for our banking
-- customer complaints analytics project.

CREATE DATABASE banking_complaints;

USE banking_complaints;

-- Confirm that we are working in the correct database.

SELECT DATABASE();

USE banking_complaints;

-- Check how many complaint records were imported.
SELECT COUNT(*) AS total_records
FROM complaints;

describe complaints;

-- Count complaints for each banking product and rank products from highest to lowest complaint volume.

SELECT
    Product,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY Product
ORDER BY total_complaints DESC;

SELECT Month, COUNT(*) AS Total_complaint_per_month
FROM complaints
GROUP BY month 
ORDER BY month asc;

select * from complaints;

-- Which 10 companies received the highest number of complaints?
SELECT company , COUNT(company) AS top_10_companies
FROM complaints
GROUP BY company 
ORDER BY top_10_companies DESC
LIMIT 10;


-- What are the most common problems customers report?
SELECT Issue , COUNT(*) AS top_10_issues
FROM complaints
GROUP BY Issue
ORDER BY top_10_issues DESC
LIMIT 10;

-- Which 10 companies have the highest number of complaints?

SELECT company , COUNT(*) AS top_10_complaints
FROM complaints
GROUP BY company
ORDER BY top_10_complaints DESC
LIMIT 10;

-- How many complaints were submitted through each channel
SELECT `Submitted via` , COUNT(*) AS channel
FROM complaints
GROUP BY `Submitted via`
ORDER BY channel desc;

select * from complaints;

-- How many complaints received a timely response (Yes) versus an untimely response (No)?
SELECT `Timely response?`, COUNT(*) AS total_response
FROM complaints
GROUP BY `Timely response?`
ORDER BY total_response DESC;

-- How many complaints fall into each Company response to consumer category?
SELECT `Company response to consumer` , COUNT(*) AS complaint
FROM complaints
GROUP BY `Company response to consumer`
ORDER BY complaint DESC;

-- For each product, how many complaints received a timely response (Yes) and how many received an untimely response (No)?
SELECT Product, `Timely response?` , COUNT(*) AS Total
FROM complaints
GROUP BY Product , `Timely response?`
ORDER BY Product desc;

-- Which companies have the highest number of untimely responses?
SELECT company , COUNT(*) AS untimely_responses
FROM complaints
WHERE `Timely response?` = 'No'
GROUP BY company 
ORDER BY untimely_responses DESC
LIMIT 10;

-- Compare untimely complaints with each company's total complaints to calculate its untimely response percentage.

SELECT
    Company,
    COUNT(*) AS total_complaints,
    SUM(CASE WHEN `Timely response?` = 'No' THEN 1 ELSE 0 END)
        AS untimely_complaints,
    ROUND(
        SUM(CASE WHEN `Timely response?` = 'No' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS untimely_percentage
FROM complaints
GROUP BY Company
HAVING COUNT(*) >= 100
ORDER BY untimely_percentage DESC
LIMIT 10;

-- Identify states with the highest complaint volume and calculate each state's share of all complaints.

SELECT
    State,
    COUNT(*) AS total_complaints,
    ROUND(COUNT(*) * 100.0 /
          (SELECT COUNT(*) FROM complaints), 2) AS complaint_percentage
FROM complaints
WHERE State <> 'Unknown'
GROUP BY State
ORDER BY total_complaints DESC
LIMIT 10;

-- Identify monthly complaint patterns and changes in volume.

SELECT
    MONTH(`Date received`) AS complaint_month,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY MONTH(`Date received`)
ORDER BY complaint_month;

-- Display monthly complaint trends using readable month names.

SELECT
    MONTHNAME(`Date received`) AS complaint_month,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY MONTH(`Date received`), MONTHNAME(`Date received`)
ORDER BY MONTH(`Date received`);

-- Compare monthly complaint volumes across financial products.

SELECT
    MONTHNAME(`Date received`) AS complaint_month,
    Product,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY
    MONTH(`Date received`),
    MONTHNAME(`Date received`),
    Product
ORDER BY
    MONTH(`Date received`),
    total_complaints DESC;
    
    -- Compare the average date difference across financial products.

SELECT
    Product,
    ROUND(AVG(`Response Days`), 2) AS avg_response_days
FROM complaints
GROUP BY Product
ORDER BY avg_response_days DESC;

-- Identify companies with the highest average date difference, considering only companies with at least 100 complaints.

SELECT
    Company,
    COUNT(*) AS total_complaints,
    ROUND(AVG(`Response Days`), 2) AS avg_date_difference_days
FROM complaints
GROUP BY Company
HAVING COUNT(*) >= 100
ORDER BY avg_date_difference_days DESC
LIMIT 10;

-- Compare monthly complaint volumes across products.

SELECT
    MONTH(`Date received`) AS month_number,
    MONTHNAME(`Date received`) AS month_name,
    Product,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY
    MONTH(`Date received`),
    MONTHNAME(`Date received`),
    Product
ORDER BY
    month_number,
    Product;
    
-- Identify the most common customer problems within each product.

WITH product_issues AS (
    SELECT
        Product,
        Issue,
        COUNT(*) AS total_complaints,
        DENSE_RANK() OVER (
            PARTITION BY Product
            ORDER BY COUNT(*) DESC
        ) AS issue_rank
    FROM complaints
    GROUP BY Product, Issue
)
SELECT
    Product,
    Issue,
    total_complaints,
    issue_rank
FROM product_issues
WHERE issue_rank <= 5
ORDER BY Product, issue_rank;

-- Create a final summary of complaint volume and recorded response metrics.

SELECT
    COUNT(*) AS total_complaints,
    COUNT(DISTINCT Company) AS total_companies,

    SUM(CASE
        WHEN `Timely response?` = 'Yes' THEN 1
        ELSE 0
    END) AS timely_complaints,

    SUM(CASE
        WHEN `Timely response?` = 'No' THEN 1
        ELSE 0
    END) AS untimely_complaints,

    ROUND(
        SUM(CASE
            WHEN `Timely response?` = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS timely_percentage,

    ROUND(AVG(`Response Days`), 2) AS avg_date_difference_days

FROM complaints;
