variable "aws_region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  description = "my-ec2-key"
}

variable "ami_id" {
  default = "ami-07a00cf47dbbc844c"
}