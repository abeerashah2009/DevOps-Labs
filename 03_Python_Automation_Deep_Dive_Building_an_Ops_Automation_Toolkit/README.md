# Python Automation Deep Dive — OpsKit

## Project Overview

OpsKit is a Python-based operations automation toolkit. It combines common system administration and DevOps tasks into a single command-line interface.

## Tasks Completed

1. Project bootstrap, dependencies and shared logging
2. Log analysis with regex, generators and exit codes
3. Safe subprocess execution, system checks and archiving
4. REST API client with pagination and retries
5. Docker SDK container management
6. YAML and Jinja2 configuration automation
7. Paramiko SSH fleet automation and SFTP verification
8. CLI packaging, unit tests and scheduled reporting

## Technologies Used

- Python 3.12
- Bash
- Docker and Docker SDK
- Flask and REST APIs
- PyYAML and Jinja2
- Paramiko and SSH
- Pytest
- Linux and Cron

## Project Structure

- `opskit/` — Python automation modules and CLI
- `tests/` — Unit tests
- `config/` — Environment and fleet configuration
- `templates/` — Configuration templates
- `cron/` — Scheduled reporting configuration
- `evidence/` — Task-by-task evidence
- `data/` — Sample log data
- `reports/` — Generated reports
- `build/` — Rendered configuration output

## Installation

Create and activate the virtual environment:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Install dependencies and the package:

```bash
pip install -r requirements.txt
pip install -e .
```

## CLI Commands

```bash
opskit --help
opskit --version
opskit logs --help
opskit sys --help
opskit api --help
opskit docker --help
opskit render --help
opskit fleet --help
```

## Testing

Run the unit tests:

```bash
python -m pytest
```

**Verification:** 13 tests passed.

## Scheduled Reporting

The cron configuration is available in `cron/opskit.cron`.

It runs the access-log report every minute for the lab exercise and uses `flock` to prevent overlapping executions.

## Evidence

Task-by-task verification records for Tasks 1–8 are available in the `evidence/` directory.

## Security

- Keep secrets and credentials out of source control.
- Never commit private SSH keys.
- SSH host-key verification is enabled.
- Generated data, reports, virtual environments and known-host files are excluded through `.gitignore`.

## Project Status

Core Tasks 1–8 completed and verified.
