
-- Query 1: Transaction volume and value by type
-- Business question: Which transaction types contribute the
-- highest transaction volumes and total transaction values?

SELECT
    type,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_value,
    ROUND(AVG(amount), 2) AS average_value,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM transactions), 2
    ) AS volume_percentage

FROM transactions
GROUP BY type
ORDER BY total_value DESC;



-- Query 2: Fraud distribution by transaction type
-- Business question: Which transaction types have the
-- highest number and percentage of fraudulent transactions?

SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraudulent_transactions,
    ROUND(
        SUM(isFraud) * 100.0 / COUNT(*), 4
    ) AS fraud_rate_percentage

FROM transactions
GROUP BY type
ORDER BY fraud_rate_percentage DESC;



-- Query 3: High-value transaction analysis
-- Business question: How many transactions exceed the
-- overall average transaction amount, and what is their value?

SELECT
    type,
    COUNT(*) AS high_value_transactions,
    ROUND(SUM(amount), 2) AS total_high_value,
    ROUND(AVG(amount), 2) AS average_high_value

FROM transactions
WHERE amount > (
    SELECT AVG(amount)
    FROM transactions
)
GROUP BY type
ORDER BY high_value_transactions DESC;



-- Query 4: Repeated fraudulent recipient accounts
-- Business question: Which recipient accounts appear in
-- multiple fraudulent transactions?

SELECT
    a.account_id AS recipient_account,
    COUNT(t.transaction_id) AS fraud_transaction_count,
    ROUND(SUM(t.amount), 2) AS total_fraud_amount

FROM transactions t

JOIN accounts a
    ON t.recipient_id = a.account_id

WHERE t.isFraud = 1

GROUP BY a.account_id

HAVING COUNT(t.transaction_id) > 1

ORDER BY fraud_transaction_count DESC,
         total_fraud_amount DESC;



-- Query 5: Fraud detection system performance
-- Business question: How effectively does the existing
-- system flag fraudulent transactions?

SELECT
    CASE
        WHEN isFraud = 1 AND isFlaggedFraud = 1
            THEN 'True Positive'
        WHEN isFraud = 1 AND isFlaggedFraud = 0
            THEN 'False Negative'
        WHEN isFraud = 0 AND isFlaggedFraud = 1
            THEN 'False Positive'
        ELSE 'True Negative'
    END AS detection_result,

    COUNT(*) AS transaction_count

FROM transactions

GROUP BY detection_result
ORDER BY transaction_count DESC;



-- Query 6: Fraud activity over simulated time
-- Business question: At which simulated hours does
-- fraudulent transaction activity increase?

SELECT
    step,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraudulent_transactions,
    ROUND(
        SUM(isFraud) * 100.0 / COUNT(*), 4
    ) AS fraud_rate_percentage

FROM transactions

GROUP BY step
HAVING SUM(isFraud) > 0

ORDER BY fraudulent_transactions DESC
LIMIT 10;



-- Query 7: Comparing fraud activity across simulated hours
-- Business question: How does fraud activity change
-- between consecutive hours with recorded fraud?

WITH hourly_fraud AS (
    SELECT
        step,
        COUNT(*) AS total_transactions,
        SUM(isFraud) AS fraudulent_transactions
    FROM transactions
    GROUP BY step
    HAVING SUM(isFraud) > 0
),

fraud_comparison AS (
    SELECT
        step,
        total_transactions,
        fraudulent_transactions,

        LAG(fraudulent_transactions) OVER (
            ORDER BY step
        ) AS previous_fraud_count

    FROM hourly_fraud
)

SELECT
    step,
    total_transactions,
    fraudulent_transactions,
    previous_fraud_count,

    CASE
        WHEN previous_fraud_count IS NULL
            THEN 'First recorded fraud hour'
        WHEN fraudulent_transactions > previous_fraud_count
            THEN 'Fraud increased'
        WHEN fraudulent_transactions < previous_fraud_count
            THEN 'Fraud decreased'
        ELSE 'No change'
    END AS fraud_trend

FROM fraud_comparison
ORDER BY step
LIMIT 20;
