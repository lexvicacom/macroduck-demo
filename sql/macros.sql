-- Define your DuckDB SQL macros here.
-- Only CREATE MACRO and CREATE TABLE MACRO statements are allowed.

CREATE MACRO macroduck_demo_hello(name) AS 'Hello, ' || name || '!';
