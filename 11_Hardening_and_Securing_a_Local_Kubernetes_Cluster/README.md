# Hardening and Securing a Local Kubernetes Cluster

## Lab Environment
- Kubernetes: v1.30
- Cluster: `secure-lab`
- Nodes: `secure-lab-control-plane`, `secure-lab-worker`
- Namespace: `shop`

## Task 7: Runtime Threat Detection and Audit Log Forensics

### 7.1 Resource Check
Checked available system memory before installing runtime monitoring components.

### 7.2 Falco Installation
- Installed Falco using Helm.
- Configured the modern eBPF driver.
- Deployed Falco as a DaemonSet.
- Verified both node pods are `2/2 Running`.
- Added a custom rule to detect package-manager execution inside containers.
- Verified `shop-rules.yaml` loaded successfully.

### 7.3 Runtime Attack Simulation
- Created the `sandbox` namespace.
- Started an attacker test pod using the locally available nginx-unprivileged image.
- Attempted to read `/etc/shadow`.
- Executed `apk add --no-cache nmap`.
- Falco detected the package-manager execution and recorded the pod, namespace, container, and image details.

### 7.5 Kubernetes Audit Log Forensics
- Collected the Kubernetes API audit log from the control-plane node.
- Queried audit events for exec requests into the `sandbox` namespace.
- Identified `kubernetes-admin` as the user associated with the attacker pod exec events.
- No matching `dev-alice` HTTP 403 events were found in the collected log.
- Created and deleted the `temp-token` secret in the `shop` namespace.
- Confirmed the deletion event was recorded with response code `200`.
- Checked that the literal test value `abc` was not present in the collected audit log.

### Evidence
Task 7 evidence is stored in the `evidence/` directory:

- `07-02-falco-install.txt`
- `07-03-attack-simulation.txt`
- `07-05-audit-forensics.txt`
- `07-06-final-verification.txt`

The collected audit log is saved as `audit.log`.

### Final Verification
- Falco DaemonSet: 2 desired, 2 ready.
- Falco pods: both `2/2 Running`.
- Custom rule: loaded successfully.
- Runtime package-manager detection: confirmed in Falco logs.
- Attacker test pod: `Running`.
- Kubernetes audit events: collected and queried.
