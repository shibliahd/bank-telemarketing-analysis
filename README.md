# Bank Telemarketing Analysis

**📊 [Live interactive dashboard](https://shibliahd.github.io/dashboards/bank/)**: filter the data and hover any chart.

A Portuguese bank phoned customers to sell a term deposit. Who said yes, and when did extra calls stop paying off? I worked in sales for years, so this is a question about sales effort: where to spend the team's time.

**Tools:** MySQL (CASE bands, `RANK()`, `SUM() OVER`, `UNION ALL`) · Python for charts

**Data:** 11,162 customers called during a telemarketing campaign

---

## Key findings

1. **Every extra call converts less.** One call converts **53.4%** of customers. By 6–10 calls it's **31.4%**, and at 11+ calls it's **22.4%**. After about 3 calls, the team's time is better spent on new leads.
2. **Past "yes" customers say yes again 91.3% of the time,** against **40.7%** for people never called before. This is the best list to call first.
3. **May gets the most calls and the worst results.** It holds **25.3%** of all calls but converts only **32.8%**. March, September, October and December convert **82–91%**, but together get under **10%** of calls.
4. **The youngest and oldest convert best.** Ages 18–24 convert at **73.4%** and 65+ at **80.2%**, against about **42%** for ages 35–54. By job, students (**74.7%**) and retired people (**66.3%**) lead.
5. **Existing loans hold people back.** Customers with a housing loan convert at **36.6%** vs **57.0%** without one. A personal loan gives **33.2%** vs **49.5%**.
6. **Unknown contact details hurt.** Customers with no recorded contact type convert at **22.6%**, against **54.3%** for mobile.

![Calls made](images/calls.png)

![Past outcome](images/past_outcome.png)

![Months](images/months.png)

![Age](images/age.png)

## What I'd recommend

- **Cap calls at 3 per customer** and move the time to fresh leads.
- **Call past "yes" customers first,** then students, retirees and customers without loans.
- **Spread calls across the year.** May is overloaded, and the quiet months convert far better.
- **Clean up contact data** before the next campaign.

---

## Important caveat

This Kaggle version is a **balanced sample**: about half the customers said yes (47.4%). In the original bank data, far fewer people said yes, so the real conversion rates are lower. **Compare the groups to each other, not to real-world rates.** The patterns hold, but the levels are inflated.

Call length also shows a huge effect (under 2 min: **9.0%**, 10+ min: **85.1%**). But call length is only known after the call, so it can't be used to decide who to call. I kept it out of the recommendations for that reason.

## Business questions

1. Do more calls lead to more sales?
2. Does a past "yes" predict a new one?
3. Are calls spread across the right months?
4. Which ages and jobs convert best?
5. Do existing loans or low balances lower the chance of a yes?
6. Does the contact method matter?

## Data

| | |
|---|---|
| Source | [Bank Marketing Dataset](https://www.kaggle.com/datasets/janiobachmann/bank-marketing-dataset) by Janio Martinez Bachmann, Kaggle |
| Original study | Moro, Cortez and Rita (2014), *A Data-Driven Approach to Predict the Success of Bank Telemarketing*, Decision Support Systems |
| License | CC0: Public Domain |
| Rows | 11,162 (no blanks, no duplicates) |
| One row is | One customer and the result of the calls to them |

## How I did it

1. **Load** – Loaded the CSV into MySQL. `default` is a reserved word, so it needs backticks. ([sql/01_create_and_load.sql](sql/01_create_and_load.sql))
2. **Check and clean** – Found no blanks or duplicates. Counted the "unknown" values: 2,346 contact types and 8,326 past outcomes (mostly people never called before). Checked that the outcome is balanced. Built a clean table with age bands, a "called before" flag and a 1/0 conversion column. ([sql/02_clean.sql](sql/02_clean.sql))
3. **Analyze** – Conversion rates by group, `SUM() OVER` for each month's share of calls, and `RANK()` to rank jobs. ([sql/03_analysis.sql](sql/03_analysis.sql))

## Project files

```
bank-telemarketing-analysis/
├── data/raw/      original Kaggle file
├── sql/           load, clean and analysis queries (MySQL 8)
├── images/        charts used in this README
└── docs/          data dictionary
```

## What's next

- A simple Python model (logistic regression) to score which leads to call first.

---

**About me:** I'm Shibli Ahmed. I spent 7+ years in brand and sales (KTM, Royal Enfield, JTI), and I'm finishing an MBA in MIS. See my other projects at [github.com/shibliahd](https://github.com/shibliahd).
