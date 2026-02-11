/* ============================================================
   INVENTORY RISK & WORKING CAPITAL ANALYSIS
   Snowflake SQL Implementation
   ============================================================ */

/* ------------------------------------------------------------
   1. Set Context
------------------------------------------------------------ */

USE DATABASE INVENTORY_ANALYTICS_DB;
USE SCHEMA ANALYTICS;


/* ------------------------------------------------------------
   2. Base Inventory Table
------------------------------------------------------------ */

CREATE OR REPLACE TABLE inventory_stage (
    item_id           STRING,
    warehouse_id      STRING,
    txn_date          DATE,
    on_hand_qty       NUMBER(18,2),
    unit_cost         NUMBER(18,6),
    inventory_value   NUMBER(18,6)
);


/* ------------------------------------------------------------
   3. Clean Inventory View (Recalculate Value for Validation)
------------------------------------------------------------ */

CREATE OR REPLACE VIEW v_inventory_stage_clean AS
SELECT
    item_id,
    warehouse_id,
    txn_date,
    on_hand_qty,
    unit_cost,
    (on_hand_qty * unit_cost) AS inventory_value
FROM inventory_stage;


/* ------------------------------------------------------------
   4. Risk Classification Logic
   (High value concentration → working capital exposure)
------------------------------------------------------------ */

CREATE OR REPLACE VIEW v_excess_risk_alerts AS
SELECT
    item_id,
    warehouse_id,
    txn_date,
    on_hand_qty,
    unit_cost,
    inventory_value,
    CASE
        WHEN inventory_value > 2000000 THEN 'HIGH'
        WHEN inventory_value BETWEEN 500000 AND 2000000 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS risk_level
FROM v_inventory_stage_clean;


/* ------------------------------------------------------------
   5. Risk Summary for Executive Reporting
------------------------------------------------------------ */

CREATE OR REPLACE VIEW v_inventory_risk_summary AS
SELECT
    warehouse_id,
    risk_level,
    COUNT(DISTINCT item_id) AS sku_count,
    SUM(inventory_value) AS total_inventory_value
FROM v_excess_risk_alerts
GROUP BY warehouse_id, risk_level
ORDER BY total_inventory_value DESC;


/* ------------------------------------------------------------
   6. Data Quality Check
   Validate inventory_value calculation
------------------------------------------------------------ */

CREATE OR REPLACE TABLE dq_log AS
SELECT
    CURRENT_TIMESTAMP() AS run_ts,
    'value_mismatch' AS check_name,
    COUNT(*) AS issue_count,
    'on_hand_qty * unit_cost != inventory_value' AS notes
FROM inventory_stage
WHERE ABS((on_hand_qty * unit_cost) - inventory_value) > 1;


/* ------------------------------------------------------------
   7. Sanity Check Queries (Optional for Validation)
------------------------------------------------------------ */

-- View Risk Summary
SELECT * FROM v_inventory_risk_summary;

-- View High-Risk Items
SELECT * 
FROM v_excess_risk_alerts
WHERE risk_level = 'HIGH'
ORDER BY inventory_value DESC;

-- Check Remaining Calculation Mismatches
SELECT COUNT(*) AS mismatches_remaining
FROM v_inventory_stage_clean
WHERE ABS((on_hand_qty * unit_cost) - inventory_value) > 1;
