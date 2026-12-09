# forge_trade dbt Project

dbt project for Forge Trade Analytics — transforms Snowflake Silver views into Gold tables and Semantic views.

## Target

- **Snowflake Account**: YWNBGGN-LL30493
- **Database**: FORGE_TRADE_ANALYTICS
- **Warehouse**: FORGE_WH
- **GitHub**: https://github.com/tripathirishabh8/forge-trade-dbt

## Project Structure

```
dbt_forge_trade/
├── dbt_project.yml          # project config
├── profiles.yml             # Snowflake connection (externalbrowser SSO)
├── models/
│   ├── sources.yml          # source declarations (TRADE_STAGING schema)
│   ├── gold/
│   │   ├── schema.yml       # tests for all Gold models
│   │   ├── dim_billback.sql
│   │   ├── dim_trade_program.sql
│   │   ├── dim_trade_plan_to.sql
│   │   ├── dim_trade_operator.sql
│   │   ├── bridge_trade_program_operator.sql
│   │   ├── fact_billback_payable.sql
│   │   ├── fact_billback_detail.sql
│   │   └── fact_trade_program_component.sql
│   └── semantic/
│       ├── sv_trade_billback_approval.sql
│       └── sv_trade_programs.sql
```

## Data Flow

```
TRADE_STAGING (Silver views, already in Snowflake)
    ↓  dbt source()
Gold tables  →  FORGE_TRADE_ANALYTICS.TRADE.*
    ↓  dbt ref()
Semantic views  →  FORGE_TRADE_ANALYTICS.TRADE_SEMANTIC.*
    ↓
Power BI DirectQuery
```

## Setup

### 1. Install dbt

```bash
pip install dbt-snowflake
```

### 2. Copy profiles.yml to ~/.dbt/

```bash
cp profiles.yml ~/.dbt/profiles.yml
```

Or place `profiles.yml` in the project root (dbt Cloud manages this automatically).

### 3. Test connection

```bash
dbt debug
```

A browser SSO window opens — sign in with your Snowflake credentials.

## Running Models

```bash
# Run all models
dbt run

# Run Gold layer only
dbt run --select gold

# Run Semantic layer only
dbt run --select semantic

# Run a single model
dbt run --select dim_billback

# Run tests
dbt test

# Run tests for Gold only
dbt test --select gold

# Full lineage docs
dbt docs generate
dbt docs serve
```

## dbt Cloud Setup

1. Sign up at https://cloud.getdbt.com (free developer tier)
2. Create a new project → **Snowflake** connection
   - Account: `YWNBGGN-LL30493`
   - Database: `FORGE_TRADE_ANALYTICS`
   - Warehouse: `FORGE_WH`
   - Role: `ACCOUNTADMIN`
   - Auth: **Username + Password** or **Key Pair** (no browser SSO in Cloud)
3. Connect GitHub repo: `tripathirishabh8/forge-trade-dbt`
4. Set project subdirectory if needed
5. Create a **Job**: `dbt run && dbt test`
6. Schedule or run on-demand

## Medallion Layer Summary

| Layer | Schema | Materialization | Tables |
|-------|--------|-----------------|--------|
| Bronze | TRADE_STAGING | view (stage) | STG_CSV__* |
| Silver | TRADE_STAGING | view (cleansed) | INT_TRADE__* |
| Gold | TRADE | table | DIM_*, FACT_*, BRIDGE_* |
| Semantic | TRADE_SEMANTIC | view | SV_* |

## STTM Traceability

All Gold models carry trace IDs `R01-nnnn` in SQL comments per AGENTS.md requirements.
