# DBT Pipeline

A data engineering pipeline built with dbt and DuckDB.

## Pipeline Architecture
raw CSV → stg_taxi_trips → fct_taxi_summary

## What it does
- Loads raw NYC taxi trip data
- Cleans and transforms data using dbt models
- Calculates daily averages for fare, tip and trip count
- Data quality tests on all critical columns

## Tools Used
- dbt Core 1.11.7
- DuckDB
- Python 3.13

## Models
- `stg_taxi_trips` - Cleans raw data, adds tip_percentage column
- `fct_taxi_summary` - Daily summary of trips, fares and tips

## How to Run
1. Install dbt: pip3 install dbt-duckdb
2. Run: dbt seed && dbt run && dbt test
