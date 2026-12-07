# Vagrant: Reproducible Multi-Machine Environments, Custom Boxes, Provisioning and Troubleshooting

## Project Overview

This lab demonstrates how to build and manage reproducible development and operations environments using Vagrant with the Docker provider.

The project covers custom Ubuntu base boxes, versioned box releases, automated provisioning, multi-machine networking, load balancing, Ansible configuration management, YAML-driven fleet definitions, lifecycle triggers, and systematic troubleshooting.

All seven tasks were implemented and tested on Ubuntu 24.04.5 using Vagrant and Docker.

## Environment

| Component | Details |
|---|---|
| Operating System | Ubuntu 24.04.5 |
| Virtualization Provider | Docker |
| Vagrant | 2.4.x |
| Docker Engine | 29.x |
| Ansible Core | 2.17.7 |
| Base Box | devops/ubuntu2404 |
| Box Versions | 1.0.0 and 1.1.0 |
| Automation Language | Ruby, YAML, Bash |
| Web Server | Nginx |
| Application | Python HTTP application |
| Evidence Directory | `evidence/` |

## Repository Structure

```text
06_Vagrant_Reproducible_Multi_Machine_Environments_with_Custom_Boxes_Provisioning_and_Troubleshooting/
├── README.md
└── evidence/
    ├── task-01-image-build.txt
    ├── task-01-first-machine.txt
    ├── task-02-publish-box.txt
    ├── task-02-box-add.txt
    ├── task-02-smoke-test.txt
    ├── task-03-provision.txt
    ├── task-03-web-tests.txt
    ├── task-03-reboot-verification.txt
    ├── task-04-setup.txt
    ├── task-04-cluster-start.txt
    ├── task-04-cluster-tests.txt
    ├── task-04-recovery-check.txt
    ├── task-05-ansible-provision.txt
    ├── task-05-inventory-and-env.txt
    ├── task-05-reboot-verification.txt
    ├── task-06-box-release.txt
    ├── task-06-fleet-and-triggers.txt
    ├── task-07-drill-a.txt
    ├── task-07-drill-b-c.txt
    └── task-07-drill-d-e.txt
```

The working Vagrant projects and custom box build files were maintained separately under `~/vagrant-lab`.

## Task 1: Custom Ubuntu Base Image and First Machine

Built a reusable Ubuntu 24.04 Docker image for Vagrant.

Implementation:
- Created a custom Docker image.
- Added a dedicated `vagrant` user with UID 1000.
- Configured passwordless sudo for the lab user.
- Installed and configured OpenSSH.
- Added box release metadata at `/etc/box-release`.
- Configured the container command to run SSH in the foreground.
- Created a Vagrant private key outside the Git repository.
- Started and tested the first Vagrant machine.

Verification:
- Confirmed Vagrant could create and access the machine.
- Tested SSH connectivity and sudo access.
- Tested plain SSH using the generated SSH configuration.
- Halted, restarted and destroyed the test machine.
- Confirmed the machine was cleaned up.

Result: Completed successfully.

## Task 2: Custom Box Publishing and Version Catalog

Created a reusable box publishing workflow.

Implementation:
- Created `publish-box.sh`.
- Built the custom Docker image.
- Assembled the `.box` archive.
- Added box metadata and embedded Vagrant configuration.
- Generated a catalog containing version and SHA256 checksum information.
- Added the custom box to the local Vagrant installation.

Published release:

`devops/ubuntu2404` — version `1.0.0`

Verification:
- Confirmed the box archive was generated.
- Confirmed the catalog contained the version and checksum.
- Added the box successfully.
- Created a temporary test project.
- Started the test machine and checked `/etc/box-release`.
- Destroyed the test machine after verification.

Result: Completed successfully.

## Task 3: Nginx Web Server and Provisioning

Created a Vagrant-managed web server with a synced folder and automated provisioning.

