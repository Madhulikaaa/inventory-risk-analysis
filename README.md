Inventory Risk & Working Capital Analysis
Project Overview
This project analyzes inventory exposure and working capital concentration using Snowflake and Excel-based visualization.
The objective was to identify high-value SKUs that disproportionately consume working capital and classify inventory risk levels to support operational and financial decision-making.
Instead of simple reporting, the project focuses on:
Inventory value recalculation
Risk classification logic
Warehouse-level exposure analysis
Data quality validation
Executive-ready dashboard insights
Business Problem
Inventory is one of the largest components of working capital in manufacturing and supply chain environments.
Key challenges addressed:
Which SKUs are locking excessive capital?
Is inventory value concentrated in a small number of items?
How can high-risk inventory be identified early?
Are reported inventory values mathematically consistent?
This analysis helps decision-makers prioritize targeted inventory reduction strategies.


Architecture & Flow

Raw Inventory CSV
        ↓
Snowflake Table (inventory_stage)
        ↓
Cleaned View (value recalculated)
        ↓
Risk Classification View
        ↓
Warehouse-Level Risk Summary
        ↓
Excel Dashboard Visualization


Technologies Used
Snowflake (SQL modeling & transformation)
Snowflake Views & Data Quality Logic
Excel (Pivot tables & dashboard visualization)
GitHub (Version control & documentation)

Key Components
1️Base Inventory Modeling
Created structured Snowflake table for inventory ingestion
Included SKU, warehouse, transaction date, quantity, cost, and value
2️Inventory Value Recalculation
Recomputed inventory_value = on_hand_qty × unit_cost
Removed dependency on potentially inaccurate source values
3️Risk Classification Logic
Inventory categorized into:
Risk Level	Criteria
HIGH	Inventory Value ≥ 2,000,000
MEDIUM	500,000 – 1,999,999
LOW	< 500,000

This enables exposure-based prioritization.
4️⃣ Warehouse-Level Risk Summary
Aggregated:
SKU count by risk

Total inventory value by risk
Capital concentration visibility

5️⃣ Data Quality Validation
Implemented validation checks to ensure:
on_hand_qty × unit_cost = inventory_value
Detected mismatches and logged issues.

📈 Dashboard Insights
From the final analysis:
High-risk inventory accounts for the largest share of total inventory value
Risk exposure is concentrated in fewer SKUs
Indicates opportunity for targeted inventory optimization
