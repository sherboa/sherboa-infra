# ==============================================================================
# Sherboa Infrastructure — AWS VM-03
# File: main.tf
# Description: Provisions VM-03 using shared infrastructure from VM-02.
# ==============================================================================

# ------------------------------------------------------------------------------
# Shared infrastructure — VM-02 remote state
# ------------------------------------------------------------------------------

data "terraform_remote_state" "vm_02" {
  backend = "s3"

  config = {
    bucket = "sherboa-terraform-state-557643338880-us-east-1"
    key    = "aws/production/terraform.tfstate"
    region = "us-east-1"
  }
}

data "aws_iam_instance_profile" "shared" {
  name = "SherboaEC2InstanceProfile"
}

# ==============================================================================
# Compute
# ==============================================================================

module "compute" {
  source = "../../../modules/aws/compute"

  project_name = "sherboa"
  environment  = "production"
  name         = "sherboa-vm-03"

  instance_type = "t4g.medium"

  subnet_id                 = data.terraform_remote_state.vm_02.outputs.public_subnet_id
  security_group_ids        = [data.terraform_remote_state.vm_02.outputs.security_group_id]
  iam_instance_profile_name = data.aws_iam_instance_profile.shared.name

  data_volume_size = 10

  # Ansible manages EBS initialization and mounting on VM-03.
  configure_data_volume_with_user_data = false
}
