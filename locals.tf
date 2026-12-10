locals {
  project = {
    "eci-project" = {
      description = "Example desc"
    }
  }

  workspace = {
    "eci-terraform-github" : {
      description         = "Github workspace"
      execution_mode      = "remote"
      project_id          = module.project["eci-project"].id
      vcs_repo_identifier = "${var.github_organization_name}/eci-terraform-github"
    }

    "fem-eci-aws-network" = {
      description         = "Automation for AWS network resources."
      execution_mode      = "remote"
      project_id          = module.project["eci-project"].id
      vcs_repo_identifier = "${var.github_organization_name}/eci-terraform-aws-network"

      variables = [
        {
          category = "terraform"
          hcl      = true
          key      = "azs"
          value    = jsonencode(["us-west-2a", "us-west-2b"])
        },
        {
          category = "terraform"
          key      = "cidr"
          value    = "10.0.0.0/16"
        },
        {
          category = "terraform"
          key      = "name"
          value    = "fem-eci"
        },
      ]
    }

    "eci-aws-cluster-prod" = {
      description         = "Automation for AWS cluster resources."
      execution_mode      = "remote"
      project_id          = module.project["eci-project"].id
      vcs_repo_identifier = "${var.github_organization_name}/eci-terraform-aws-cluster"

      variables = [
        {
          category = "terraform"
          key      = "domain"
          value    = "santiago.org"
        },
        {
          category = "terraform"
          key      = "environment"
          value    = "prod"
        },
        {
          category = "terraform"
          key      = "name"
          value    = "eci-santiago-g"
        },
        {
          category = "terraform"
          key      = "vpc_name"
          value    = "fem-eci"
        },
      ]
    }
  }
}