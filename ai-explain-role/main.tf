# The AWS role the "explain" job of ai-explain.yml assumes. One model, this repo's pull
# requests only. It does not create the GitHub OIDC provider, which the account already has.

terraform {
  required_version = ">= 1.11"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "tf-backend-jord-projs"
    key          = "gcp-workload-identity-federation/ai-explain-role.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

# The model profile is regional, and the workflow calls it in us-east-2.
provider "aws" {
  region = "us-east-2"

  default_tags {
    tags = {
      Project     = "platform-guardrails"
      Environment = "shared"
      Owner       = "jordan"
      ManagedBy   = "terraform"
      CostCenter  = "cc-0001"
    }
  }
}

module "ai_explain" {
  source = "git::https://github.com/jordann6/platform-guardrails.git//examples/ai-explain/role?ref=e408c2d7c801264df413d710050b56faa3b52d59" # v1.15.0

  github_subject = "repo:jordann6@196278615/gcp-workload-identity-federation@1330281619:pull_request"
}

output "role_arn" {
  value = module.ai_explain.role_arn
}
