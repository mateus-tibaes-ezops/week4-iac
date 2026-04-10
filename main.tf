data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

module "db" {
  source       = "./modules/db"
  project_name = var.project_name
  vpc_id       = data.aws_vpc.default.id
  vpc_cidr     = data.aws_vpc.default.cidr_block
  subnet_ids   = data.aws_subnets.default.ids

  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password
}

module "app" {
  source        = "./modules/app"
  project_name  = var.project_name
  vpc_id        = data.aws_vpc.default.id
  subnet_id     = tolist(data.aws_subnets.default.ids)[0]
  instance_type = var.instance_type
  db_endpoint   = module.db.db_endpoint
}