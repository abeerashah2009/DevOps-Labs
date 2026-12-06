# Production-Ready Flask Inventory API

A containerised inventory management API built with Python, Flask, SQLAlchemy, pytest, Gunicorn, Docker Compose and Nginx.

## Overview

This project demonstrates the development, testing, hardening and deployment of a production-style Flask REST API.

## Technology Stack

- Python 3.12
- Flask 3
- Flask-SQLAlchemy
- SQLite
- pytest and pytest-cov
- Gunicorn
- Docker and Docker Compose
- Nginx
- Linux / Ubuntu

## Features

- Flask application factory and environment-based configuration
- Modular API and health-check blueprints
- SQLAlchemy persistence and database CLI commands
- Inventory CRUD operations
- SKU validation and duplicate protection
- Search and quantity filtering
- JSON error handling
- Request ID generation and structured logging
- Liveness and readiness health endpoints
- Gunicorn production serving
- Non-root Docker container
- Nginx reverse proxy
- Persistent Docker named volume
- Multi-container deployment and API scaling

## Testing

Automated tests cover application configuration, health checks, request IDs, CLI commands, API CRUD operations, validation and error handling.

**Verified results:**
- 28 tests passed
- 0 failures
- 97.06% total coverage
- Required coverage threshold: 85%

## Container Deployment

The application is deployed with Docker Compose using:
- Flask API service
- Nginx reverse proxy
- Persistent named data volume
- Non-root runtime user (UID 10001)

The API is exposed locally through port `8080`.

## Validation

The project validation script checks the completed lab tasks, including application configuration, testing, Gunicorn, Docker image security, Nginx routing, CRUD operations and persistent storage.

Final validation result: **15 passed, 0 failed**.

## Evidence

Task-by-task implementation and verification records are available in the `evidence/` directory.

## Security Notes

- Production secret values are supplied through environment configuration.
- Secret files and local databases are excluded from version control.
- The container runs as a non-root user.
- The application directory is not writable by the runtime user.
- Health checks and reverse-proxy headers are configured.

## Project Structure

```text
.
├── inventory/
├── warmup/
├── tests/
├── nginx/
├── evidence/
├── instance/
├── Dockerfile
├── compose.yaml
├── gunicorn.conf.py
├── wsgi.py
├── validate.sh
└── README.md
```

## Running Tests

```bash
.venv/bin/python -m pytest -q \
  --cov=inventory \
  --cov-report=term-missing \
  --cov-fail-under=85
```

## Running the Deployment

```bash
docker compose up -d --build
docker compose ps
```

Access the API at:

`http://localhost:8080`

---

**Project status:** All eight lab tasks completed and validated successfully.
