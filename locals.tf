locals {
  project = {
    "eci-project" = {
        description = "Example desc"
    }
  }

  workspace = {
    "eci-terraform-github" : {
        description = "Github workspace"
        execution_mode = "local"
        project_id = module.project["eci-project"].id
        vcs_repo_identifier = "${var.github_organization_name}/eci-terraform-github"
    }
  }
}