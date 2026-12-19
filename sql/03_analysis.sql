-- 03_analysis.sql
-- Who says yes, and when do extra calls stop paying off?
-- "converted" = opened a term deposit.

USE bank;

-- Q1. Do more calls help? Conversion by number of calls in this campaign.
SELECT
    CASE
        WHEN calls_this_campaign = 1  THEN '1. 1 call'
        WHEN calls_this_campaign = 2  THEN '2. 2 calls'
        WHEN calls_this_campaign = 3  THEN '3. 3 calls'
        WHEN calls_this_campaign <= 5 THEN '4. 4-5 calls'
        WHEN calls_this_campaign <= 10 THEN '5. 6-10 calls'
        ELSE '6. 11+ calls'
    END                                    AS calls_made,
    COUNT(*)                               AS customers,
    ROUND(100 * AVG(converted), 1)         AS conversion_pct
FROM calls
GROUP BY calls_made
ORDER BY calls_made;

-- Q2. Does an earlier success predict a new one?
SELECT
    past_outcome,
    COUNT(*)                               AS customers,
    ROUND(100 * AVG(converted), 1)         AS conversion_pct
FROM calls
GROUP BY past_outcome
ORDER BY conversion_pct DESC;

-- Q3. Calls vs results by month: is the team calling at the right time?
SELECT
    month,
    COUNT(*)                                                     AS customers,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)           AS pct_of_calls,
    ROUND(100 * AVG(converted), 1)                               AS conversion_pct
FROM calls
GROUP BY month
ORDER BY customers DESC;

-- Q4. Who converts? Age bands.
SELECT
    age_band,
    COUNT(*)                               AS customers,
    ROUND(100 * AVG(converted), 1)         AS conversion_pct
FROM calls
GROUP BY age_band
ORDER BY age_band;

-- Q5. Who converts? Jobs, ranked.
SELECT
    job,
    COUNT(*)                                                AS customers,
    ROUND(100 * AVG(converted), 1)                          AS conversion_pct,
    RANK() OVER (ORDER BY AVG(converted) DESC)              AS conversion_rank
FROM calls
GROUP BY job
ORDER BY conversion_rank;

-- Q6. Existing loans and balance.
SELECT 'Housing loan' AS factor, has_housing_loan AS value, COUNT(*) AS customers,
       ROUND(100 * AVG(converted), 1) AS conversion_pct
FROM calls GROUP BY has_housing_loan
UNION ALL
SELECT 'Personal loan', has_personal_loan, COUNT(*), ROUND(100 * AVG(converted), 1)
FROM calls GROUP BY has_personal_loan
UNION ALL
SELECT 'Balance',
       CASE WHEN balance <= 0 THEN '1. 0 or less'
            WHEN balance <= 1000 THEN '2. 1-1,000'
            WHEN balance <= 5000 THEN '3. 1,001-5,000'
            ELSE '4. Over 5,000' END,
       COUNT(*), ROUND(100 * AVG(converted), 1)
FROM calls
GROUP BY CASE WHEN balance <= 0 THEN '1. 0 or less'
              WHEN balance <= 1000 THEN '2. 1-1,000'
              WHEN balance <= 5000 THEN '3. 1,001-5,000'
              ELSE '4. Over 5,000' END
ORDER BY factor, value;

-- Q7. Contact method.
SELECT
    contact,
    COUNT(*)                               AS customers,
    ROUND(100 * AVG(converted), 1)         AS conversion_pct
FROM calls
GROUP BY contact
ORDER BY conversion_pct DESC;

-- Q8. Call length vs result. Note: call length is only known AFTER the call,
--     so it can't be used to choose who to call. It does show that a real
--     conversation matters.
SELECT
    CASE
        WHEN call_seconds < 120 THEN '1. Under 2 min'
        WHEN call_seconds < 300 THEN '2. 2-5 min'
        WHEN call_seconds < 600 THEN '3. 5-10 min'
        ELSE '4. 10+ min'
    END                                    AS call_length,
    COUNT(*)                               AS customers,
    ROUND(100 * AVG(converted), 1)         AS conversion_pct
FROM calls
GROUP BY call_length
ORDER BY call_length;
