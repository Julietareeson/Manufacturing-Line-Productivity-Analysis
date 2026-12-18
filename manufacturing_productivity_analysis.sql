--TASK 1: DATA UNDERSTANDING AND PREPARATION

CREATE TABLE products (
    product VARCHAR(20) PRIMARY KEY,
    flavor VARCHAR(50),
    size VARCHAR(20),
    min_batch_time INTEGER
);

INSERT INTO products (product, flavor, size, min_batch_time)
VALUES
('OR-600', 'Orange', '600 ml', 60),
('LE-600', 'Lemon lime', '600 ml', 60),
('CO-600', 'Cola', '600 ml', 60),
('DC-600', 'Diet Cola', '600 ml', 60),
('RB-600', 'Root Beer', '600 ml', 60),
('CO-2L', 'Cola', '2 L', 98);

SELECT * FROM products;


CREATE TABLE downtime_factors (
    factor_id INTEGER PRIMARY KEY,
    description VARCHAR(100),
    operator_error VARCHAR(5)
);

INSERT INTO downtime_factors (factor_id, description, operator_error)
VALUES
(1, 'Emergency stop', 'No'),
(2, 'Batch change', 'Yes'),
(3, 'Labeling error', 'No'),
(4, 'Inventory shortage', 'No'),
(5, 'Product spill', 'Yes'),
(6, 'Machine adjustment', 'Yes'),
(7, 'Machine failure', 'No'),
(8, 'Batch coding error', 'Yes'),
(9, 'Conveyor belt jam', 'No'),
(10, 'Calibration error', 'Yes'),
(11, 'Label switch', 'Yes'),
(12, 'Other', 'No');

SELECT * FROM downtime_factors;


CREATE TABLE line_productivity (
    production_date DATE,
    product VARCHAR(20),
    batch BIGINT PRIMARY KEY,
    operator VARCHAR(50),
    start_time TIME,
    end_time TIME,
    FOREIGN KEY (product) REFERENCES products(product)
);

SELECT * FROM line_productivity;


CREATE TABLE line_downtime (
    batch BIGINT PRIMARY KEY,
    factor_1 INTEGER,
    factor_2 INTEGER,
    factor_3 INTEGER,
    factor_4 INTEGER,
    factor_5 INTEGER,
    factor_6 INTEGER,
    factor_7 INTEGER,
    factor_8 INTEGER,
    factor_9 INTEGER,
    factor_10 INTEGER,
    factor_11 INTEGER,
    factor_12 INTEGER,
    FOREIGN KEY (batch) REFERENCES line_productivity(batch)
);

SELECT * FROM line_downtime;


