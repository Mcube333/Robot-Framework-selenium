# Robot Framework Web + API Starter

Minimal starter framework for Web UI (`SeleniumLibrary`) and API (`RequestsLibrary`) tests.

## Setup

```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```

## Run Tests

```bash
robot -d results tests/
```

Reports are generated in `results/report.html` and `results/log.html`.
