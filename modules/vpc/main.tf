resource "aws_vpc" "myvpc" {
  cidr_block       = var.vpc_CIDR
  instance_tenancy = "default"

  tags = {
    Name = "${var.env}--vpc"
  }
}


resource "aws_subnet" "main" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_blocks       = var.subnet_CIDR
  availability_zone = var.az
  
   tags = {
    Name = "${var.env}--subnet"
  }
  }

  output "subnet_id" {
    value       = aws_subnet.main.id
    sensitive   = true
    description = "The subnet which myec2 will be crated"
   
  }
  