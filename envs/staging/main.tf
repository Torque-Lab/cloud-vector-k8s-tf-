module "network" {
  source      = "../../modules/network"
  vpc_name    = "staging-vpc"
  subnet_name = "staging-subnet"
  cidr        = "10.10.0.0/24"
  region      = "us-central1"
  project     = "cloud-vector-k8s"
}

module "gke" {
  source         = "../../modules/gke"
  cluster_name   = "staging-cloud-vector-k8s-cluster"
  zone           = ["us-central1-a"]
  node_count     = 1
  persistent_node_count = 1
  spot_node_count = 1
  machine_type   = "e2-medium"
  spot_machine_type = "e2-small"
  min_persistent_node_count = 0
  max_persistent_node_count = 1
  network        = module.network.network
  subnet         = module.network.subnet
  node_pool_name = "staging-cloud-vector-nodes" 
  spot_node_pool_name = "staging-cloud-vector-spot-nodes"
  min_spot_node_count = 1
  max_spot_node_count = 2
  project = "cloud-vector-k8s"
  disk_size_gb = 20

}