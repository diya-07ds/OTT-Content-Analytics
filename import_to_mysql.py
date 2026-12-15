import pandas as pd
import mysql.connector
import getpass

# 1. Read the cleaned CSV file
import os

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
csv_path = os.path.join(BASE_DIR, "data", "cleaned", "netflix_cleaned.csv")

df = pd.read_csv(csv_path, dtype={"show_id": str})
print(f"CSV loaded: {len(df)} records")

# 2. Prepare the data
df = df.astype(object).where(pd.notna(df), None)

for i, value in enumerate(df["date_added"]):
    if value is not None:
        df.at[i, "date_added"] = pd.to_datetime(value).date()

records = list(df.itertuples(index=False, name=None))

# 3. Connect to MySQL
password = getpass.getpass("Enter your MySQL root password: ").strip()

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password=password,
    database="ott_analytics"
)

cursor = conn.cursor()

sql = """
INSERT INTO netflix_titles (
    show_id, type, title, director, cast, country,
    date_added, release_year, rating, duration,
    listed_in, description, duration_value, duration_unit
)
VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
"""

try:
    # 4. Import records in batches
    for start in range(0, len(records), 500):
        batch = records[start:start + 500]
        cursor.executemany(sql, batch)
        print(f"Prepared {min(start + 500, len(records))}/{len(records)}")

    # 5. Save all records
    conn.commit()

    # 6. Verify the saved records in the same connection
    cursor.execute("SELECT COUNT(*) FROM netflix_titles")
    total = cursor.fetchone()[0]

    print(f"\nRecords stored in MySQL: {total}")

    if total != len(df):
        raise RuntimeError(
            f"Expected {len(df)} records, but found {total}."
        )

    print("SUCCESS: All 8,807 records were imported and verified!")

except Exception as error:
    conn.rollback()
    print("\nImport failed. Changes from this run were rolled back.")
    print("Error:", error)

finally:
    cursor.close()
    conn.close()