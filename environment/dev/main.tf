module "vpc" {
  source = "../../modules/"vpc""
  vpc_CIDR = "10.0.0.0/16"
  subnet_CIDR = "10.0.0.0/24"
  az   = "${var.aws_region}a"
  env  = "dev"
}

module "ec2" {
  source        = "../../modules/"ec2""
  ami_id        = "ami-0ced6a024bb18ff2e"
  instance_type = "t3.micro"
  subnet_id     = module.vpc.subnet_id
  ec2_count     = 1
  Env           =  "dev"
  
}
