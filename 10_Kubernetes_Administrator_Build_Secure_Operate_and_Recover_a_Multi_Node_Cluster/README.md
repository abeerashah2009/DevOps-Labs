
# Kubernetes Administrator: Build, Secure, Operate and Recover a Multi-Node Cluster

## Lab Overview
Built and operated a multi-node Kubernetes cluster using kind, Docker, Kubernetes, and Calico CNI.

## Environment
- OS: Ubuntu 24.04.5 LTS
- Kubernetes: v1.30.4
- Cluster: kind-cka
- Nodes: 1 Control Plane, 2 Worker Nodes
- Container Runtime: containerd
- CNI: Calico v3.28.2
- Ingress: ingress-nginx
- Metrics: metrics-server
- Package Manager: Helm

## Tasks Completed

### Task 1 – Cluster Deployment
- Created a multi-node Kubernetes cluster.
- Configured control-plane and worker nodes.
- Installed and verified Calico networking.

### Task 2 – Authentication and RBAC
- Created Alice user credentials using CSR.
- Configured Role and RoleBinding.
- Created the ops namespace and node-viewer ServiceAccount.
- Verified RBAC permissions.

### Task 3 – Workloads and Scheduling
- Configured ResourceQuota and LimitRange.
- Created ConfigMaps and Secrets.
- Deployed frontend and backend workloads.
- Practised rollout, rollback, Jobs, metrics-server, and HPA.

### Task 4 – Services, DNS and Ingress
- Configured ClusterIP and NodePort services.
- Verified CoreDNS.
- Installed ingress-nginx.
- Configured application ingress access.

### Task 5 – Network Policies
- Implemented default-deny ingress.
- Allowed ingress traffic to frontend.
- Allowed frontend-to-backend communication.
- Configured DNS egress access.

### Task 6 – Persistent Storage
- Created static PersistentVolume and PersistentVolumeClaim.
- Verified application data persistence.
- Configured dynamic provisioning using the standard StorageClass.
- Deployed a two-replica StatefulSet.

### Task 7 – Maintenance and Disaster Recovery
- Practised node drain and uncordon.
- Created an etcd snapshot.
- Simulated cluster data loss.
- Restored etcd from the saved snapshot.
- Verified restored Kubernetes resources and application availability.

### Task 8 – Troubleshooting
- Recovered a stopped worker kubelet.
- Repaired the scheduler static Pod manifest.
- Fixed the backend Service selector.
- Corrected the invoice workload node scheduling label.
- Verified all repaired components.

## Final Verification

- All 3 Kubernetes nodes: Ready
- Control-plane components: Running
- etcd Pod: 1/1 Running
- etcd endpoint health: Healthy
- Backend Deployment: 2/2 Ready
- Frontend Deployment: 3/3 Ready
- Invoice Deployment: 1/1 Ready
- Nightly report Job: Complete
- PersistentVolumeClaims: Bound
- Network Policies: Configured
- Metrics Server: Running
- Helm metrics-server release: Deployed
- Shop Ingress HTTP response: 200

## Evidence

Task-by-task command outputs and verification records are stored in the `evidence/` directory.

## Notes

- The optional Challenge Extension is not included in this completion summary.
- Final verification was performed against the running cluster.
- The etcd snapshot and recovery evidence are retained separately under `~/k8s-lab/backups/`.
