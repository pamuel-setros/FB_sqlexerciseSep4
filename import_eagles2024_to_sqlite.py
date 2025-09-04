import pandas as pd
import sqlite3

# File paths
csv_file = 'PHI_Eagles_2024.csv'
db_file = 'PHI_Eagles_2024.db'
table_name = 'eagles_plays'

# Read CSV
print('Reading CSV...')
df = pd.read_csv(csv_file)
print(f'Loaded {len(df)} rows.')

# Create SQLite DB and import data
print('Creating SQLite database and importing data...')
conn = sqlite3.connect(db_file)
df.to_sql(table_name, conn, if_exists='replace', index=False)
conn.close()
print(f'Data imported to {db_file} in table {table_name}.')
