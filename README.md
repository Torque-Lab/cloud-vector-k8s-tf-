# Cloud Vector Kubernetes Infrastructure

Terraform modules for provisioning and managing Google Kubernetes Engine (GKE) clusters with a focus on high availability, cost optimization, and security.

##  Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                      GKE Cluster Architecture                       │
├─────────────────┬───────────────────────────────────────────────────┤
│  Node Pools     │  - Standard node pool (e2-medium)                │
│                 │  - Spot instance node pool (e2-small)            │
│                 │  - Auto-scaling enabled                          │
├─────────────────┼───────────────────────────────────────────────────┤
│  Networking     │  - Custom VPC and Subnet                        │
│                 │  - Private cluster (optional)                    │
│                 │  - VPC-native traffic routing                    │
├─────────────────┼───────────────────────────────────────────────────┤
│  Security       │  - Workload Identity                            │
│                 │  - Node auto-repair & auto-upgrade               │
│                 │  - Shielded nodes                                │
└─────────────────┴───────────────────────────────────────────────────┘
```

## Modules

### 1. GKE Cluster
- Creates a GKE cluster with configurable node pools
- Supports both standard and spot/preemptible nodes
- Auto-scaling and auto-upgrade capabilities
- Workload Identity integration

### 2. Network
- Custom VPC and subnet creation
- Secondary IP ranges for pods and services
- Private cluster configuration options
- Firewall rules for cluster communication



##  Environments
### Staging
- Single zone cluster
- Mix of standard and spot instances
- Auto-scaling enabled

### Production
- Regional cluster (multi-zone)
- Multiple node pools for different workloads
- Enhanced monitoring and logging

##  Configuration
- Remote Backend (GCS) for state management

### Main Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `cluster_name` | Name of the GKE cluster | `"cloud-vector-k8s-cluster"` |
| `zone` | GCP zone(s) for the cluster | `["us-central1-a"]` |
| `machine_type` | Machine type for standard nodes | `"e2-medium"` |
| `spot_machine_type` | Machine type for spot nodes | `"e2-small"` |
| `node_count` | Number of standard nodes | `1` |
| `spot_node_count` | Number of spot nodes | `1` |
| `min_persistent_node_count` | Min standard nodes | `0` |
| `max_persistent_node_count` | Max standard nodes | `1` |
| `min_spot_node_count` | Min spot nodes | `1` |
| `max_spot_node_count` | Max spot nodes | `2` |
| `disk_size_gb` | Node disk size in GB | `20` |

## Security

- **Workload Identity**: Secure pod-to-GCP-services authentication
- **Private Nodes**: Option to disable public IPs on nodes
- **Node Auto-Repair**: Automatic node health checks and repairs
- **Shielded Nodes**: Protects against node tampering