Implementation:
- Created a Vagrant project named `web`.
- Configured the custom Ubuntu box version `1.0.0`.
- Configured hostname `web01`.
- Forwarded host port `8080` to guest port `80`.
- Synced the host website directory into the guest.
- Created an Nginx site configuration.
- Created a shell provisioning script.
- Added a health endpoint and metadata endpoint.

Verification:
- Validated the Vagrantfile.
- Started the web machine.
- Confirmed the Nginx configuration.
- Checked the homepage using curl.
- Checked `/healthz`.
- Checked `/meta/info.txt`.
- Confirmed host-side website changes appeared through the synced folder.
- Halted and restarted the machine.
- Confirmed the always-run startup provisioner restored the web service.

Result: Completed successfully.

## Task 4: Multi-Machine Application Cluster and Load Balancer

Built a three-machine application topology.

| Machine | Private IP | Role |
|---|---|---|
| app1 | 192.168.60.11 | Python application |
| app2 | 192.168.60.12 | Python application |
| lb | 192.168.60.10 | Nginx load balancer |

Implementation:
- Created a Python HTTP application.
- Configured two application machines.
- Configured private networking and host mappings.
- Installed and configured Nginx on the load balancer.
- Configured an upstream with both application servers.
- Forwarded host port `8090` to the load balancer.
- Added application health checks.

Verification:
- Started all three machines.
- Tested direct access to the application servers.
- Checked application health endpoints.
- Confirmed load-balancer responses reached both application nodes.
- Stopped app2 to test failure handling.
- Confirmed requests continued to reach app1.
- Restarted app2.
- Confirmed app2 recovered and both backends received requests again.

Result: Completed successfully.

## Task 5: Ansible Application Provisioning

Replaced the application-tier shell deployment with Ansible provisioning.

Implementation:
- Installed and used Ansible Core 2.17.7 in a Python virtual environment.
- Created an Ansible playbook.
- Created a Jinja2 environment template.
- Used Ansible file, copy, template, command, shell, wait_for, URI and assert tasks.
- Configured app-specific environment variables.
- Configured app1 with blue and app2 with green.
- Set application version to `2.0`.
- Configured Vagrant to run the Ansible provisioner for the application machines.

Verification:
- Passed the Ansible syntax check.
- Deployed the application to app1 and app2.
- Confirmed both application health checks.
- Ran Ansible a second time and confirmed idempotence with `changed=0`.
- Inspected the generated Ansible inventory.
- Confirmed the environment files contained the correct per-machine values.
- Halted and restarted app1.
- Confirmed Ansible restored the application and its health endpoint.

Result: Completed successfully.

## Task 6: Box Release 1.1.0, Data-Driven Fleet and Triggers

Published a new base box release containing `jq`.

Implementation:
- Published `devops/ubuntu2404` version `1.1.0`.
- Installed `jq` in the new image.
- Updated the local box catalog.
- Used `vagrant box outdated --global` to detect the newer version.
- Updated the installed box collection.
- Created a YAML-driven fleet inventory.
- Created a Vagrantfile that loads machine settings from YAML.
- Configured per-machine box versions, hostnames, IP addresses and Docker container names.
- Added a role provisioner that writes `/etc/fleet-role`.
- Added host-side lifecycle triggers.
- Added a guest-side trigger to report `/etc/box-release`.

Fleet:

| Machine | IP Address | Box Version | Role |
|---|---|---|---|
| tools | 192.168.70.20 | 1.1.0 | tooling |
| legacy | 192.168.70.21 | 1.0.0 | legacy-app |
| scratch | 192.168.70.22 | 1.1.0 | scratch |

Verification:
- Confirmed both box versions were installed.
- Confirmed tools used version `1.1.0` and had `jq`.
- Confirmed legacy remained pinned to `1.0.0`, where `jq` was not installed.
- Confirmed scratch did not start automatically.
- Started and destroyed scratch explicitly.
- Verified the `up` and `destroy` events in `fleet-events.log`.
- Ran `vagrant box prune --dry-run` without deleting the older release.

Result: Completed successfully.

