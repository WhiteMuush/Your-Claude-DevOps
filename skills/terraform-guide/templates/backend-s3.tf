terraform {
  backend "s3" {
    bucket       = "acme-tfstate-prod"
    key          = "shop/terraform.tfstate"
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true
  }
}
