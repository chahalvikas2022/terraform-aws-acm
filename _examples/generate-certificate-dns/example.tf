provider "aws" {
  region = "us-west-1"
}

locals {
  domain = "vikas.com"
}

module "acm" {
  source                    = "./../../"
  name                      = "certificate"
  environment               = "test"
  domain_name               = "vikas.com"
  subject_alternative_names = ["*.${local.domain}", "www.${local.domain}"]
}
