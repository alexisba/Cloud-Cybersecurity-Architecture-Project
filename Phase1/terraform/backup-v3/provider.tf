provider "aws" {
  region  = "us-east-1"
  profile = "ThingsBoard-Dev"

  allowed_account_ids = ["625331649044"]

  default_tags {
    tags = {
      Project     = "ThingsBoard"
      Environment = "Development"
      ManagedBy   = "Terraform"
    }
  }
}
