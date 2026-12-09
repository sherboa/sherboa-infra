# AWS provider configuration for VM-03.
# Credentials are resolved through the standard AWS credential chain.

provider "aws" {
  region = "us-east-1"

  # Apply common tags to all supported AWS resources.
  default_tags {
    tags = {
      Project     = "sherboa"
      Environment = "production"
      ManagedBy   = "Terraform"
    }
  }
}