INSERT INTO line_productivity
(production_date, product, batch, operator, start_time, end_time)
VALUES
('2024-08-29', 'OR-600', 422111, 'Mac', '11:50:00', '14:05:00'),
('2024-08-29', 'LE-600', 422112, 'Mac', '14:05:00', '15:45:00'),
('2024-08-29', 'LE-600', 422113, 'Mac', '15:45:00', '17:35:00'),
('2024-08-29', 'LE-600', 422114, 'Mac', '17:35:00', '19:15:00'),
('2024-08-29', 'LE-600', 422115, 'Charlie', '19:15:00', '20:39:00'),
('2024-08-29', 'LE-600', 422116, 'Charlie', '20:39:00', '21:39:00'),
('2024-08-29', 'LE-600', 422117, 'Charlie', '21:39:00', '22:54:00'),
('2024-08-30', 'CO-600', 422118, 'Dee', '04:05:00', '06:05:00'),
('2024-08-30', 'CO-600', 422119, 'Dee', '06:05:00', '07:30:00'),
('2024-08-30', 'CO-600', 422120, 'Dee', '07:30:00', '09:22:00'),
('2024-08-30', 'CO-600', 422121, 'Dennis', '09:22:00', '10:37:00'),
('2024-08-30', 'CO-600', 422122, 'Dennis', '10:37:00', '12:02:00'),
('2024-08-30', 'CO-600', 422123, 'Dennis', '12:02:00', '14:15:00'),
('2024-08-30', 'CO-600', 422124, 'Dennis', '14:15:00', '15:55:00'),
('2024-08-30', 'CO-600', 422125, 'Charlie', '15:55:00', '17:15:00'),
('2024-08-30', 'CO-600', 422126, 'Charlie', '17:15:00', '18:59:00'),
('2024-08-30', 'CO-600', 422127, 'Charlie', '18:59:00', '20:22:00'),
('2024-08-30', 'CO-600', 422128, 'Charlie', '20:22:00', '22:14:00'),
('2024-08-30', 'CO-600', 422129, 'Charlie', '22:14:00', '23:29:00'),
('2024-08-31', 'CO-600', 422130, 'Dee', '07:45:00', '09:05:00'),
('2024-08-31', 'CO-600', 422131, 'Dee', '09:05:00', '10:35:00'),
('2024-08-31', 'CO-600', 422132, 'Dee', '10:35:00', '11:35:00'),
('2024-08-31', 'DC-600', 422133, 'Dee', '11:35:00', '12:55:00'),
('2024-08-31', 'DC-600', 422134, 'Mac', '12:55:00', '14:45:00'),
('2024-08-31', 'DC-600', 422135, 'Mac', '14:45:00', '16:30:00'),
('2024-08-31', 'DC-600', 422136, 'Mac', '16:30:00', '17:30:00'),
('2024-09-02', 'RB-600', 422137, 'Dee', '01:00:00', '02:45:00'),
('2024-09-02', 'RB-600', 422138, 'Dee', '02:45:00', '04:05:00'),
('2024-09-02', 'RB-600', 422139, 'Dee', '04:05:00', '05:40:00'),
('2024-09-02', 'RB-600', 422140, 'Dee', '05:40:00', '07:43:00'),
('2024-09-02', 'RB-600', 422141, 'Dennis', '07:43:00', '08:50:00'),
('2024-09-02', 'RB-600', 422142, 'Dennis', '08:50:00', '10:20:00'),
('2024-09-02', 'RB-600', 422143, 'Dennis', '10:20:00', '12:18:00'),
('2024-09-02', 'CO-2L', 422144, 'Dennis', '12:18:00', '14:50:00'),
('2024-09-02', 'CO-2L', 422145, 'Charlie', '14:50:00', '16:50:00'),
('2024-09-02', 'CO-2L', 422146, 'Charlie', '16:50:00', '19:30:00'),
('2024-09-02', 'CO-2L', 422147, 'Charlie', '19:30:00', '22:55:00'),
('2024-09-03', 'CO-2L', 422148, 'Mac', '22:55:00', '01:05:00');

SELECT COUNT(*) AS total_batches FROM line_productivity;



