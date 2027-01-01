# DBDeux Data Engineer Quickstart: Tim's Tacos

This is the starter repo for the DBDeux Data Engineer Quickstart. We use it to turn raw restaurant sales into one trusted number: daily net sales by store.

Click **Use this template** to create your own clone, then follow the course from Module 1.

## Before you start

You need a GitHub account, a DBDeux account, and Snowflake in one of these two states:

- **A company account, already prepared.** Your Snowflake user can read the raw Tim's Tacos tables, and it can create schemas in an empty analytics database. You don't need a new account or a new user. Run `setup/00_check_access.sql` to confirm.
- **No access yet.** Sign up for a Snowflake trial, then run `setup/01_setup_snowflake.sql` and `setup/02_load_raw_data.sql`. A Snowflake administrator can run the same two scripts to prepare a company account for a team.

We connect DBDeux to Snowflake with a private key. A programmatic access token or OAuth also works. We don't use passwords.

## What is in here

| Path | What it is | First used in |
|---|---|---|
| `setup/` | SQL scripts that prepare Snowflake and load the data | Module 1 |
| `data/` | 12 raw files. This course uses two of them: 40 stores and 49,929 rows of daily sales | Module 1 |
| `dbt_project.yml` | The project's name and settings | Module 1 |
| `models/staging/` | The source file, and our first model | Module 4 |
| `models/reporting/` | Our business-ready table | Module 4 |
| `models/semantic/` | The definitions of our metrics | Module 7 |

The other ten files cover labor, menu, loyalty, promotions and dates. We load them now so the same raw database is ready for the dbt course that follows.

## Branches

- `main`: where we start.
- `checkpoint-module-4`: the finished models. Use it if you fall behind.
- `solution`: the finished project.

## Keep secrets out

Never add a password, token or private key to this repo. DBDeux stores the connection for us.

The sales file has mistakes in it on purpose. Please don't fix them in the raw data. Finding them is part of the course.
