# DBDeux Data Engineer Quickstart: Tim's Tacos

This is the starter repo for the DBDeux Data Engineer Quickstart. We use it to turn raw restaurant sales into one trusted number: daily net sales by store.

Click **Use this template** to make your own copy, then follow the course from Module 1.

## What is in here

| Path | What it is | First used in |
|---|---|---|
| `setup/` | SQL scripts that prepare Snowflake and load the data | Module 1 |
| `data/` | Two raw files: 40 stores and 49,929 rows of daily sales | Module 1 |
| `dbt_project.yml` | The project's name and settings | Module 1 |
| `models/staging/` | The source file, and our first model | Module 4 |
| `models/reporting/` | Our business-ready table | Module 4 |
| `models/semantic/` | The definitions of our metrics | Module 7 |

## Branches

- `main`: where we start.
- `checkpoint-module-4`: the finished models. Use it if you fall behind.
- `solution`: the finished project.

## Keep secrets out

Never add a password, token or private key to this repo. DBDeux stores the connection for us.

The sales file has mistakes in it on purpose. Please don't fix them in the raw data. Finding them is part of the course.
