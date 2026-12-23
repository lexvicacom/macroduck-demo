-- Define your DuckDB SQL macros here.
-- Only CREATE MACRO and CREATE TABLE MACRO statements are allowed.

CREATE MACRO macro_hello(name) AS 'Quaaaack, ' || name || '!';
