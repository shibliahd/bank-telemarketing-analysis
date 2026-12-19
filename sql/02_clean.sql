-- 02_clean.sql
-- Check data quality, then build a clean table with easy-to-use columns.

USE bank;

-- 1. Blanks (expect 0).
SELECT
    SUM(age IS NULL) AS null_age,
    SUM(job IS NULL) AS null_job,
    SUM(deposit IS NULL) AS null_deposit
FROM bank_raw;

-- 2. "unknown" values: kept, but counted so we know how much is missing.
SELECT
    SUM(job = 'unknown')       AS unknown_job,
    SUM(education = 'unknown') AS unknown_education,
    SUM(contact = 'unknown')   AS unknown_contact,
    SUM(poutcome = 'unknown')  AS unknown_past_outcome
FROM bank_raw;

-- 3. Value ranges: any impossible ages or call counts?
SELECT MIN(age), MAX(age), MIN(campaign), MAX(campaign), MIN(duration), MAX(duration)
FROM bank_raw;

-- 4. How balanced is the outcome?
SELECT deposit, COUNT(*) AS customers, ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM bank_raw), 1) AS pct
FROM bank_raw
GROUP BY deposit;

-- 5. Clean table.
DROP TABLE IF EXISTS calls;

CREATE TABLE calls AS
SELECT
    age,
    CASE
        WHEN age < 25 THEN '1. 18-24'
        WHEN age < 35 THEN '2. 25-34'
        WHEN age < 45 THEN '3. 35-44'
        WHEN age < 55 THEN '4. 45-54'
        WHEN age < 65 THEN '5. 55-64'
        ELSE '6. 65+'
    END                                             AS age_band,
    job,
    marital,
    education,
    balance,
    housing                                         AS has_housing_loan,
    loan                                            AS has_personal_loan,
    contact,
    month,
    duration                                        AS call_seconds,
    campaign                                        AS calls_this_campaign,
    CASE WHEN pdays = -1 THEN 0 ELSE 1 END          AS called_before,
    poutcome                                        AS past_outcome,
    CASE WHEN deposit = 'yes' THEN 1 ELSE 0 END     AS converted
FROM bank_raw;

SELECT COUNT(*) AS clean_rows FROM calls;
