import pandas as pd


def clean_transactions(df):
    """
    Validate PaySim transaction data and return:
    1. A copy of the dataset
    2. A cleaning and validation log

    Records are preserved unless a future cleaning
    decision is supported by evidence.
    """

    cleaning_log = []

    required_columns = [
        "step", "type", "amount", "nameOrig",
        "oldbalanceOrg", "newbalanceOrig",
        "nameDest", "oldbalanceDest", "newbalanceDest",
        "isFraud", "isFlaggedFraud"
    ]

    # 1. Required columns
    missing_columns = [
        col for col in required_columns
        if col not in df.columns
    ]

    if missing_columns:
        raise ValueError(f"Missing columns: {missing_columns}")

    cleaning_log.append({
        "check": "Required columns",
        "result": "Passed",
        "details": "All required columns are present."
    })

    # 2. Missing values
    missing_values = int(df[required_columns].isna().sum().sum())

    cleaning_log.append({
        "check": "Missing values",
        "result": "Passed" if missing_values == 0 else "Review",
        "details": f"{missing_values} missing values found."
    })

    # 3. Exact duplicate rows
    duplicates = int(df.duplicated().sum())

    cleaning_log.append({
        "check": "Duplicate rows",
        "result": "Passed" if duplicates == 0 else "Review",
        "details": f"{duplicates} duplicate rows found."
    })

    # 4. Negative transaction amounts
    negative_amounts = int((df["amount"] < 0).sum())

    cleaning_log.append({
        "check": "Transaction amounts",
        "result": "Passed" if negative_amounts == 0 else "Review",
        "details": f"{negative_amounts} negative amounts found."
    })

    # 5. Valid transaction types
    valid_types = ["PAYMENT", "CASH_OUT", "CASH_IN",
                   "TRANSFER", "DEBIT"]

    invalid_types = int((~df["type"].isin(valid_types)).sum())

    cleaning_log.append({
        "check": "Transaction types",
        "result": "Passed" if invalid_types == 0 else "Review",
        "details": f"{invalid_types} invalid transaction types found."
    })

    # 6. Valid fraud indicators
    invalid_fraud = int((~df["isFraud"].isin([0, 1])).sum())
    invalid_flags = int((~df["isFlaggedFraud"].isin([0, 1])).sum())

    cleaning_log.append({
        "check": "Fraud indicators",
        "result": "Passed" if invalid_fraud == 0 and invalid_flags == 0 else "Review",
        "details": (
            f"{invalid_fraud} invalid fraud values; "
            f"{invalid_flags} invalid flag values."
        )
    })

    # 7. Negative balances
    balance_columns = [
        "oldbalanceOrg", "newbalanceOrig",
        "oldbalanceDest", "newbalanceDest"
    ]

    negative_balances = int(
        (df[balance_columns] < 0).sum().sum()
    )

    cleaning_log.append({
        "check": "Account balances",
        "result": "Passed" if negative_balances == 0 else "Review",
        "details": f"{negative_balances} negative balance values found."
    })

    # 8. Valid transaction steps
    invalid_steps = int((df["step"] <= 0).sum())

    cleaning_log.append({
        "check": "Transaction steps",
        "result": "Passed" if invalid_steps == 0 else "Review",
        "details": f"{invalid_steps} invalid steps found."
    })

    # Preserve all original records
    cleaned_df = df.copy()

    return cleaned_df, pd.DataFrame(cleaning_log)