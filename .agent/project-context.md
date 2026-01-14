# Project Context

## Overview
- **Name**: `boozang-gh-actions`
- **Purpose**: Automated testing framework using Boozang integrated with GitHub Actions.
- **Tech Stack**: Boozang, GitHub Actions, Docker (`styrman/boozang-runner-dev`).

## Key Architecture
- **Runner**: Uses Boozang runner in a Docker container.
- **Pipeline**: Modular execution where each step targets specific Boozang modules/tests.
- **Data Management**: Parameterized module and test IDs for pipeline stages.

## Current Goals
- Transition legacy Playwright examples to Boozang.
- Implement a robust GitHub Actions pipeline with modular test steps.
