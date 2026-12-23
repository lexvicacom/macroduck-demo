# macroduck_demo

Demo of macroduck end to end

## Develop and build

Install the CLI on macOS (Apple Silicon) or Linux using `install.sh`.

```bash
curl -fsSL https://raw.githubusercontent.com/lexvicacom/macroduck/main/scripts/install.sh | bash
```

For Windows and other installation options, see the [MacroDuck instructions](https://github.com/lexvicacom/macroduck).

1. Edit `sql/macros.sql` to define your macros. Update `test/sql/macroduck_demo.test` to exercise them.
2. Customize `macroduck.toml` with your extension metadata, including your GitHub repository, maintainers, and SQL examples.
3. Review `.github/workflows/ci.yml` and adjust the workflow settings for your repository. By default, CI validates and tests your macros and builds unsigned extension binaries when you push a `v*` tag.

Run these commands from your extension checkout to validate and test your macros.

```bash
macroduck check .
macroduck test .
```

## Submit to DuckDB Community Extensions

1. Commit and push the extension source and its updated `macroduck.toml` to your extension repository.
2. Fork [duckdb/community-extensions](https://github.com/duckdb/community-extensions), clone your fork, and create a submission branch.
3. From the root of that branch's checkout, create the module directory and generate its descriptor. Replace `/path/to/your/extension` with the path to your separate extension checkout and `<extension-commit-sha>` with the SHA you pushed in step 1.

   ```bash
   mkdir -p extensions/macroduck_demo
   macroduck description /path/to/your/extension --ref '<extension-commit-sha>' --with-comments --out extensions/macroduck_demo/description.yml
   ```

4. Review the generated descriptor, especially `repo.github` and `repo.ref`. Keep shared metadata in `macroduck.toml` and regenerate the descriptor from the commit you intend to submit whenever that metadata changes. The committed YAML is a snapshot and can drift if you edit the files independently.
5. Commit the descriptor, push your submission branch to your fork, and open a pull request against `duckdb/community-extensions`. Once accepted, DuckDB builds and signs the extension for community distribution. See the [DuckDB publishing guide](https://duckdb.org/community_extensions/development#publishing).
