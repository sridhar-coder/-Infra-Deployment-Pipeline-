variable "ami_id" {
  type        = string
  description = "AMI id of Myec2"
}

variable "instance_type" {
   type        = string
   description = "Instance Type of Myec2"
}

variable "subnet_id"{
   type        = string
   description = "Subnet TD of My ec2"
}

variable "ec2_count"{
   type        = string
   description = "No of ec2 be created"
}

variable "env"{
   type        = string
   description = "what Env we are creating (dev, production, qa)"
}


