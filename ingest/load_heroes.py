import os
import psycopg
import requests
from dotenv import load_dotenv
from psycopg.types.json import Jsonb

load_dotenv()

url = "https://api.deadlock-api.com/v1/assets/heroes"
response = requests.get(url, timeout=30)
response.raise_for_status()
heroes = response.json()

with psycopg.connect(
    host="localhost",
    dbname="deadlock",
    user="postgres",
    password=os.environ["DB_PASSWORD"],
) as conn:
    conn.execute("INSERT INTO raw.heroes (data) VALUES (%s)", (Jsonb(heroes),))

print("Загружено героев:", len(heroes))
print("Поля:", list(heroes[0].keys()))