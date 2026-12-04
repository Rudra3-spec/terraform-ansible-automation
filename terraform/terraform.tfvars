project_id = "social-monitor-487714"
region     = "asia-south1"

subnetwork = "https://www.googleapis.com/compute/v1/projects/social-monitor-487714/regions/asia-south1/subnetworks/atlantis-subnet"

vms = [
  {
    name         = "nginx-web-01"
    machine_type = "e2-medium"
    zone         = "asia-south1-a"
  },
  {
    name         = "mongodb-db-01"
    machine_type = "e2-medium"
    zone         = "asia-south1-a"
  },
  {
    name         = "mongodb-db-02"
    machine_type = "e2-medium"
    zone         = "asia-south1-a"
  },
  {
    name         = "mongodb-db-03"
    machine_type = "e2-medium"
    zone         = "asia-south1-a"
  },
  {
    name         = "mongodb-db-04"
    machine_type = "e2-medium"
    zone         = "asia-south1-a"
  }
]
