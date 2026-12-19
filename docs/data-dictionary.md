# Data dictionary

Table `calls` (built in `sql/02_clean.sql`). One row = one customer.

| Field | Meaning |
|---|---|
| age | Age in years |
| age_band | 18-24, 25-34, 35-44, 45-54, 55-64, 65+ |
| job | Job type (12 values, including "unknown") |
| marital | married, single, divorced |
| education | primary, secondary, tertiary, unknown |
| balance | Average yearly account balance (can be negative) |
| has_housing_loan | yes / no |
| has_personal_loan | yes / no |
| contact | cellular, telephone, unknown |
| month | Month of the last call |
| call_seconds | Length of the last call. Only known after the call |
| calls_this_campaign | Calls made to this customer in this campaign |
| called_before | 1 if called in an earlier campaign (raw pdays was not -1) |
| past_outcome | Result of the earlier campaign: success, failure, other, unknown |
| converted | 1 if the customer opened a term deposit |

**Not carried into the clean table:** `default` (only 168 "yes"), `day`, `pdays` (replaced by called_before), `previous`.
