import requests

url = "https://api.deadlock-api.com/v1/assets/heroes"
response = requests.get(url, timeout=30)
response.raise_for_status()
heroes = response.json()
print(len(heroes))
print(heroes[0])