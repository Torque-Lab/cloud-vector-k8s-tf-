module "network" {
  source      = "../../modules/network"
  vpc_name    = "prod-cloud-vector-k8s-vpc"
  subnet_name = "prod-cloud-vector-subnet"
  cidr        = "10.10.0.0/16"
  region      = "us-central1"
  project     = "cloud-vector-k8s"
}

module "gke" {
  source         = "../../modules/gke"
  cluster_name   = "prod-cloud-vector-k8s-cluster"
  zone           = ["us-central1-a"]
  node_count     = 1
  persistent_node_count = 2
  spot_node_count = 1
  machine_type   = "e2-medium"
  spot_machine_type = "e2-small"
  min_persistent_node_count = 0
  max_persistent_node_count = 3
  network        = module.network.network
  subnet         = module.network.subnet
  node_pool_name = "prod-cloud-vector-nodes" 
  spot_node_pool_name = "prod-cloud-vector-spot-nodes"
  min_spot_node_count = 1
  max_spot_node_count = 3
  project = "cloud-vector-k8s"
  disk_size_gb = 20

}