# Demo for the scanner explanations. Insecure on purpose, never merged or applied.

resource "google_compute_network" "demo" {
  name                    = "demo"
  project                 = var.project_id
  auto_create_subnetworks = false
}

resource "google_compute_firewall" "demo_ssh" {
  name          = "demo-ssh"
  project       = var.project_id
  network       = google_compute_network.demo.id
  source_ranges = ["35.235.240.0/20"] # Google IAP TCP forwarding

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

resource "google_storage_bucket" "demo" {
  name                        = "${var.project_id}-demo"
  project                     = var.project_id
  location                    = var.region
  labels                      = var.labels
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  versioning {
    enabled = true
  }

  logging {
    log_bucket = google_storage_bucket.logs.name
  }
}
