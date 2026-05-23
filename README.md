# Robot API Tests

Robot Framework API automation suite for `https://dummyjson.com` using `robotframework-requests`.

## Scope

This suite covers:

- HTTP `200` for `GET`, `POST`, `PUT`, and `DELETE`
- HTTP `304` using conditional `GET` with `ETag`
- HTTP `401` for unauthorized access to `/auth/me`
- Authentication flow with bearer token
- Response content assertions and schema validation assertions
- One dedicated full schema validation test for `GET /products/1`
- 6 API test cases total

## Project layout

- `tests/dummyjson_api_tests.robot` - API test cases
- `resources/keywords/api_keywords.robot` - aggregator resource importing split keyword files
- `resources/keywords/common_keywords.robot` - shared session setup and teardown keywords
- `resources/keywords/schema_keywords.robot` - reusable JSON schema builder keywords
- `resources/keywords/product_keywords.robot` - product endpoint test keywords
- `resources/keywords/auth_keywords.robot` - authentication endpoint test keywords
- `resources/variables/api_variables.robot` - environment and credential variables
- `resources/libraries/schema_validator.py` - JSON schema validation helper
- `requirements.txt` - Python dependencies
- `.github/workflows/robot-api.yml` - CI workflow

## Prerequisites

- Python `3.10+`
- Internet access to `https://dummyjson.com`
- Optional: Git (to clone project)

## Setup

If you already have this project locally, skip clone.

```bash
git clone https://git.toptal.com/Anup-patil/robot_dummyjson_api_tests.git
cd robot_api_tests
```

### Windows PowerShell

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
```

If activation is blocked:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### macOS/Linux

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
```

## Run tests

If your network policy blocks DummyJSON behind VPN, disconnect VPN before running tests.

### Run full suite

```powershell
robot -d reports tests\dummyjson_api_tests.robot
```

### Run by tags

```powershell
robot -d reports -i auth tests\dummyjson_api_tests.robot
robot -d reports -i get tests\dummyjson_api_tests.robot
robot -d reports -i cache tests\dummyjson_api_tests.robot
```

## Reports

Robot generates HTML and XML reports in `reports/`:

- `reports/report.html`
- `reports/log.html`
- `reports/output.xml`

## Assertions implemented

The suite includes:

- status-code assertions
- response-content assertions (required keys and important values)
- schema validation assertions for key response payloads
- full schema validation for `GET /products/1` in test case `06`

## Authentication notes

Primary credentials configured:

- username: `kminchelle`
- password: `0lelplR`

If primary login is rejected by the demo API, the suite uses fallback demo credentials to keep runs stable in local and CI environments.

Authenticated requests use:

- `Authorization: Bearer <accessToken>`

## Known limitations

- This suite depends on a public third-party API and internet availability.
- Demo credentials and payload contracts may change over time.
- Network or upstream instability can cause intermittent failures.

## CI

Workflow file: `.github/workflows/robot-api.yml`

On push/PR to `main`, CI:

1. Sets up Python
2. Installs dependencies
3. Executes Robot tests
4. Uploads `reports/` artifact
