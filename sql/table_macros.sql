-- Dynamic table macros using query_table() and COLUMNS()
CREATE MACRO top_n(tbl, col, n := 5) AS TABLE
    SELECT *
    FROM query_table(tbl)
    ORDER BY COLUMNS(lambda c: c = col) DESC
    LIMIT n;

CREATE MACRO summary_stats(tbl, col) AS TABLE
    SELECT
        count(*) AS n,
        min(COLUMNS(lambda c: c = col)) AS min_val,
        max(COLUMNS(lambda c: c = col)) AS max_val
    FROM query_table(tbl);

-- Generate one row per calendar day, including both endpoints.
CREATE MACRO date_spine(start_date, end_date) AS TABLE
    SELECT CAST(day AS DATE) AS day
    FROM generate_series(CAST(start_date AS DATE), CAST(end_date AS DATE), INTERVAL '1 day') AS dates(day);
