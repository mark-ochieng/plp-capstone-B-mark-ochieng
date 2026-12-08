# Mobile Money Transaction Performance and Fraud Risk Analytics

## 1. Project Overview

This project analyses mobile money transaction performance and fraud risk using the PaySim synthetic mobile money transaction dataset.

The project investigates transaction patterns, transaction values, fraudulent activities, and the performance of an existing fraud detection mechanism.

It applies Python, SQL, SQLite, exploratory data analysis, statistical testing, and data visualisation to generate insights and practical recommendations.

**Important dataset disclaimer:** PaySim is a synthetic dataset. The results do not represent actual M-Pesa transactions, real Kenyan mobile money providers, or actual customer behaviour.

## 2. Project Objectives

1. Inspect and validate a large mobile money transaction dataset.
2. Clean and prepare transaction data for analysis.
3. Store transaction and account information in an SQLite database.
4. Analyse transaction volumes and values by transaction type.
5. Investigate fraud patterns and identify higher-risk transaction categories.
6. Evaluate the performance of the existing fraud detection mechanism.
7. Apply statistical tests to examine relationships and differences in the data.
8. Use SQL to answer business questions.
9. Communicate findings through stakeholder reports, charts, and a presentation.

## 3. Dataset Description

The project uses the PaySim synthetic mobile money transaction dataset.

Original dataset characteristics:

- Total transactions: 6,362,620
- Number of columns: 11
- Fraudulent transactions: 8,213
- Legitimate transactions: 6,354,407
- Missing values: 0
- Exact duplicate rows: 0

The dataset contains the following fields:

| Column | Description |
|---|---|
| step | Simulated time step |
| type | Transaction type |
| amount | Transaction amount |
| nameOrig | Sender account identifier |
| oldbalanceOrg | Sender balance before transaction |
| newbalanceOrig | Sender balance after transaction |
| nameDest | Recipient account identifier |
| oldbalanceDest | Recipient balance before transaction |
| newbalanceDest | Recipient balance after transaction |
| isFraud | Fraud label |
| isFlaggedFraud | Existing system fraud flag |

The step column represents simulated time, not actual calendar dates.

## 4. Tools and Technologies

- Python
- Google Colab
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SQLite
- SQL
- SciPy
- Jupyter Notebook
- python-docx
- python-pptx
- openpyxl

## 5. Project Structure

The project contains the following main directories:

- `data/raw/` – Original PaySim dataset.
- `data/processed/` – Cleaned CSV, cleaning log and SQLite database.
- `src/` – Python data-cleaning module.
- `notebooks/` – Four notebooks covering inspection, cleaning, EDA and statistical analysis.
- `sql/` – SQL business analysis queries.
- `reports/` – Executive summary, dashboard report, stakeholder presentation and Excel workbook.
- `figures/` – Five generated analytical charts.

Main notebooks:
1. `00_dataset_inspection.ipynb`
2. `01_cleaning.ipynb`
3. `02_eda.ipynb`
4. `03_analysis.ipynb`

## 6. Project Methodology

The project followed a structured data analytics workflow:

1. Dataset inspection and profiling.
2. Data quality validation and cleaning.
3. SQLite database development.
4. Exploratory data analysis.
5. Statistical hypothesis testing.
6. SQL-based business analysis.
7. Stakeholder reporting and recommendations.

## 7. Data Cleaning and Validation

The original dataset contained 6,362,620 records.

Validation covered:
- Missing values
- Exact duplicate records
- Negative transaction amounts
- Invalid transaction types
- Invalid fraud indicators
- Negative account balances
- Invalid simulated time steps

The dataset was processed in 32 chunks of 200,000 rows or fewer. All eight implemented validation checks passed, with zero review rows.

No records were removed because the checks did not identify records requiring removal.

## 8. Database Design

The SQLite database is named `paysim.db`.

It contains two principal tables:

**accounts**
- `account_id` – Primary key.

**transactions**
- `transaction_id` – Primary key.
- `sender_id` – Foreign key referencing `accounts.account_id`.
- `recipient_id` – Foreign key referencing `accounts.account_id`.
- Transaction type, amount, balances, simulated step and fraud indicators.

Database verification results:
- Transaction records: 6,362,620.
- Account records: 9,073,900.
- Foreign key violations: 0.

## 9. SQL Analysis

The SQL queries are stored in `sql/queries.sql`.

They investigate:
1. Transaction volume and value by type.
2. Fraud distribution by transaction type.
3. High-value transactions compared with the overall average.
4. Repeated fraudulent recipient accounts.
5. Fraud detection performance.
6. Fraud activity by simulated time step.
7. Changes in fraud activity across recorded fraud steps.

SQL techniques include:
- GROUP BY and aggregate functions.
- JOIN operations.
- HAVING conditions.
- CASE WHEN expressions.
- Common Table Expressions (CTEs).
- LAG window function.

## 10. Key Analytical Findings

### 10.1 Transaction Performance

- CASH_OUT recorded the highest transaction volume: 2,237,500 transactions (35.17%).
- TRANSFER contributed the largest share of total transaction value (42.41%).
- TRANSFER accounted for only 8.38% of transaction volume.
- The average TRANSFER amount was approximately 910,647.01.

### 10.2 Fraud Analysis

- Total fraudulent transactions: 8,213 (0.1291%).
- CASH_OUT fraud cases: 4,116.
- TRANSFER fraud cases: 4,097.
- No fraud cases were recorded in CASH_IN, PAYMENT or DEBIT.
- TRANSFER fraud rate: 0.7688%.
- CASH_OUT fraud rate: 0.1840%.

