resource "random_id" "state-bucket-id" {
  byte_length = 8
}

resource "google_storage_bucket" "state-bucket" {
  name = "${random_id.state-bucket-id.hex}-terraform-backend-state"
  location = "US"

  force_destroy = false
  public_access_prevention    = "enforced"
  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }
}

resource "local_file" "default" {
  file_permission = "0644"
  filename        = "${path.module}/backend.tf"

  content = <<-EOT
  terraform {
    backend "gcs" {
      bucket = "${google_storage_bucket.state-bucket.name}"
    }
  }
  EOT
}
