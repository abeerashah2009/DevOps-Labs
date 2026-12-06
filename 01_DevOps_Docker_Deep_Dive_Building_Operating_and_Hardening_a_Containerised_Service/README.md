# DevOps Docker Deep Dive: Building, Operating and Hardening a Containerised Service

## Overview

**Scenario:** Production-ready deployment of a Python Flask hit-counter microservice backed by Redis on Ubuntu 24.04 using Docker.

## Tasks Completed

### Task 1 — Docker Engine Installation and Daemon Configuration
- Installed and verified Docker Engine 27.5.1 and Docker Compose.
- Configured Docker daemon logging, log rotation and live restore.
- Validated Docker daemon configuration and ran the Hello World test.

### Task 2 — Production-Grade Container Image
- Built a naive Flask application image and examined its security weaknesses.
- Created an optimised multi-stage Dockerfile.
- Used pinned Python dependencies, Gunicorn and a non-root application user.
- Added health checks, OCI labels and `.dockerignore`.

### Task 3 — Networking and Service Discovery
- Compared default bridge networking with a user-defined bridge.
- Configured container DNS-based service discovery.
- Connected Flask to Redis and tested application readiness.
- Diagnosed and corrected a network connectivity issue.

### Task 4 — Persistent Storage
- Tested ephemeral container storage.
- Created named Docker volumes and verified data persistence.
- Backed up and restored Redis data.
- Tested bind mounts, permissions and tmpfs storage.

### Task 5 — Runtime Operations
- Configured memory, CPU and process limits.
- Tested restart policies and health checks.
- Examined container logs and Docker events.
- Demonstrated OOM termination and restart behaviour.

### Task 6 — Private Registry, Tags and Digests
- Deployed a local private Docker registry.
- Tagged and pushed application images.
- Verified image tags and immutable digests.
- Pulled an image by digest and exported an image backup.

### Task 7 — Multi-Tier Compose Stack
- Deployed Flask, Redis and Nginx using Docker Compose.
- Scaled the Flask service to three replicas.
- Configured internal networking and health checks.
- Tested load balancing, scaling behaviour and image rollback.

### Task 8 — Image Scanning and Runtime Hardening
- Scanned naive and optimised images using Trivy 0.56.2.
- Generated JSON vulnerability reports.
- Configured a fixable-critical vulnerability CI gate.
- Applied read-only root filesystems, tmpfs, dropped capabilities and no-new-privileges.
- Diagnosed Nginx capability requirements and restored only the required capabilities.
- Verified non-root execution and runtime security settings.

## Technology Stack

- Ubuntu 24.04
- Docker Engine 27.5.1
- Docker Compose
- Python 3.12
- Flask and Gunicorn
- Redis 7.2
- Nginx 1.27
- Trivy 0.56.2
- Linux networking and storage

## Repository Structure

```text
01_DevOps_Docker_Deep_Dive_Building_Operating_and_Hardening_a_Containerised_Service/
├── app/
├── backup/
├── bindtest/
├── evidence/
├── reports/
└── stack/
```

## Evidence and Reports

- `evidence/` contains task-by-task implementation notes and verification results.
- `reports/naive.json` contains the naive image scan results.
- `reports/hitcounter-1.1.0.json` contains the optimised image scan results.
- `stack/` contains the Docker Compose configuration and Nginx configuration.

## Key Learning Outcomes

- Building and optimising production-oriented Docker images.
- Managing container networking, DNS and persistent storage.
- Operating containers with resource limits and restart policies.
- Deploying and scaling multi-service applications with Compose.
- Managing private registries, image tags and digests.
- Scanning container images and applying runtime security controls.
