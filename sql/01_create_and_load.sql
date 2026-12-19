-- 01_create_and_load.sql
-- Create the raw table and load the Kaggle CSV into MySQL 8.
-- Source: Bank Marketing Dataset, Janio Martinez Bachmann, Kaggle (CC0).
-- Original study: Moro, Cortez and Rita (2014), "A Data-Driven Approach to Predict
-- the Success of Bank Telemarketing", Decision Support Systems.

CREATE DATABASE IF NOT EXISTS bank;
USE bank;

DROP TABLE IF EXISTS bank_raw;

CREATE TABLE bank_raw (
    age        INT,
    job        VARCHAR(20),
    marital    VARCHAR(10),
    education  VARCHAR(10),
    `default`  VARCHAR(3),     -- has credit in default? (backticks: DEFAULT is a reserved word)
    balance    INT,            -- average yearly balance
    housing    VARCHAR(3),     -- has a housing loan?
    loan       VARCHAR(3),     -- has a personal loan?
    contact    VARCHAR(10),    -- how the customer was called
    day        INT,            -- day of month of the last call
    month      VARCHAR(3),     -- month of the last call
    duration   INT,            -- length of the last call, in seconds
    campaign   INT,            -- calls to this customer in this campaign
    pdays      INT,            -- days since a call in an earlier campaign (-1 = never called)
    previous   INT,            -- calls in earlier campaigns
    poutcome   VARCHAR(10),    -- result of the earlier campaign
    deposit    VARCHAR(3)      -- did the customer open a term deposit?
);

-- Turn on local_infile first if needed:  SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'data/raw/bank.csv'
INTO TABLE bank_raw
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

-- Expect 11,162 rows.
SELECT COUNT(*) AS rows_loaded FROM bank_raw;
