# Robot Framework Web + API Starter

[![Robot Framework Tests](https://github.com/Mcube333/Robot-Framework-selenium/actions/workflows/tests.yml/badge.svg)](https://github.com/Mcube333/Robot-Framework-selenium/actions/workflows/tests.yml)

Clean starter framework for **Web UI** (`SeleniumLibrary`) and **API** (`RequestsLibrary`) automation using keyword-driven separation.

## Structure

```text
├── .github/workflows/tests.yml   # CI pipeline
├── resources/
│   ├── api.resource              # API session & request keywords
│   └── login.resource            # Web locators & login keywords
├── tests/
│   ├── api_test.robot            # API smoke + negative tests
│   └── web_test.robot            # Web UI smoke + negative tests
└── requirements.txt
```

## Setup

```bash
python -m venv .venv
.venv\Scripts\activate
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
