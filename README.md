# Separate a missing glaze choice

**Craft pottery** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#2909) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#separate-a-missing-glaze-choice)

**Is clear glaze the same as no decision?** A potter can finish a clear plate, but needs to call back about a bowl whose glaze was never chosen. An empty field carries a useful warning.

Picture three order slips. Blue and clear both name a real finish. A blank space means the choice is still missing.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-separate-a-missing-glaze-choice.git
cd example-separate-a-missing-glaze-choice
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | glaze | pieces |
| --- | --- | --- |
| Cup | Blue | 4 |
| Bowl | NULL | 2 |
| Plate | Clear | 3 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.pots` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, glaze
FROM unishop.pots
ORDER BY id;
```

Read the glaze on each order. Notice that Clear is printed as a word, while the bowl has no value.

### 2. Answer the question

```sql
SELECT id, pieces
FROM unishop.pots
WHERE glaze IS NULL;
```

Ask where the glaze is null. Only Bowl appears. Two pieces need a decision before work continues.

```json
[
  {
    "id": "Bowl",
    "pieces": 2
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Set the missing glaze to Clear in your sample. The callback list should empty, even though two orders now share a finish.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
