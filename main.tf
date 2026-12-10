# provider "aws" {
#   region = "us-west-2"
#   access_key = "AKIAZTX4GSOJGB7WWPVZ"
#   secret_key = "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"
# }

# data "aws_ami" "ubuntu" {
#   most_recent = true
#   filter {
#     name   = "name"
#     values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
#   }

#   owners = ["099720109477"]

# }

# resource "aws_instance" "app_server" {
#   ami           = data.aws_ami.ubuntu.id
#   instance_type = "t2.micro"
#   tags = {
#     Name = "learn-terraform"
#   }
# }
module "project" {
  for_each    = local.project
  source      = "ALT-F4-LLC/project/tfe"
  version     = "0.5.0"
  name        = each.key
  description = each.value.description

  organization_name = var.organization_name
}

module "workspace" {
  for_each       = local.workspace
  source         = "ALT-F4-LLC/workspace/tfe"
  version        = "0.8.0"
  name           = each.key
  description    = each.value.description
  project_id     = each.value.project_id
  execution_mode = each.value.execution_mode
  variables      = try(each.value.variables, [])

  organization_name = var.organization_name

  vcs_repo = {
    github_app_installation_id = data.tfe_github_app_installation.this.id
    identifier                 = each.value.vcs_repo_identifier
  }

}