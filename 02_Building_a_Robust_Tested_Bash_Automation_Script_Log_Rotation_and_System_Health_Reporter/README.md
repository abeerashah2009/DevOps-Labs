# Healthrep - Bash Automation and System Health Reporter

## Overview
Healthrep is a Bash automation tool for Linux log rotation and system health monitoring.

## Features
- Bash strict mode and reusable functions
- Safe configuration parsing
- CLI options and validation
- Log rotation and gzip compression
- Archive retention and empty log cleanup
- Dry-run support
- JSON system health reports
- Disk, memory, HTTP and systemd checks
- Error handling, traps and process locking
- Syslog and journald integration
- Bats automated tests
- ShellCheck and shfmt checks
- Pre-commit quality gate
- systemd service and timer
- Cron scheduling

## Project Structure
- bin/ - Main healthrep command
- lib/ - Shared, rotation and health functions
- scripts/ - Helper and quality-check scripts
- test/ - Bats test suites
- deploy/ - Deployment configuration and systemd units
- githooks/ - Git pre-commit hook
- evidence/ - Task 1 to Task 7 evidence
- PITFALLS.md - Bash strict-mode notes

## Requirements
- Linux / Ubuntu
- Bash
- ShellCheck
- shfmt
- Bats
- jq
- curl
- gzip
- flock
- systemd

## Usage

Check version:
    bin/healthrep -V

Show help:
    bin/healthrep --help

Generate sample logs:
    scripts/make-sample-logs.sh sandbox/logs

Run quality checks:
    scripts/check.sh

## Exit Codes
- 0: Successful run
- 1: Runtime error
- 2: Invalid option or configuration
- 4: Another instance is running
- 10: Health threshold breach
- 143: SIGTERM received

## Deployment
The deploy directory contains the healthrep configuration,
systemd service and systemd timer.

The tool can also be scheduled through cron.

## Testing
Automated tests are written with Bats.
The quality check runs ShellCheck, shfmt and Bats tests.
The pre-commit hook runs the quality checks before commits.

## Evidence
Task-by-task implementation and verification records
are stored in the evidence directory.

## Safety
- Review paths and retention settings before deployment.
- Use dry-run mode before log rotation.
- Do not commit secrets or production logs.