INSERT INTO line_downtime (
    batch, factor_1, factor_2, factor_3, factor_4,
    factor_5, factor_6, factor_7, factor_8, factor_9,
    factor_10, factor_11, factor_12
)
VALUES
(422111, NULL, 60, NULL, NULL, NULL, NULL, 15, NULL, NULL, NULL, NULL, NULL),
(422112, NULL, 20, NULL, NULL, NULL, NULL, NULL, 20, NULL, NULL, NULL, NULL),
(422113, NULL, 50, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(422114, NULL, NULL, NULL, 25, NULL, 15, NULL, NULL, NULL, NULL, NULL, NULL),
(422115, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL),
(422116, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(422117, NULL, 10, NULL, NULL, NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL),
(422118, NULL, NULL, NULL, NULL, NULL, 14, 16, NULL, NULL, NULL, 10, 20),
(422119, NULL, NULL, NULL, 25, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(422120, NULL, NULL, NULL, 20, 15, NULL, NULL, NULL, 17, NULL, NULL, NULL),
(422121, NULL, NULL, NULL, NULL, NULL, NULL, 15, NULL, NULL, NULL, NULL, NULL),
(422122, NULL, NULL, NULL, NULL, NULL, NULL, 25, NULL, NULL, NULL, NULL, NULL),
(422123, NULL, NULL, NULL, 43, NULL, NULL, 30, NULL, NULL, NULL, NULL, NULL),
(422124, NULL, NULL, NULL, NULL, 20, 20, NULL, NULL, NULL, NULL, NULL, NULL),
(422125, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10, 10),
(422126, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 44, NULL, NULL, NULL, NULL),
(422127, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL, NULL, NULL),
(422128, NULL, NULL, NULL, NULL, 22, NULL, 30, NULL, NULL, NULL, NULL, NULL),
(422129, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15),
(422130, NULL, 20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(422131, NULL, NULL, NULL, 20, NULL, NULL, NULL, NULL, NULL, 10, NULL, NULL),
(422132, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(422133, NULL, NULL, NULL, NULL, NULL, NULL, 20, NULL, NULL, NULL, NULL, NULL),
(422134, NULL, NULL, NULL, NULL, NULL, NULL, 30, 20, NULL, NULL, NULL, NULL),
(422135, NULL, NULL, NULL, 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15),
(422136, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(422137, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30, NULL, 15, NULL, NULL),
(422138, NULL, NULL, 20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(422139, NULL, NULL, NULL, 20, NULL, 15, NULL, NULL, NULL, NULL, NULL, NULL),
(422140, NULL, NULL, NULL, NULL, NULL, 50, NULL, NULL, NULL, NULL, 13, NULL),
(422141, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 7),
(422142, NULL, NULL, NULL, NULL, NULL, 30, NULL, NULL, NULL, NULL, NULL, NULL),
(422143, NULL, NULL, NULL, NULL, NULL, 40, 18, NULL, NULL, NULL, NULL, NULL),
(422144, NULL, NULL, NULL, NULL, NULL, 30, NULL, 24, NULL, NULL, NULL, NULL),
(422145, NULL, NULL, 22, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(422146, NULL, NULL, NULL, NULL, NULL, 30, 25, NULL, NULL, NULL, NULL, 7),
(422147, NULL, NULL, NULL, 17, NULL, 60, 30, NULL, NULL, NULL, NULL, NULL),
(422148, NULL, NULL, NULL, 25, NULL, NULL, NULL, 7, NULL, NULL, NULL, NULL);

SELECT COUNT(*) AS total_batches FROM line_downtime;



SELECT 'products' AS table_name, COUNT(*) AS total_records
FROM products

UNION ALL

SELECT 'downtime_factors', COUNT(*)
FROM downtime_factors

UNION ALL

SELECT 'line_productivity', COUNT(*)
FROM line_productivity

UNION ALL

SELECT 'line_downtime', COUNT(*)
FROM line_downtime;



SELECT
    table_name,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
AND table_name IN (
    'products',
    'downtime_factors',
    'line_productivity',
    'line_downtime'
)
ORDER BY table_name, ordinal_position;



SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE production_date IS NULL) AS missing_dates,
    COUNT(*) FILTER (WHERE product IS NULL) AS missing_products,
    COUNT(*) FILTER (WHERE operator IS NULL) AS missing_operators,
    COUNT(*) FILTER (WHERE start_time IS NULL) AS missing_start_times,
    COUNT(*) FILTER (WHERE end_time IS NULL) AS missing_end_times
FROM line_productivity;



SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE product IS NULL) AS missing_products,
    COUNT(*) FILTER (WHERE flavor IS NULL) AS missing_flavors,
    COUNT(*) FILTER (WHERE size IS NULL) AS missing_sizes,
    COUNT(*) FILTER (WHERE min_batch_time IS NULL) AS missing_batch_times
FROM products;



SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE factor_id IS NULL) AS missing_factor_ids,
    COUNT(*) FILTER (WHERE description IS NULL) AS missing_descriptions,
    COUNT(*) FILTER (WHERE operator_error IS NULL) AS missing_operator_error
FROM downtime_factors;



SELECT
    COUNT(*) AS total_batches,
    COUNT(*) FILTER (WHERE factor_1 IS NULL) AS missing_factor_1,
    COUNT(*) FILTER (WHERE factor_2 IS NULL) AS missing_factor_2,
    COUNT(*) FILTER (WHERE factor_3 IS NULL) AS missing_factor_3,
    COUNT(*) FILTER (WHERE factor_4 IS NULL) AS missing_factor_4,
    COUNT(*) FILTER (WHERE factor_5 IS NULL) AS missing_factor_5,
    COUNT(*) FILTER (WHERE factor_6 IS NULL) AS missing_factor_6,
    COUNT(*) FILTER (WHERE factor_7 IS NULL) AS missing_factor_7,
    COUNT(*) FILTER (WHERE factor_8 IS NULL) AS missing_factor_8,
    COUNT(*) FILTER (WHERE factor_9 IS NULL) AS missing_factor_9,
    COUNT(*) FILTER (WHERE factor_10 IS NULL) AS missing_factor_10,
    COUNT(*) FILTER (WHERE factor_11 IS NULL) AS missing_factor_11,
    COUNT(*) FILTER (WHERE factor_12 IS NULL) AS missing_factor_12
FROM line_downtime;



SELECT
    'line_productivity' AS table_name,
    COUNT(*) AS duplicate_batches
FROM (
    SELECT batch
    FROM line_productivity
    GROUP BY batch
    HAVING COUNT(*) > 1
) AS duplicates

UNION ALL

SELECT
    'line_downtime',
    COUNT(*)
FROM (
    SELECT batch
    FROM line_downtime
    GROUP BY batch
    HAVING COUNT(*) > 1
) AS duplicates;


SELECT DISTINCT
    lp.product
FROM line_productivity lp
LEFT JOIN products p
    ON lp.product = p.product
WHERE p.product IS NULL;



SELECT
    ld.batch
FROM line_downtime ld
LEFT JOIN line_productivity lp
    ON ld.batch = lp.batch
WHERE lp.batch IS NULL;



SELECT factor_id
FROM downtime_factors
WHERE factor_id NOT BETWEEN 1 AND 12;



SELECT lp.batch
FROM line_productivity lp
LEFT JOIN line_downtime ld
    ON lp.batch = ld.batch
WHERE ld.batch IS NULL;


CREATE TABLE downtime_long (
    batch BIGINT,
    factor_id INTEGER,
    downtime_minutes INTEGER DEFAULT 0,
    PRIMARY KEY (batch, factor_id),
    FOREIGN KEY (batch) REFERENCES line_productivity(batch),
    FOREIGN KEY (factor_id) REFERENCES downtime_factors(factor_id)
);

INSERT INTO downtime_long (batch, factor_id, downtime_minutes)
SELECT
    ld.batch,
    v.factor_id,
    COALESCE(v.downtime_minutes, 0)
FROM line_downtime ld
CROSS JOIN LATERAL (
    VALUES
        (1, ld.factor_1),
        (2, ld.factor_2),
        (3, ld.factor_3),
        (4, ld.factor_4),
        (5, ld.factor_5),
        (6, ld.factor_6),
        (7, ld.factor_7),
        (8, ld.factor_8),
        (9, ld.factor_9),
        (10, ld.factor_10),
        (11, ld.factor_11),
        (12, ld.factor_12)
) AS v(factor_id, downtime_minutes);

SELECT COUNT(*) AS total_records
FROM downtime_long;

SELECT * FROM downtime_long;



SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE downtime_minutes > 0) AS recorded_downtime,
    COUNT(*) FILTER (WHERE downtime_minutes = 0) AS zero_downtime
FROM downtime_long;



CREATE VIEW manufacturing_downtime_analysis AS
SELECT
    lp.production_date,
    lp.batch,
    lp.product,
    p.flavor,
    p.size,
    p.min_batch_time,
    lp.operator,
    lp.start_time,
    lp.end_time,
    dl.factor_id,
    df.description AS downtime_factor,
    df.operator_error,
    dl.downtime_minutes
FROM line_productivity lp
LEFT JOIN products p
    ON lp.product = p.product
LEFT JOIN downtime_long dl
    ON lp.batch = dl.batch
LEFT JOIN downtime_factors df
    ON dl.factor_id = df.factor_id;

--TASK 2: PRODUCTION EFFICIENCY ANALYSIS	

SELECT *
FROM manufacturing_downtime_analysis
ORDER BY batch, factor_id
LIMIT 20;


SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT batch) AS unique_batches,
    COUNT(*) FILTER (WHERE product IS NULL) AS missing_products,
    COUNT(*) FILTER (WHERE downtime_factor IS NULL) AS missing_factors,
    COUNT(*) FILTER (WHERE downtime_minutes > 0) AS records_with_downtime
FROM manufacturing_downtime_analysis;


SELECT
    'Negative downtime' AS check_type,
    COUNT(*) AS issue_count
FROM downtime_long
WHERE downtime_minutes < 0

UNION ALL

SELECT
    'Invalid standard batch time',
    COUNT(*)
FROM products
WHERE min_batch_time <= 0

UNION ALL

SELECT
    'Invalid operator error classification',
    COUNT(*)
FROM downtime_factors
WHERE operator_error NOT IN ('Yes', 'No');


SELECT
    batch,
    production_date,
    start_time,
    end_time,
    CASE
        WHEN end_time < start_time
        THEN 'Crosses midnight'
        ELSE 'Same day'
    END AS time_status
FROM line_productivity
WHERE end_time < start_time;


SELECT *
FROM production_duration_analysis
LIMIT 5;

CREATE VIEW production_efficiency_analysis AS
SELECT
    *,
    actual_duration_minutes - standard_duration_minutes
        AS excess_time_minutes,

    ROUND(
        (standard_duration_minutes::NUMERIC /
        NULLIF(actual_duration_minutes, 0)) * 100,
        2
    ) AS production_efficiency_pct

FROM production_duration_analysis;


SELECT
    batch,
    product,
    operator,
    standard_duration_minutes,
    actual_duration_minutes,
    excess_time_minutes,
    production_efficiency_pct
FROM production_efficiency_analysis
ORDER BY batch;

SELECT
    batch,
    product,
    operator,
    standard_duration_minutes,
    actual_duration_minutes,
    excess_time_minutes,
    production_efficiency_pct
FROM production_efficiency_analysis
ORDER BY batch;

SELECT
    COUNT(*) AS total_batches,
    SUM(standard_duration_minutes) AS total_standard_time,
    SUM(actual_duration_minutes) AS total_actual_time,

    SUM(excess_time_minutes) AS total_excess_time,

    ROUND(
        SUM(standard_duration_minutes)::NUMERIC /
        NULLIF(SUM(actual_duration_minutes), 0) * 100,
        2
    ) AS overall_production_efficiency_pct

FROM production_efficiency_analysis;

SELECT
    product,
    COUNT(*) AS total_batches,
    SUM(standard_duration_minutes) AS total_standard_time,
    SUM(actual_duration_minutes) AS total_actual_time,
    SUM(excess_time_minutes) AS total_excess_time,

    ROUND(
        SUM(standard_duration_minutes)::NUMERIC /
        NULLIF(SUM(actual_duration_minutes), 0) * 100,
        2
    ) AS production_efficiency_pct

FROM production_efficiency_analysis
GROUP BY product
ORDER BY production_efficiency_pct DESC;

SELECT
    operator,
    COUNT(*) AS total_batches,
    SUM(standard_duration_minutes) AS total_standard_time,
    SUM(actual_duration_minutes) AS total_actual_time,
    SUM(excess_time_minutes) AS total_excess_time,

    ROUND(
        SUM(standard_duration_minutes)::NUMERIC /
        NULLIF(SUM(actual_duration_minutes), 0) * 100,
        2
    ) AS production_efficiency_pct

FROM production_efficiency_analysis
GROUP BY operator
ORDER BY production_efficiency_pct DESC;

--TASK 3 : DOWNTIME ANALYSIS

SELECT
    batch,
    product,
    operator,
    standard_duration_minutes,
    actual_duration_minutes,
    excess_time_minutes,

    ROUND(
        (excess_time_minutes::NUMERIC /
        NULLIF(standard_duration_minutes, 0)) * 100,
        2
    ) AS excess_time_percentage,

    CASE
        WHEN actual_duration_minutes >
             standard_duration_minutes * 1.5
        THEN 'Significantly Longer'
        ELSE 'Within Threshold'
    END AS batch_status

FROM production_efficiency_analysis
ORDER BY excess_time_percentage DESC;


SELECT
    factor_id,
    downtime_factor,
    operator_error,

    COUNT(*) FILTER (
        WHERE downtime_minutes > 0
    ) AS occurrence_count,

    SUM(downtime_minutes) AS total_downtime_minutes

FROM manufacturing_downtime_analysis

GROUP BY
    factor_id,
    downtime_factor,
    operator_error

ORDER BY total_downtime_minutes DESC;


SELECT
    factor_id,
    downtime_factor,
    SUM(downtime_minutes) AS total_downtime_minutes,

    ROUND(
        SUM(downtime_minutes)::NUMERIC /
        NULLIF(SUM(SUM(downtime_minutes)) OVER (), 0) * 100,
        2
    ) AS percentage_contribution

FROM manufacturing_downtime_analysis

GROUP BY
    factor_id,
    downtime_factor

ORDER BY total_downtime_minutes DESC;


SELECT
    product,
    flavor,
    COUNT(DISTINCT batch) AS total_batches,

    COUNT(*) FILTER (
        WHERE downtime_minutes > 0
    ) AS downtime_occurrences,

    SUM(downtime_minutes) AS total_downtime_minutes,

    ROUND(
        SUM(downtime_minutes)::NUMERIC /
        NULLIF(SUM(SUM(downtime_minutes)) OVER (), 0) * 100,
        2
    ) AS percentage_contribution

FROM manufacturing_downtime_analysis

GROUP BY product, flavor

ORDER BY total_downtime_minutes DESC;


SELECT
    operator,
    COUNT(DISTINCT batch) AS total_batches,

    COUNT(*) FILTER (
        WHERE downtime_minutes > 0
    ) AS downtime_occurrences,

    SUM(downtime_minutes) AS total_downtime_minutes,

    ROUND(
        SUM(downtime_minutes)::NUMERIC /
        NULLIF(SUM(SUM(downtime_minutes)) OVER (), 0) * 100,
        2
    ) AS percentage_contribution

FROM manufacturing_downtime_analysis

GROUP BY operator

ORDER BY total_downtime_minutes DESC;


SELECT
    pe.batch,
    pe.product,
    pe.operator,
    pe.excess_time_minutes,
    COALESCE(SUM(da.downtime_minutes), 0)
        AS recorded_downtime_minutes,

    pe.excess_time_minutes -
    COALESCE(SUM(da.downtime_minutes), 0)
        AS difference_minutes

FROM production_efficiency_analysis pe

LEFT JOIN manufacturing_downtime_analysis da
    ON pe.batch = da.batch

GROUP BY
    pe.batch,
    pe.product,
    pe.operator,
    pe.excess_time_minutes

ORDER BY ABS(
    pe.excess_time_minutes -
    COALESCE(SUM(da.downtime_minutes), 0)
) DESC;


SELECT
    downtime_factor,
    COUNT(DISTINCT batch) AS affected_batches,
    SUM(downtime_minutes) AS total_downtime_minutes
FROM manufacturing_downtime_analysis
WHERE downtime_minutes > 0
AND batch IN (
    SELECT batch
    FROM production_efficiency_analysis
    WHERE excess_time_minutes >= standard_duration_minutes * 0.5
)
GROUP BY downtime_factor
ORDER BY total_downtime_minutes DESC;


--TASK 4: OPERATOR PERFORMANCE ANALYSIS

WITH batch_downtime AS (
    SELECT
        batch,
        SUM(downtime_minutes) AS total_downtime_minutes,
        SUM(downtime_minutes) FILTER (
            WHERE operator_error = 'Yes'
        ) AS operator_related_downtime_minutes
    FROM manufacturing_downtime_analysis
    GROUP BY batch
)

SELECT
    pea.operator,
    COUNT(DISTINCT pea.batch) AS batches_handled,
    ROUND(AVG(pea.actual_duration_minutes), 2) AS avg_actual_production_time,
    ROUND(AVG(pea.excess_time_minutes), 2) AS avg_excess_production_time,
    ROUND(
        SUM(pea.standard_duration_minutes)::NUMERIC /
        NULLIF(SUM(pea.actual_duration_minutes), 0) * 100,
        2
    ) AS production_efficiency_pct,
    SUM(bd.total_downtime_minutes) AS total_recorded_downtime,
    SUM(bd.operator_related_downtime_minutes) AS operator_related_downtime
FROM production_efficiency_analysis pea
JOIN batch_downtime bd
    ON pea.batch = bd.batch
GROUP BY pea.operator
ORDER BY pea.operator;


--TASK 5: PRODUCT PERFORMANCE ANALYSIS

SELECT
    operator,
    product,
    flavor,
    COUNT(DISTINCT batch) AS batches_handled,
    ROUND(AVG(actual_duration_minutes), 2) AS avg_actual_time,
    ROUND(AVG(excess_time_minutes), 2) AS avg_excess_time,
    ROUND(AVG(production_efficiency_pct), 2) AS avg_efficiency
FROM production_efficiency_analysis
GROUP BY operator, product, flavor
ORDER BY operator, product;

SELECT
    operator,
    downtime_factor,
    COUNT(DISTINCT batch) AS affected_batches,
    SUM(downtime_minutes) AS total_downtime_minutes
FROM manufacturing_downtime_analysis
WHERE operator_error = 'Yes'
AND downtime_minutes > 0
GROUP BY operator, downtime_factor
ORDER BY operator, total_downtime_minutes DESC;

SELECT
    product,
    flavor,
    size,
    COUNT(DISTINCT batch) AS batches_produced,
    SUM(actual_duration_minutes) AS total_actual_production_time,
    ROUND(AVG(actual_duration_minutes), 2) AS avg_actual_production_time,
    SUM(standard_duration_minutes) AS total_minimum_production_time,
    ROUND(AVG(standard_duration_minutes), 2) AS avg_minimum_batch_time,
    SUM(excess_time_minutes) AS total_excess_production_time
FROM production_efficiency_analysis
GROUP BY product, flavor, size
ORDER BY total_actual_production_time DESC;


SELECT
    product,
    flavor,
    size,
    COUNT(DISTINCT batch) AS batches_produced,
    SUM(downtime_minutes) AS total_downtime_minutes,
    ROUND(
        SUM(downtime_minutes)::NUMERIC /
        NULLIF(SUM(SUM(downtime_minutes)) OVER (), 0) * 100,
        2
    ) AS downtime_contribution_pct,
    ROUND(
        SUM(downtime_minutes)::NUMERIC /
        NULLIF(COUNT(DISTINCT batch), 0),
        2
    ) AS avg_downtime_per_batch
FROM manufacturing_downtime_analysis
GROUP BY product, flavor, size
ORDER BY total_downtime_minutes DESC;


SELECT
    product,
    flavor,
    downtime_factor,
    COUNT(DISTINCT batch) AS affected_batches,
    SUM(downtime_minutes) AS total_downtime_minutes
FROM manufacturing_downtime_analysis
WHERE downtime_minutes > 0
GROUP BY product, flavor, downtime_factor
ORDER BY product, total_downtime_minutes DESC;


SELECT
    product,
    flavor,
    COUNT(DISTINCT batch) AS batches_produced,
    SUM(standard_duration_minutes) AS total_standard_time,
    SUM(actual_duration_minutes) AS total_actual_time,
    SUM(excess_time_minutes) AS total_excess_time,
    ROUND(
        SUM(excess_time_minutes)::NUMERIC /
        NULLIF(SUM(standard_duration_minutes), 0) * 100,
        2
    ) AS excess_time_percentage,
    ROUND(
        SUM(standard_duration_minutes)::NUMERIC /
        NULLIF(SUM(actual_duration_minutes), 0) * 100,
        2
    ) AS production_efficiency_pct
FROM production_efficiency_analysis
GROUP BY product, flavor
ORDER BY excess_time_percentage DESC;