## Task 7: Troubleshooting Drills

Created a deliberately broken Vagrant environment and resolved five troubleshooting scenarios.

### Drill A: Configuration Errors

Faults:
- Invalid hostname containing an underscore.
- Typo in `config.vm.network`.
- Missing synced-folder host directory.

Fixes:
- Changed the hostname to `tshoot-01`.
- Corrected the network setting.
- Created the required content directory.

Verification: `vagrant validate` passed.

### Drill B: Host Port Collision

Fault:
- Host port `8080` was already in use by the web machine from Task 3.

Diagnosis:
- Inspected Docker container port mappings.
- Used `ss` to identify the listening port.

Fix:
- Changed the forwarded host port to `8095`.
- Recreated the machine.

Result: Machine started with the corrected port.

### Drill C: Provisioner Failure

Fault:
- The provisioning script attempted to install the misspelled package `ngnix`.

Fix:
- Corrected the package name to `nginx`.
- Used `vagrant provision` to rerun provisioning without recreating the machine.

Verification:
- Nginx installed successfully.
- Provisioning completed.
- HTTP returned `tshoot ok`.

### Drill D: Machine Boot Timeout

Fault:
- The Docker provider command was overridden with `sleep infinity`.
- SSH could not start because the image's original SSH command was replaced.

Diagnosis:
- Inspected the container using Docker.
- Checked its configured command.
- Used `docker exec` to inspect running processes.
- Used `VAGRANT_LOG=info` to inspect provider activity.

Fix:
- Restored the reference Vagrantfile.
- Recreated the machine with the original SSH command.

Result: Vagrant booted successfully and the HTTP check passed.

### Drill E: State Drift

Fault:
- The container was manually removed outside Vagrant.

Fix:
- Checked the machine status.
- Pruned stale Vagrant global-status entries.
- Used `vagrant up` to recreate the machine.

Verification:
- Confirmed the container was recreated.
- Confirmed provisioning ran again.
- Confirmed HTTP returned `tshoot ok`.
- Confirmed the original SSH container command and hostname.

Result: Completed successfully.

## Final Validation

Executed the lab validation script:

`~/vagrant-lab/check-lab.sh`

Validation results:

| Area | Result |
|---|---|
| Vagrant and Docker setup | PASS |
| Custom image and first machine | PASS |
| Box catalog and versions | PASS |
| Nginx web project | PASS |
| Application cluster | PASS |
| Ansible provisioning | PASS |
| Data-driven fleet | PASS |
| Lifecycle triggers | PASS |
| Troubleshooting environment | PASS |

**Final result: 27 passed, 0 failed.**

## Evidence

Task evidence is stored in the `evidence/` directory.

Evidence includes:
- Build and box publishing output.
- Vagrant provisioning output.
- HTTP and health-check results.
- Multi-machine cluster tests.
- Load-balancer recovery tests.
- Ansible deployment and idempotence results.
- Generated Ansible inventory and environment variables.
- Box release and fleet trigger output.
- Troubleshooting error output and recovery verification.

Only actual lab execution results were recorded in the evidence files.

## Key Learning Outcomes

- Building reusable custom Vagrant boxes with Docker.
- Managing versioned box releases and checksums.
- Using Vagrantfiles as executable Ruby configuration.
- Creating multi-machine environments with private networking.
- Configuring forwarded ports and synced folders.
- Automating machine setup with shell provisioners.
- Managing application configuration with Ansible and Jinja2.
- Building data-driven fleets from YAML.
- Using Vagrant lifecycle triggers.
- Diagnosing port collisions, configuration errors, provisioning failures, boot timeouts and state drift.
- Verifying infrastructure through repeatable command-line tests.

## Conclusion

All seven lab tasks were implemented and verified. The final validation script reported **27 passed and 0 failed**.

The completed work demonstrates practical skills in Vagrant automation, Docker-based machine management, custom box publishing, infrastructure provisioning, Ansible configuration management, multi-machine networking, lifecycle automation and troubleshooting.
