terraform {
  backend "s3" {
    bucket       = "mateus-week4-tfstate-2026"
    key          = "week4/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}