# Python Selenium: Cross-Browser UI Test Automation on a Headless Selenium Grid

## Overview

This lab builds and tests a sample TaskBoard web application using Python, Selenium WebDriver, pytest, Docker, and Selenium Grid.

The test framework runs headlessly across Chrome and Firefox and produces screenshots, HTML reports, and JUnit XML results.

## Architecture

- **TaskBoard:** Flask web application running in Docker.
- **Selenium Hub:** Central WebDriver session manager.
- **Chrome Node:** Executes Chrome browser tests.
- **Firefox Node:** Executes Firefox browser tests.
- **Pytest Framework:** Page Object Model, fixtures, parametrised tests, and custom wait conditions.
- **CI Runner:** Containerised test runner with smoke testing and browser selection.

## Lab Tasks

1. Build and containerise the TaskBoard application.
2. Deploy Selenium Grid and create remote WebDriver sessions.
3. Capture browser screenshots and manage WebDriver sessions.
4. Implement locator strategies and element interactions.
5. Use explicit waits, dropdowns, and JavaScript alerts.
6. Build a pytest framework using the Page Object Model.
7. Capture failure screenshots and page source; generate HTML/JUnit reports and run tests in parallel.
8. Build a containerised test runner and CI pipeline with smoke gates and browser selection.

## Technologies

- Python
- Flask
- Selenium WebDriver
- pytest and pytest-xdist
- pytest-html
- Docker and Docker Compose
- Selenium Grid
- Chrome and Firefox

## Run the Application and Grid

From the lab directory:

```bash
docker compose up -d --build webapp selenium-hub chrome firefox
```

Check Grid status:

```bash
curl -s http://localhost:4444/status
```

Open the application locally:

```text
http://localhost:5000
```

## Run Tests

Activate the project virtual environment:

```bash
source .venv/bin/activate
```

Run the framework tests in Chrome:

```bash
cd framework
pytest --browser chrome -v
```

Run the framework tests in Firefox:

```bash
pytest --browser firefox -v
```

## Run the CI Pipeline

From the lab root:

```bash
cd ~/selenium-lab
./run_ci.sh
```

Run only Firefox:

```bash
BROWSERS=firefox ./run_ci.sh
```

The pipeline checks Selenium Grid readiness, runs a smoke gate, executes the full browser test suites, and generates reports.

## Test Results

Final CI run:

| Browser | Tests | Passed | Failed | Skipped |
|---|---:|---:|---:|---:|
| Chrome | 19 | 18 | 0 | 1 |
| Firefox | 19 | 18 | 0 | 1 |

Additional checks:

- CSV-driven login tests: 6 passed.
- Custom row-count wait test: 1 passed.
- Chrome smoke gate: 2 passed.
- Firefox-only pipeline: successful.
- Intentional failure demonstration: generated failure screenshot and HTML page-source artifact.
- CI pipeline exit code: 0.

The single skipped test is the intentional-failure demonstration, which is skipped during normal runs unless `FAIL_DEMO=1` is set.

## Reports and Artifacts

CI reports are stored in:

```text
artifacts/ci/
```

Includes:

- `report-chrome.html`
- `report-firefox.html`
- `junit-chrome.xml`
- `junit-firefox.xml`
- `junit-smoke.xml`

Failure screenshots and page-source artifacts are generated under the framework artifacts directory.

## Evidence

Task evidence is stored in the `evidence/` directory:

```text
evidence/
├── 01-task1-build-containerise-app.txt
├── 02-task2-selenium-grid-raw-webdriver.txt
├── 03-task3-remote-session-screenshots-leaks.txt
├── 04-task4-locator-strategies-interactions.txt
├── 05-task5-explicit-waits-dropdowns-alerts.txt
├── 06-task6-pytest-page-object-framework.txt
├── 07-task7-failure-artifacts-reports-parallel.txt
└── 08-task8-containerised-test-runner-ci-pipeline.txt
```

## Outcome

The lab demonstrates a complete headless, cross-browser UI automation workflow, including a reusable Page Object Model framework, parallel execution, failure diagnostics, containerised test execution, and CI reporting.
