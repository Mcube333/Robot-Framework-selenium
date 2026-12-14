# Robot Framework Web + API Starter

[![Robot Framework Tests](https://github.com/Mcube333/Robot-Framework-selenium/actions/workflows/tests.yml/badge.svg)](https://github.com/Mcube333/Robot-Framework-selenium/actions/workflows/tests.yml)

A minimal, showcase-ready **Robot Framework** automation starter covering both **Web UI** (`SeleniumLibrary`) and **REST API** (`RequestsLibrary`) testing.

## Why It's Structured This Way

- **Keyword-driven separation (`resources/` vs `tests/`):** Locators, URLs, and low-level actions live in `resources/*.resource`, so `tests/*.robot` read like plain-English business steps and stay easy to maintain.
- **Tag-based execution:** Tests are tagged (`web`, `api`, `smoke`, `negative`) so you can run the full suite or target specific layers in CI or locally.
- **CI-ready:** GitHub Actions runs the full suite on every push or pull request to `main` and uploads `report.html` and `log.html` as build artifacts.

## What's Covered

- **Web UI (`tests/web_test.robot`)** — Headless Chrome tests against [the-internet.herokuapp.com](https://the-internet.herokuapp.com/login):
  - Valid login (`smoke`)
  - Invalid credentials error check (`negative`)
- **REST API (`tests/api_test.robot`)** — HTTPS requests with SSL verification against [jsonplaceholder.typicode.com](https://jsonplaceholder.typicode.com):
  - `GET /posts/1` returns `200` with expected payload (`smoke`)
  - `GET /posts/99999` returns `404` (`negative`)
  - `POST /posts` creates a resource and returns `201` (`smoke`)

## Project Structure

```text
├── .github/workflows/tests.yml   # GitHub Actions CI pipeline
├── resources/
│   ├── api.resource              # API session & request keywords
│   └── login.resource            # Web locators, waits & login keywords
├── tests/
│   ├── api_test.robot            # API smoke + negative tests
│   └── web_test.robot            # Web UI smoke + negative tests
└── requirements.txt
```

## Setup

```bash
python -m venv .venv
.venv\Scripts\activate      # Windows
# source .venv/bin/activate # macOS/Linux
pip install -r requirements.txt
```

## Run Tests

```bash
# Run all tests
robot -d results tests/

# Run by tag
robot -d results -i web tests/
robot -d results -i api tests/
robot -d results -i smoke tests/
```

HTML reports are generated in `results/report.html` and `results/log.html`.
