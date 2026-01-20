resource "aws_instance" "Myec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  count         = var.ec2_count


  

  tags = {
    Name = "${var.Env}--ec2-${count.index}"
    env  = var.Env
  }
}
