terraform {
  cloud {
    organization = "example-org-9fd114"

    workspaces {
      name    = "fem-eci-tfe-root"
      project = "fem-eci-tfe-root"
    }
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = "~> 1.2"
}