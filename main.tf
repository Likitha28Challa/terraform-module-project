module "vpc" {
  source = "./modules/vpc"

  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone  = var.availability_zone
}

module "ec2" {
  source = "./modules/ec2"

  project_name  = var.project_name
  vpc_id        = module.vpc.vpc_id
  subnet_id     = module.vpc.private_subnet_id
  instance_type = var.instance_type
  vpc_cidr      = var.vpc_cidr

  depends_on = [module.vpc]
}

module "s3" {
  source = "./modules/s3"

  bucket_name         = var.bucket_name
  enable_versioning   = var.enable_versioning
  logging_bucket_name = var.logging_bucket_name
}

module "s3_backup" {
  source = "./modules/s3"

  bucket_name         = "${var.bucket_name}-backup"
  enable_versioning   = true
  logging_bucket_name = var.logging_bucket_name
}
