# Kubernetes Application Developer: Ship, Secure, Observe and Release a Cloud-Native Inventory Service

## Overview
Deployed a cloud-native inventory application on a local Kubernetes cluster using k3d.

## Environment
- Ubuntu 24.04.5 LTS
- Kubernetes / k3s v1.30.6
- k3d v5.7.4
- Docker, kubectl, Helm v3, Kustomize

## Completed Tasks
1. Built and shipped the inventory application.
2. Configured namespaces, ConfigMaps, and Secrets.
3. Deployed multi-container workloads with persistent storage and security controls.
4. Configured observability and performed troubleshooting.
5. Practised rolling updates and rollbacks.
6. Configured Ingress, middleware, and NetworkPolicies.
7. Deployed batch workloads and configured RBAC.
8. Installed and managed the application using Helm.

## Challenge Extension: Kustomize Canary
- Built and imported the v3 application image.
- Created a Kustomize base and canary overlay.
- Deployed and verified the v3 canary alongside stable v2.
- Observed traffic reaching both versions through the configured Service.
- Removed canary resources and verified three stable v2 replicas.

## Evidence
All task evidence is stored in `evidence/`:
- 00-environment-precheck.txt
- 01-task1-build-and-ship.txt
- 02-task2-namespace-config-secrets.txt
- 03-task3-multi-container-storage-security.txt
- 04-task4-observability-troubleshooting.txt
- 05-task5-rolling-updates-rollback.txt
- 06-task6-ingress-middleware-networkpolicies.txt
- 07-task7-batch-workloads-rbac.txt
- 08-task8-helm-release.txt
- 09-kustomize-canary-extension.txt

## Final Status
- Tasks 1–8 completed.
- Kustomize Canary Challenge completed.
- Stable inventory API verified with three ready v2 replicas.
- Canary resources removed.

## Skills Demonstrated
Kubernetes, Docker, k3d, kubectl, Helm, Kustomize, ConfigMaps, Secrets, PersistentVolumes, Deployments, Services, Ingress, NetworkPolicies, RBAC, Jobs, CronJobs, rolling updates, rollbacks, and canary releases.
