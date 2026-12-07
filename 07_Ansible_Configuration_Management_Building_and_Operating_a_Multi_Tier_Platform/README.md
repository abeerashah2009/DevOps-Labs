# Ansible Configuration Management – Multi-Tier Platform

## Project Overview

This lab demonstrates configuration management and automation using Ansible. A multi-tier application environment was configured, deployed, tested, and validated using Ansible playbooks, roles, inventory files, and custom facts.

## Environment

- Ansible configuration management
- Ubuntu-based managed nodes
- Docker-based lab environment
- One database node: `db1`
- Two web nodes: `web1`, `web2`
- Ansible inventory with production, webservers, and dbservers groups

## Lab Tasks Completed

### Task 1 – Ansible Environment and Inventory
- Configured the Ansible control environment.
- Created the managed-node inventory.
- Verified connectivity to all managed nodes.
- Checked inventory groups and node availability.

### Task 2 – Users and SSH Configuration
- Configured the `alice` user.
- Added the user to the `devops` group.
- Hardened SSH configuration.
- Verified that root SSH login is disabled.

### Task 3 – Custom Facts and Host Variables
- Configured custom Ansible facts.
- Verified the `team=platform` fact.
- Configured host-specific variables.
- Set the `web2` application environment to `canary`.

### Task 4 – Multi-Tier Web Application
- Configured the web tier.
- Deployed the Acme Shop application.
- Verified the web pages on both web nodes.
- Tested the health endpoint.

### Task 5 – Database and Ansible Vault
- Configured the database tier.
- Protected database credentials using Ansible Vault.
- Verified database access from the web tier.
- Confirmed access to the `appdb` database.

### Task 6 – Troubleshooting and Idempotency
- Corrected the broken Ansible playbook.
- Validated playbook syntax.
- Ran Ansible Lint.
- Verified successful deployment and HTTP status response.
- Confirmed idempotent execution.

### Task 7 – Rolling Deployment and Rollback
- Implemented a rolling deployment.
- Used serial execution for web nodes.
- Added health checks.
- Implemented rollback using Ansible rescue tasks.
- Verified both web nodes returned to version `1.1.0` after the rollback test.

### Task 8 – Integrated Site and Reporting
- Created the main `site.yml` playbook.
- Integrated baseline, facts, web, and database playbooks.
- Checked configuration drift.
- Verified full-site idempotency.
- Configured Ansible Lint.
- Generated the inventory report.

## Validation Results

Final validation completed successfully:

- Total checks: 17
- Passed: 17
- Failed: 0

The validation covered node availability, connectivity, inventory, users, SSH security, custom facts, web application, database access, Vault encryption, deployment, rollback, idempotency, linting, and reporting.

## Project Structure

```text
07_Ansible_Configuration_Management_Building_and_Operating_a_Multi_Tier_Platform/
├── ansible.cfg
├── inventory/
├── group_vars/
├── host_vars/
├── playbooks/
├── roles/
├── scripts/
├── reports/
├── evidence/
├── site.yml
├── .ansible-lint
└── README.md
```

## Useful Commands

Check inventory:

```bash
ansible-inventory --graph
```

Test connectivity:

```bash
ansible all -m ansible.builtin.ping
```

Check playbook syntax:

```bash
ansible-playbook site.yml --syntax-check
```

Run the integrated playbook:

```bash
ansible-playbook site.yml
```

Run Ansible Lint:

```bash
ansible-lint
```

Run final validation:

```bash
./scripts/validate.sh
```

## Evidence

Task evidence and final validation output are stored in the `evidence/` directory.

Final validation evidence: `evidence/08-final-validation.txt`

## Conclusion

All eight lab tasks were completed and verified. The final validation passed all 17 checks with zero failures. The environment demonstrates Ansible automation, configuration management, secure credential handling, deployment, rollback, idempotency, and reporting.
