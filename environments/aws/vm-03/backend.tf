# ==============================================================================
# Sherboa Infrastructure — AWS VM-03
# File: backend.tf
# Description: Configures the remote Terraform state for VM-03.
# ==============================================================================

terraform {
  backend "s3" {
    bucket       = "sherboa-terraform-state-557643338880-us-east-1"
    key          = "aws/vm-03/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
