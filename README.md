# Inventory Risk & Working Capital Analysis

## Overview
This project analyzes inventory exposure and working capital concentration using Snowflake SQL and Excel visualization. The objective is to identify high-value SKUs that disproportionately consume working capital, classify inventory into actionable risk levels, and validate financial data accuracy before reporting.

The solution demonstrates an end-to-end analytical workflow from raw data ingestion to executive-ready dashboard output.

---

## Business Problem
Inventory is one of the largest components of working capital in manufacturing and supply chain environments. Poor visibility into value concentration can result in:

- Excess capital locked in high-value SKUs
- Increased financial exposure
- Inefficient warehouse-level allocation
- Inaccurate reporting due to data inconsistencies

This project addresses the following questions:

- Which SKUs drive the highest capital exposure?
- Is inventory value concentrated among a small number of items?
- How can inventory be classified into risk categories for prioritization?
- Is inventory valuation mathematically consistent?

---

## Technical Implementation

1. Raw inventory data was ingested into Snowflake.
2. A structured base table (inventory_stage) was created.
3. A clean view recalculated inventory_value = on_hand_qty × unit_cost.
4. Inventory was classified into HIGH / MEDIUM / LOW risk buckets based on value thresholds.
5. A warehouse-level summary view aggregated SKU counts and total inventory value by risk level.
6. Data quality checks were implemented to validate valuation consistency.
7. An executive Excel dashboard was created to visualize capital exposure and risk concentration.

---

## Risk Classification Logic

- HIGH: inventory_value ≥ 2,000,000
- MEDIUM: 500,000 – 1,999,999
- LOW: < 500,000

This classification enables risk-based prioritization and working capital monitoring.

---

## Data Quality Validation

Validation rule implemented:

ABS((on_hand_qty * unit_cost) - inventory_value) > tolerance

This ensures inventory values are mathematically consistent before analysis.

---

## Key Insights

- High-risk inventory accounts for the largest share of total inventory value.
- Capital exposure is concentrated in fewer SKUs.
- Targeted reduction of high-risk inventory can significantly improve working capital efficiency.
- The framework supports data-driven operational and financial decision-making.

---

## Tools Used

- Snowflake (SQL modeling, transformations, validation)
- Excel (Pivot tables, dashboard visualization)
- GitHub (Version control and documentation)

---

## Repository Structure

inventory-risk-analysis/
│
├── sql/inventory_risk_analysis.sql
├── dashboard/Inventory_Risk_Analysis_Dashboard.pdf
└── README.md
