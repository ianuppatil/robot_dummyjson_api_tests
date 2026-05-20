# Robot API Tests

A simple Robot Framework API test suite for `https://dummyjson.com` using `robotframework-requests`.

## Test coverage

The suite validates:

- HTTP `200` for `GET`, `POST`, `PUT`, and `DELETE`
- HTTP `304` for conditional `GET` using `ETag`
- HTTP `401` for unauthorized access (`GET /auth/me`)

Test file: `tests/dummyjson_api_tests.robot`

## Project structure

- `tests/dummyjson_api_tests.robot` - 5 API test cases
- `resources/keywords/api_keywords.robot` - reusable Robot keywords
- `resources/variables/api_variables.robot` - base URL, paths, and credentials
- `requirements.txt` - Python dependencies
- `.github/workflows/robot-api.yml` - CI workflow for GitHub Actions

## Prerequisites

- Python `3.10+`
- Internet access (tests call public APIs on DummyJSON)
- Optional: Git (only if you want to clone the repo)

## 1) Get the project

If you already have the project folder, skip this section.

```bash
git clone <your-repository-url>
cd robot_api_tests
```

## 2) Create and activate virtual environment

### Windows PowerShell

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

If PowerShell blocks activation, run this once in the same terminal and retry:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### macOS/Linux

```bash
python3 -m venv .venv
source .venv/bin/activate
```

## 3) Install dependencies

```bash
python -m pip install --upgrade pip
pip install -r requirements.txt
```

## 4) Run the tests

### Windows PowerShell

```powershell
robot -d reports tests\dummyjson_api_tests.robot
```

### macOS/Linux

```bash
robot -d reports tests/dummyjson_api_tests.robot
```

## 5) Check results

After execution, open these generated files:

- `reports/report.html`
- `reports/log.html`
- `reports/output.xml`

Expected console summary when all pass:

- `5 tests, 5 passed, 0 failed`

## Authentication behavior

The suite first tries the credentials requested in this project:

- username: `kminchelle`
- password: `0lelplR`

If those demo credentials are rejected by DummyJSON, the suite uses a fallback demo user so local runs and CI remain stable.

## Common troubleshooting

- `robot: command not found` -> make sure virtual environment is activated and dependencies are installed.
- SSL/proxy issues in corporate networks -> configure `HTTPS_PROXY`/`HTTP_PROXY` in your shell, then rerun.
- Intermittent API/network failures -> rerun test command; these tests depend on an external public service.

## Run in GitHub Actions

Workflow file: `.github/workflows/robot-api.yml`

On push/PR to `main`, GitHub Actions will:

1. Set up Python
2. Install dependencies
3. Run Robot tests
4. Upload `reports/` as artifact
