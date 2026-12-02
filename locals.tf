locals {
  project = {
    "eci-tfe" = {
      description = "Example desc for proj"
    }
  }
  workspace = {
    "eci-tfe" = {
      description         = "Example desc for workspace"
      project_id          = module.project["eci-tfe"].id
      execution_mode      = "remote"
      vcs_repo_identifier = "SantiagoG14/eci-terraform-tfe"

    }
  }
}