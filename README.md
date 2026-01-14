# Boozang GitHub Actions Pipeline

This project demonstrates how to implement an automated testing pipeline using **Boozang** and **GitHub Actions**.

## Overview

The pipeline uses the `styrman/boozang-runner-dev` Docker container to execute Boozang tests. It is structured as a series of modular steps, where each step targets a specific module and test ID.

## Prerequisites

- [Boozang Account](https://app.boozang.com)
- GitHub Repository with Actions enabled.

## Configuration

### GitHub Actions Workflow

The workflow is defined in [.github/workflows/boozang-pipeline.yml](file:///Users/matsljunggren/Workspace/bz-github-actions/.github/workflows/boozang-pipeline.yml). It includes:
- **Runner**: Explicitly calls Docker via `run-bz.sh`.
- **Utility Script**: [run-bz.sh](file:///Users/matsljunggren/Workspace/bz-github-actions/run-bz.sh) handles the `docker run` command using `styrman/boozang-runner-dev`.
- **Pipeline Steps**: Each step calls `run-bz.sh` with a specific `MODULE` and `TEST_ID`.

## Local Execution

You can run the tests locally using the `run-bz.sh` script, which requires Docker to be installed:

```bash
# Usage: ./run-bz.sh <BZ_URL> <MODULE> <TEST_ID>
./run-bz.sh "https://app.boozang.com/extension?id=..." "Auth" "T1"
```

This will execute the test inside the `styrman/boozang-runner-dev` container.

### Environment Variables

| Variable | Description |
| --- | --- |
| `BZ_URL` | The Boozang project extension URL. |
| `MODULE` | The Boozang module name to execute. |
| `TEST_ID` | The specific Boozang test ID to run. |

## Usage

To trigger the pipeline manually:
1. Go to the **Actions** tab in your GitHub repository.
2. Select **Boozang Test Pipeline**.
3. Click **Run workflow** and provide the `BZ_URL`.

## Pipeline Structure

```mermaid
graph TD
    A[Checkout Code] --> B[Pipeline Step: Auth]
    B --> C[Pipeline Step: Articles]
    C --> D[Pipeline Step: Profile]
    D --> E[Upload Results]
```

## Adding New Steps

To add a new test to the pipeline, add a new step in the workflow file:

```yaml
- name: Pipeline Step: New Feature
  run: |
    MODULE="NewFeature"
    TEST_ID="T99"
    echo "Running Boozang: Module=$MODULE, TestID=$TEST_ID"
    # bz-runner "$BZ_URL" -m "$MODULE" -t "$TEST_ID"
```