The TRANSFER fraud rate was approximately 4.18 times the CASH_OUT fraud rate.

### 10.3 Fraud Detection Performance

The existing system flagged only 16 of the 8,213 fraudulent transactions.

| Metric | Result |
|---|---:|
| True positives | 16 |
| False negatives | 8,197 |
| False positives | 0 |
| True negatives | 6,354,407 |
| Accuracy | 99.8712% |
| Precision | 100% |
| Recall | 0.1948% |
| Specificity | 100% |
| F1 score | 0.3889 |
| False negative rate | 99.8052% |

The high accuracy is misleading because the dataset is highly imbalanced. The very low recall indicates that the system missed nearly all fraudulent transactions.

### 10.4 Statistical Test Results

**Chi-square test**
- Chi-square statistic: 22,082.5357.
- Degrees of freedom: 4.
- P-value: less than 0.05.
- Cramér's V: 0.0589.

The analysis found a statistically significant association between transaction type and fraud labels, with a negligible overall effect size.

**Mann-Whitney U test**
- U statistic: 41,224,999,611.
- P-value: less than 0.05.
- Fraud median amount: 441,423.44.
- Legitimate median amount: 74,684.72.
- Absolute rank-biserial effect size: 0.5798.

The transaction amount distributions differed significantly between fraudulent and legitimate transactions.

Statistical significance does not establish causation. The reported p-values are expressed as less than 0.05 because the calculations displayed zero due to floating-point underflow.

## 11. Stakeholder Deliverables

The `reports/` directory contains four deliverables:

1. `executive_summary.docx` – Executive summary of the project, findings and recommendations.
2. `dashboard_visual_report.docx` – Five analytical charts with explanations and interpretations.
3. `stakeholder_presentation.pptx` – A 10-slide presentation of the project's findings and recommendations.
4. `stakeholder_summary.xlsx` – An Excel workbook containing six worksheets:
   - Executive KPIs
   - Transaction Type
   - Fraud Analysis
   - Detection Performance
   - Statistical Tests
   - Recommendations

The `figures/` directory contains:
- `transaction_volume.png`
- `transaction_value.png`
- `fraud_by_type.png`
- `fraud_detection_performance.png`
- `fraud_timeline.png`

## 12. Business Recommendations

1. Improve fraud detection recall to reduce the number of missed fraudulent transactions.
2. Prioritise monitoring of CASH_OUT and TRANSFER transactions.
3. Evaluate fraud detection systems using recall, precision, F1 score and false-negative rate, rather than accuracy alone.
4. Use transaction amount as one risk indicator, not as a standalone fraud decision.
5. Investigate account balance discrepancies and strengthen transaction validation.
6. Validate these findings using authorised real-world transaction data before operational decisions.
7. Use reliable calendar timestamps for real-world fraud trend monitoring.

## 13. How to Run the Project

### Prerequisites

Install Python and the required libraries. The project was developed primarily in Google Colab.

### Setup

1. Obtain the PaySim dataset from its original source.
2. Place the original CSV file in `data/raw/`.
3. Open Google Colab and connect Google Drive.
4. Access the project directory.
5. Run the notebooks in the following order:

   - `00_dataset_inspection.ipynb`
   - `01_cleaning.ipynb`
   - `02_eda.ipynb`
   - `03_analysis.ipynb`

6. Execute the SQL statements in `sql/queries.sql` using the SQLite database generated during the workflow.

The database and processed files can be regenerated by following the notebook workflow. The existing processed files and database are not required to be committed to GitHub if repository size limits make that impractical.

## 14. Project Limitations

- PaySim is synthetic data, not actual M-Pesa or Kenyan mobile money provider data.
- The simulated step field does not represent real calendar dates or timestamps.
- Fraud labels and existing detection flags are part of the simulation.
- The dataset is highly imbalanced, with fraudulent transactions representing approximately 0.1291% of records.
- Statistical association and differences do not prove causation.
- Findings require validation using authorised real-world data before operational application.

## 15. Conclusion

This project demonstrates an end-to-end data analytics workflow, covering data inspection, validation, cleaning, database development, exploratory data analysis, statistical testing, SQL analysis and stakeholder communication.

The findings highlight the importance of understanding transaction behaviour, monitoring higher-risk transaction categories and evaluating fraud detection systems using appropriate performance metrics.

The project also demonstrates how analytical findings can be translated into practical recommendations while acknowledging data limitations.

---

**Project:** Mobile Money Transaction Performance and Fraud Risk Analytics

**Dataset:** PaySim Synthetic Mobile Money Transactions

**Repository:** plp-capstone-B-mark-ochieng

## Project Links and Author

- **GitHub Repository:** [plp-capstone-B-mark-ochieng](https://github.com/mark-ochieng/plp-capstone-B-mark-ochieng)
- **Author:** John Mark Ochieng
- **Programme:** Power Learn Project (PLP) — Data Analytics
- **Track:** Track B — Fintech and Mobile Money

## Stakeholder Deliverables

The completed stakeholder reports are available in the `reports/` directory:

1. [Executive Summary (PDF)](reports/executive_summary.pdf)
2. [Visual Report (PDF)](reports/visual_report.pdf)
3. [Stakeholder Presentation (PDF)](reports/slides.pdf)
4. [Stakeholder Summary (Excel)](reports/stakeholder_summary.xlsx)

The presentation contains a maximum of 10 slides. The visual report provides the supporting analytical charts and findings.

