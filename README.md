# macroduck_demo

This extension is a demonstration of [macroduck](https://github.com/lexvicacom/macroduck), a packager for DuckDB macros, end to end. The idea is that you run `macroduck init...` and add your macro SQL to the `sql/` directory. No C++ knowledge is needed.

## Included macros

Clean up empty fields from a CSV before assigning a fallback.

```sql
SELECT coalesce(blank_to_null('   '), 'Unknown') AS customer_name;
```

Calculate a conversion rate. `rate_pct` returns `NULL` when the denominator is zero.

```sql
SELECT rate_pct(7, 24, digits := 1) AS conversion_pct; -- 29.2
```

Include days with zero activity in a report. `date_spine` includes both endpoints.

```sql
WITH daily_orders(day, orders) AS (VALUES (DATE '2026-01-02', 7))
SELECT dates.day, coalesce(daily_orders.orders, 0) AS orders
FROM date_spine(DATE '2026-01-01', DATE '2026-01-03') AS dates
LEFT JOIN daily_orders USING (day)
ORDER BY dates.day;
```

## Develop and build

Install the macroduck CLI on macOS (Apple Silicon) or Linux:

```bash
curl -fsSL https://raw.githubusercontent.com/lexvicacom/macroduck/main/scripts/install.sh | bash
```

For Windows and other installation options, see the [MacroDuck instructions](https://github.com/lexvicacom/macroduck).

You can get started by cloning this repo.

1. Edit `sql/macros.sql` to define your macros. Update `test/sql/macroduck_demo.test` to exercise them.
2. Customize `macroduck.toml` with your extension metadata, including your GitHub repository, maintainers, and SQL examples.
3. Review `.github/workflows/ci.yml` and adjust the workflow settings for your repository. By default, CI validates and tests your macros and builds unsigned extension binaries when you push a `v*` tag.

Run these commands from your extension to validate and test your macros.

```bash
macroduck check .
macroduck test .
```

You can get started with your own by running `macroduck init ...`. Again, check out the [MacroDuck instructions](https://github.com/lexvicacom/macroduck) and adding it as a GitHub repo. 

## Try an unsigned build

Push a `v*` tag to build the extension and attach ZIP archives to a GitHub Release. Download the ZIP that matches your DuckDB version and platform, such as `macroduck_demo-v2.0.1-osx_arm64.zip`. Extract it and run the command from the directory containing `macroduck_demo.duckdb_extension`.

```bash
duckdb -unsigned -c "LOAD './macroduck_demo.duckdb_extension'; SELECT macro_hello('DuckDB');"
```

The query returns `Quaaaack, DuckDB!`.

## Distribute a self-signed build

For private distribution, set `publish_release: false` in `.github/workflows/ci.yml` and keep native builds enabled for tags. Add a release job that downloads the extension build artifacts and runs MacroDuck's packaging script with the extension name, DuckDB version, and target platforms. Set `DUCKDB_EXTENSION_SIGNING_PK` from an Actions secret containing your signing key. [MacroDuck packaging script](https://github.com/lexvicacom/macroduck/blob/main/examples/package_release.py)

Host the packaged repository tree, including `.well-known/duckdb-extension-repo.json` with the public key. Users register the repository, install `macroduck_demo` from it, and run `LOAD macroduck_demo;`. DuckDB verifies the signature against the registered key. [DuckDB extension distribution](https://duckdb.org/docs/current/extensions/extension_distribution)

## Submit to DuckDB Community Extensions

1. Commit and push the extension source and its updated `macroduck.toml` to your extensions' repository.
2. Fork [duckdb/community-extensions](https://github.com/duckdb/community-extensions), clone your fork, and create a submission branch.
3. From the root of that branch's checkout, create the module directory and generate its descriptor. Replace `/path/to/your/extension` with the path to your separate extension checkout and `<extension-commit-sha>` with the SHA you pushed in step 1.

   ```bash
   mkdir -p extensions/macroduck_demo
   macroduck description /path/to/your/extension --ref '<extension-commit-sha>' --with-comments --out extensions/macroduck_demo/description.yml
   ```

4. Review the generated descriptor, especially `repo.github` and `repo.ref`. Keep shared metadata in `macroduck.toml` and regenerate the descriptor from the commit you intend to submit whenever that metadata changes. The committed YAML is a snapshot and can drift if you edit the files independently.
5. Commit the descriptor, push your submission branch to your fork, and open a pull request against `duckdb/community-extensions`. Once accepted, DuckDB builds and signs the extension for community distribution. See the [DuckDB publishing guide](https://duckdb.org/community_extensions/development#publishing).

Once the extension is published, try it with:

```sql
INSTALL macroduck_demo FROM community;
LOAD macroduck_demo;
SELECT macro_hello('DuckDB');
```
