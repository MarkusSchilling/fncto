## GitHub Actions Workflows

This directory contains the GitHub Actions workflows used to validate FNCTO and generate its documentation. The workflows are based on the Ontology Development Kit (ODK).

### On push to `main`

#### `qc.yml` — Ontology quality control

Runs the configured ODK quality-control build. This may include identifier-range validation, ROBOT checks, SPARQL-based quality checks, and logical consistency testing with ELK. A failure indicates that the current ontology or its import closure needs attention.

#### `docs.yml` — Documentation build and deployment

Generates the configured ontology documentation and publishes it through GitHub Pages when deployment is enabled. Documentation may include term descriptions and other ODK-generated resources.

### On pull requests targeting `main`

#### `qc.yml` — Pull-request quality checks

Validates proposed ontology changes before merging. Depending on the ODK configuration, checks cover syntax, identifiers, logical consistency, and ontology quality reports. Reviewers should inspect failures before approving a pull request.

#### `docs.yml` — Documentation checks (if configured)

The documentation workflow may also run on pull requests if its YAML triggers include `pull_request`. Publication to GitHub Pages should normally be restricted to the intended deployment branch or event.

### Recommended workflow sequence

1. **Edit** `src/ontology/fncto-edit.owl`, import term lists, configuration, or documentation.
2. **Refresh imports locally**, when dependencies or term selections change: `make refresh-imports`.
3. **Run ODK tests locally**, including `make test`.
4. **Open a pull request** and review the `qc.yml` results.
5. **Merge into `main`** once required checks pass.
6. **Build and publish documentation** through `docs.yml`.
7. **Generate and publish a release** separately using the configured ODK release procedure.

**Execution order:** `qc.yml` and `docs.yml` are separate workflows. Their order is not guaranteed merely by their filenames or by listing them here. An enforced dependency requires explicit GitHub Actions configuration or branch-protection rules.

### Workflow configuration and resources

| Resource | Purpose |
|---|---|
| `.github/workflows/qc.yml` | ODK quality-control workflow |
| `.github/workflows/docs.yml` | Documentation generation and deployment |
| `src/ontology/fncto-odk.yaml` | Central ODK project configuration |
| `src/ontology/Makefile` | Generated ontology build targets |
| `src/ontology/imports/` | Generated ontology imports and term lists |
| `src/sparql/` | SPARQL queries used by the build and quality checks |

The precise triggers, jobs, and commands are defined by the workflow YAML files. This README describes the intended process; it does not add workflows or change their execution order.
