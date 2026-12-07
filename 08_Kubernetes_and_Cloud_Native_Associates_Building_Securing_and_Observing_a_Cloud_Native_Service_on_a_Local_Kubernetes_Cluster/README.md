# Kubernetes and Cloud Native Associates – Local Kubernetes Cluster Lab

## Overview

This lab demonstrates building, deploying, securing, troubleshooting, and monitoring a containerised Python application on a local multi-node Kubernetes cluster using Kind.

## Environment

- Ubuntu 24.04
- Kind v0.23.0
- Kubernetes v1.30
- kubectl v1.30.2
- Helm v3.15.2
- Three-node cluster: one control plane and two workers
- Calico CNI

## Application

A containerised Flask application with:

- `/healthz` – health check
- `/readyz` – readiness check
- `/metrics` – application metrics
- `/work` – workload endpoint

The application uses a non-root container user and Kubernetes security controls.

## Tasks Completed

1. **Cluster Setup:** Created a three-node Kind cluster and configured Calico networking.
2. **Kubernetes Architecture:** Inspected cluster components, API resources, and control-plane architecture.
3. **Containerisation:** Built and deployed the Python Flask application as a container image.
4. **Deployment and Services:** Configured namespaces, ConfigMaps, Secrets, probes, resource limits, security context, ClusterIP, and NodePort services.
5. **Rollouts and Troubleshooting:** Practised rolling updates, rollback, image troubleshooting, and service configuration recovery.
6. **Scheduling and Storage:** Tested node labels, taints, tolerations, Jobs, StatefulSets, persistent volumes, and DNS.
7. **Security:** Configured least-privilege RBAC, Pod Security Admission, and ingress NetworkPolicies.
8. **Observability and Autoscaling:** Installed Metrics Server and Prometheus, configured monitoring access, and tested CPU-based HPA scaling.

## Key Verification Results

- Three Kubernetes nodes registered and Ready.
- Application deployment and services verified.
- RBAC permissions tested, including allowed and denied operations.
- Default-deny ingress policy and frontend/monitoring allow policies configured.
- Prometheus successfully scraped all three application targets.
- Metrics Server provided node and pod resource metrics.
- HPA scaled the application from 2 to 6 replicas under load.
- After load generation stopped, HPA returned the deployment to its minimum of 2 replicas.

## Repository Structure

```text
.
├── app/
│   ├── app.py
│   ├── Dockerfile
│   └── requirements.txt
├── evidence/
│   ├── 00-environment-setup.txt
│   ├── 01-kubernetes-tools-install.txt
│   ├── 01-tools-verification.txt
│   ├── 02-task1-final-verification.txt
│   ├── 02-task1-multinode-calico.txt
│   ├── 03-task2-architecture-api.txt
│   ├── 04-task3-containerise-application.txt
│   ├── 05-task4-deployment-services.txt
│   ├── 06-task5-rollouts-troubleshooting.txt
│   ├── 07-task6-scheduling-storage.txt
│   ├── 08-task7-security.txt
│   ├── 09-task8-observability-autoscaling.txt
│   └── task2-answers.txt
├── k8s/
├── scripts/
└── README.md
```

## Evidence

The `evidence/` directory contains command outputs and verification results collected during the lab tasks.

## Notes

Prometheus persistence was disabled for this local lab environment. The cluster and its workloads are intended for demonstration and learning purposes.
